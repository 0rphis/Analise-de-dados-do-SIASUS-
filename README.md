# Indicadores de Saúde — Ijuí/RS

Projeto de análise exploratória de registros de produção ambulatorial relacionados ao município de Ijuí/RS. Os dados são consultados em um banco MySQL, processados com Python/Pandas e apresentados em gráficos por meio de um notebook Jupyter.

> **Nota sobre interpretação:** os resultados descrevem os registros disponíveis na base. Os gráficos, isoladamente, não demonstram causas, qualidade assistencial ou eficiência clínica.

## Objetivos

- Consultar os dados disponibilizados pela view `saude_db.pa_ijui`.
- Inspecionar dimensões, tipos de dados, valores ausentes e duplicidades.
- Resumir quantidades e valores apresentados e aprovados.
- Comparar registros por competência, estabelecimento, procedimento e município de origem dos pacientes.
- Gerar visualizações para apoiar a interpretação dos indicadores.

## Tecnologias

| Tecnologia | Utilização |
|---|---|
| Python | Processamento e análise |
| MySQL | Armazenamento e consulta dos dados |
| PyMySQL | Conexão utilizada pelo script Python |
| Pandas | Manipulação e agregação dos dados |
| NumPy | Operações numéricas |
| Matplotlib | Gráficos |
| Seaborn | Biblioteca disponível para visualização |
| JupyterLab / IPykernel | Execução interativa do notebook |

O script atual importa `pymysql` e utiliza PyMySQL para acessar o MySQL. `mysql-connector-python` também consta nas dependências, mas não é utilizado diretamente pelo script apresentado.

## Estrutura do projeto

Organize os arquivos com nomes padronizados:

```text
Analise-de-dados-do-SIASUS/
├── database/
│   └── schema.sql                 # Estrutura do banco (quando disponibilizada)
├── .env.example                   # Modelo de configuração, sem credenciais reais
├── .gitignore
├── README.md
├── requirements.txt
├── requirements-lock.txt
├── Etapa2_codigos.py              # Consulta, processamento e análise
└── Graficos_Indicadores_Saude_Ijui.ipynb
```

O notebook executa o script com:

```python
%run "Etapa2_codigos.py"
```

Mantenha os dois arquivos na mesma pasta ou ajuste o caminho no comando `%run`. Os nomes acima são os nomes recomendados para o repositório; renomeie os arquivos recebidos para corresponder a eles.

## Pré-requisitos

- Python 3 instalado.
- Servidor MySQL instalado e em execução.
- Banco `saude_db` restaurado e acessível.
- Git (opcional).

Confira as ferramentas:

```bash
python3 --version
git --version
mysql --version
```

Os exemplos usam `python3`, comum em macOS e Linux. No Windows, pode ser necessário utilizar `py`.

## 1. Obter o projeto

```bash
git clone URL_DO_REPOSITORIO
cd Analise-de-dados-do-SIASUS
```

Substitua `URL_DO_REPOSITORIO` pelo endereço real do repositório.

## 2. Criar o ambiente virtual

**macOS / Linux:**

```bash
python3 -m venv .venv
source .venv/bin/activate
```

**Windows (PowerShell):**

```powershell
py -m venv .venv
.\.venv\Scripts\Activate.ps1
```

Atualize o instalador:

```bash
python -m pip install --upgrade pip
```

## 3. Instalar as dependências

Para instalar as bibliotecas declaradas no projeto:

```bash
python -m pip install -r requirements.txt
```

Para instalar as versões fixadas:

```bash
python -m pip install -r requirements-lock.txt
```

Use **um dos dois métodos** em uma instalação limpa. Não é necessário executar ambos em sequência.

Registre o ambiente como kernel do Jupyter:

```bash
python -m ipykernel install --user --name indicadores-saude --display-name "Python (indicadores-saude)"
```

## 4. Preparar o banco MySQL

### Estrutura real do banco

O banco `saude_db` possui 9 tabelas físicas e uma view chamada `pa_ijui`. A view não armazena os registros: ela consulta e relaciona as tabelas de origem.

As tabelas físicas identificadas são:

- `cadgerrs`
- `cbo`
- `DIMTEMPO`
- `pars2608`
- `rl_municip_micibge`
- `s_cid`
- `tb_micibge`
- `tb_municip`
- `tb_sigtaw`

A view `pa_ijui` combina essas tabelas por meio de `LEFT JOIN` e filtra os registros de acordo com o código de município `431020`. No banco utilizado durante o desenvolvimento, a consulta retornou 76.755 registros. Essa quantidade pode mudar conforme a versão dos dados restaurados.

### Restaurar a estrutura

O arquivo `database/schema.sql` deve conter a criação do banco, das tabelas físicas e da view `pa_ijui`. Se o arquivo estiver disponível no repositório, execute na raiz do projeto:

```bash
mysql -h 127.0.0.1 -P 3306 -u SEU_USUARIO -p < database/schema.sql
```

O comando solicitará a senha do usuário MySQL. Se sua instalação utilizar autenticação sem senha, remova `-p`.

**Atenção à view:** o dump gerado durante o desenvolvimento registrou `DEFINER='root'@'localhost'`. Em outra instalação, esse usuário pode não existir ou não ter as permissões esperadas. Antes de distribuir o `schema.sql`, revise a definição da view e prefira uma configuração portátil, como `SQL SECURITY INVOKER`, quando compatível com os requisitos de acesso. A conta utilizada para restaurar precisa ter permissões para criar o banco, as tabelas e a view.

### Verificar a restauração

Conecte-se ao MySQL:

```bash
mysql -h 127.0.0.1 -P 3306 -u SEU_USUARIO -p
```

Depois execute:

```sql
SHOW DATABASES;
USE saude_db;
SHOW FULL TABLES;
SELECT COUNT(*) FROM pa_ijui;
```

`SHOW FULL TABLES` permite distinguir tabelas físicas (`BASE TABLE`) de views (`VIEW`).

### Dados da base

O arquivo de estrutura (`schema.sql`) não contém os registros. Para reproduzir a análise, também é necessário disponibilizar e importar os dados das tabelas físicas, especialmente `pars2608` e as tabelas auxiliares utilizadas pela view.

O arquivo de dados ainda precisa ser preparado e validado. Não presuma que a restauração estará completa apenas com `schema.sql`.

**Privacidade:** antes de publicar qualquer dump com registros, verifique a presença de dados pessoais ou sensíveis e confirme que há autorização para compartilhá-los. Dados relacionados à saúde exigem cuidado especial. Não versione dados identificáveis no GitHub. Se não for possível compartilhar a base, documente a origem oficial e o procedimento autorizado para obtê-la.

## 5. Configurar a conexão Python

O script recebido contém os parâmetros de conexão diretamente no código:

- Host: `127.0.0.1`
- Porta: `3306`
- Usuário: `root`
- Senha: vazia
- Banco: `saude_db`
- Codificação: `utf8mb4`

Esses valores refletem o ambiente de desenvolvimento e **não devem ser considerados credenciais universais**. O script precisa ser configurado com os dados do MySQL de cada pessoa. Para uso compartilhado, recomenda-se ler as credenciais de variáveis de ambiente ou de um arquivo `.env` não versionado e utilizar um usuário MySQL próprio para a aplicação, com permissões mínimas necessárias.

Não publique senhas reais no repositório. O `.gitignore` fornecido ignora arquivos `.env`; mantenha apenas um `.env.example` com nomes de variáveis e valores fictícios.

## 6. Executar o processamento

Com o ambiente virtual ativo e o MySQL preparado:

```bash
python Etapa2_codigos.py
```

O script:

1. Abre uma conexão com o MySQL.
2. Consulta `saude_db.pa_ijui`.
3. Carrega o resultado em um DataFrame do Pandas.
4. Exibe dimensões, tipos, valores ausentes e duplicidades.
5. Converte a idade para formato numérico e cria faixas etárias.
6. Resume quantidades e valores apresentados e aprovados.
7. Agrupa os dados por ano e mês.
8. Gera rankings de estabelecimentos e procedimentos.
9. Agrupa os registros por município de origem dos pacientes.
10. Filtra procedimentos relacionados à oftalmologia.
11. Realiza verificações básicas de consistência.

O script disponibiliza variáveis como `tabela`, `mensal`, `ranking_estabelecimentos`, `ranking_procedimentos` e `fluxos`, utilizadas pelo notebook.

## 7. Executar o notebook de gráficos

Na raiz do projeto:

```bash
jupyter lab
```

No JupyterLab:

1. Abra `Graficos_Indicadores_Saude_Ijui.ipynb`.
2. Selecione o kernel `Python (indicadores-saude)` ou o ambiente `.venv`.
3. Confirme que `Etapa2_codigos.py` está na mesma pasta.
4. Execute as células em ordem.

A primeira célula executa o script de processamento por meio de `%run`.

### Visualizações presentes

O notebook contém visualizações de:

- Valores apresentados e aprovados na competência disponível.
- Top 10 estabelecimentos por valor aprovado.
- Top 10 procedimentos por valor aprovado.
- Top 10 municípios de origem por quantidade aprovada.
- Valor aprovado por faixa de quantidade aprovada.
- Comparação entre valores apresentados e aprovados na competência analisada.

O notebook também verifica se os dados possuem apenas uma competência antes de gerar os gráficos temporais. Com uma única competência, não é possível interpretar o gráfico como uma tendência ao longo do tempo.

## 8. Encerrar o ambiente virtual

```bash
deactivate
```

## Solução de problemas

### `ModuleNotFoundError`

Ative o ambiente virtual e instale as dependências:

```bash
source .venv/bin/activate
python -m pip install -r requirements.txt
```

No JupyterLab, confirme que o kernel selecionado corresponde ao ambiente do projeto.

### Erro de conexão com MySQL

Verifique se o serviço está ativo, se host e porta estão corretos e se o usuário possui acesso ao banco `saude_db`.

### Erro ao consultar `pa_ijui`

Verifique se as tabelas físicas foram importadas e se a view `pa_ijui` foi criada corretamente. A view depende das tabelas de origem.

### `FileNotFoundError` ao executar `%run`

Confira se `Etapa2_codigos.py` está na mesma pasta do notebook e se o nome está escrito exatamente como no comando `%run`.

### Problemas ao instalar versões fixadas

Confira a versão do Python e a mensagem completa do `pip`. O arquivo `requirements-lock.txt` fixa versões específicas; se houver incompatibilidade com seu Python ou sistema operacional, será necessário utilizar uma versão compatível ou atualizar o arquivo de dependências de forma controlada.

## Versionamento

Antes de enviar alterações:

```bash
git status
git add README.md .gitignore requirements.txt requirements-lock.txt Etapa2_codigos.py
git commit -m "docs: atualiza documentação do projeto"
git push
```

Não versione ambientes virtuais, credenciais, arquivos temporários ou bases com informações sensíveis.

## Observações sobre dependências

- `requirements.txt` lista as dependências diretas declaradas para o projeto.
- `requirements-lock.txt` fixa versões de pacotes Python e dependências do Jupyter.
- O `package-lock.json` recebido é um arquivo de dependências do npm e declara um pacote npm chamado `pandas` na versão `0.0.3`. Ele não instala a biblioteca Pandas do Python. Se o repositório não possuir uma aplicação Node.js independente, esse arquivo não é necessário para este projeto Python.

## Estado da reprodução

A documentação descreve o código Python, o notebook e a estrutura do banco identificada durante o desenvolvimento. Para que outra pessoa consiga reproduzir integralmente a análise, ainda é necessário disponibilizar uma forma autorizada de obter os dados das tabelas físicas e testar a restauração completa em uma instalação MySQL limpa.


## Objetivo acadêmico

Este projeto foi desenvolvido com finalidade acadêmica, como parte das atividades da faculdade. Seu objetivo foi colocar em prática conceitos de manipulação de tabelas em bancos de dados, utilização de bibliotecas Python e importação de dados externos para análise e processamento de informações.
