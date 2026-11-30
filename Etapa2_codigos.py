# conexao.py
import pymysql
from pymysql.err import MySQLError


def usar_conexao(acao):
    connection = None

    try:
        connection = pymysql.connect(
            host="127.0.0.1",
            port=3306,
            user="root",
            password="",
            database="saude_db",
            charset="utf8mb4",
            autocommit=False,
        )

        print("Conexão estabelecida.")
        resultado = acao(connection)
        connection.commit()

        return resultado

    except MySQLError as e:
        if connection:
            connection.rollback()

        print("Ocorreu um erro ao conectar ou executar no banco:", e)

    finally:
        if connection:
            connection.close()
            print("Conexão encerrada.")


def testar_conexao(connection):
    with connection.cursor() as cursor:
        cursor.execute("SELECT DATABASE() AS banco_atual")
        resultado = cursor.fetchone()
        print("Banco conectado:", resultado[0])


usar_conexao(testar_conexao)


import pandas as pd


def carregar_dados(connection):
    with connection.cursor() as cursor:
        cursor.execute("SELECT * FROM saude_db.pa_ijui")

        colunas = [coluna[0] for coluna in cursor.description]
        linhas = cursor.fetchall()

        return pd.DataFrame(linhas, columns=colunas)


tabela = usar_conexao(carregar_dados)


print("\n--- ESTRUTURA ---")
print("Linhas e colunas:", tabela.shape)
print("\nTipos:")
print(tabela.dtypes)

print("\n--- NULOS ---")
print(tabela.isna().sum().sort_values(ascending=False))

print("\n--- DUPLICIDADES EXATAS ---")
print("Linhas inteiramente duplicadas:", tabela.duplicated().sum())

# Visualizar as primeiras linhas
print(tabela.head(10).to_string(index=False))

# Estrutura da tabela
print("\nFormato (linhas, colunas):", tabela.shape)
print("\nTipos das colunas:")
print(tabela.dtypes)

# Converter idade de texto para número
tabela["idade"] = pd.to_numeric(tabela["pa_idade"], errors="coerce")

# Criar faixas etárias
tabela["FaixaEtaria"] = pd.cut(
    tabela["idade"],
    bins=[-1, 0, 11, 17, 59, 120],
    labels=["Ignorada", "0–11", "12–17", "18–59", "60+"]
)

# Contagem por faixa etária
print("\nFaixas etárias:")
print(tabela["FaixaEtaria"].value_counts(dropna=False))

# Resumo das colunas numéricas
print("\nResumo numérico:")
print(
    tabela[["pa_qtdpro", "pa_qtdapr", "pa_valpro", "pa_valapr"]].describe()
)

print(tabela.head(10).to_string(index=False))

print("Quantidade de linhas:", len(tabela))
print("Colunas disponíveis:", list(tabela.columns))
print(tabela.head(5))

colunas_numericas = ["pa_qtdpro", "pa_qtdapr", "pa_valpro", "pa_valapr"]
for coluna in colunas_numericas:
    tabela[coluna] = pd.to_numeric(tabela[coluna])

print(tabela[colunas_numericas].head())

print(tabela[colunas_numericas].describe())
print("Estabelecimentos mais frequentes por número de registros:")
print(tabela["Estabelecimento"].value_counts().head(10))
print("Distribuição dos códigos de sexo presentes:")
print(tabela["pa_sexo"].value_counts())


# Nulos/NaN, por coluna.
nulos = tabela.isna().sum().sort_values(ascending=False)
print(nulos.to_frame("Nulos"))

geral = pd.DataFrame([{
    "Registros": len(tabela),
    "QuantidadeApresentada": tabela["pa_qtdpro"].sum(),
    "QuantidadeAprovada": tabela["pa_qtdapr"].sum(),
    "ValorApresentado": tabela["pa_valpro"].sum(),
    "ValorAprovado": tabela["pa_valapr"].sum()
}])
print(geral)


mensal = (
    tabela.groupby(["Ano", "Mes"], dropna=False, as_index=False)
    .agg(Registros=("Procedimento", "size"),
        QuantidadeApresentada=("pa_qtdpro", "sum"),
        QuantidadeAprovada=("pa_qtdapr", "sum"),
        ValorApresentado=("pa_valpro", "sum"),
        ValorAprovado=("pa_valapr", "sum"))
    .sort_values(["Ano", "Mes"])
)


print("Produção mensal:")
print(mensal)


resumo = pd.Series({
    "Registros": len(tabela),
    "QuantidadeApresentada": tabela["pa_qtdpro"].sum(),
    "QuantidadeAprovada": tabela["pa_qtdapr"].sum(),
    "ValorApresentado": tabela["pa_valpro"].sum(),
    "ValorAprovado": tabela["pa_valapr"].sum(),
})

print("\n--- RESUMO GERAL ---")
print(resumo)

if resumo["ValorApresentado"] > 0:
    taxa_aprovacao = (
        resumo["ValorAprovado"] / resumo["ValorApresentado"] * 100
    )
else:
    taxa_aprovacao = 0

print(f"\nTaxa de aprovação financeira: {taxa_aprovacao:.2f}%")

print(f"\nTaxa de aprovação financeira: {taxa_aprovacao:.2f}%")

ranking_estabelecimentos = (
    tabela.groupby("Estabelecimento", dropna=False)
    .agg(
        Registros=("pa_qtdpro", "size"),
        QuantidadeApresentada=("pa_qtdpro", "sum"),
        QuantidadeAprovada=("pa_qtdapr", "sum"),
        ValorAprovado=("pa_valapr", "sum")
    )
    .sort_values("ValorAprovado", ascending=False)
)

print("\n--- TOP 10 ESTABELECIMENTOS POR VALOR APROVADO ---")
print(ranking_estabelecimentos.head(10).to_string())

ranking_procedimentos = (
    tabela.groupby("Procedimento", dropna=False)
    .agg(
        QuantidadeAprovada=("pa_qtdapr", "sum"),
        ValorAprovado=("pa_valapr", "sum")
    )
    .sort_values("ValorAprovado", ascending=False)
)

print("\n--- TOP 10 PROCEDIMENTOS POR VALOR APROVADO ---")
print(ranking_procedimentos.head(10).to_string())

fluxos = (
    tabela.groupby("MunicipioPaciente", dropna=False)
    .agg(
        QuantidadeAprovada=("pa_qtdapr", "sum"),
        ValorAprovado=("pa_valapr", "sum")
    )
    .sort_values("QuantidadeAprovada", ascending=False)
)

print("\n--- TOP 10 MUNICÍPIOS DE ORIGEM DOS PACIENTES ---")
print(fluxos.head(10).to_string())


oftalmologia = tabela[
    tabela["Procedimento"].str.contains(
        "OFTAL|RETINA|CERATOMETRIA|GONIOSCOPIA",
        case=False,
        na=False
    )
]

print("\nRegistros relacionados à oftalmologia:", len(oftalmologia))


checagens = pd.Series({
    "Quantidade apresentada negativa": (tabela["pa_qtdpro"] < 0).sum(),
    "Quantidade aprovada negativa": (tabela["pa_qtdapr"] < 0).sum(),
    "Valor apresentado negativo": (tabela["pa_valpro"] < 0).sum(),
    "Valor aprovado negativo": (tabela["pa_valapr"] < 0).sum(),
    "Quantidade aprovada maior que apresentada":
        (tabela["pa_qtdapr"] > tabela["pa_qtdpro"]).sum(),
    "Valor aprovado maior que apresentado":
        (tabela["pa_valapr"] > tabela["pa_valpro"]).sum(),
})

print("\n--- CHECAGENS DE CONSISTÊNCIA ---")
print(checagens)


# ! pars = Produto ambulatorial do RS


nomes_resumidos = {
    "ELTROMBOPAGUE OLAMINA 25 MG (POR COMPRIMIDO)":
        "Eltrombopague 25 mg",

    "CURATIVO GRAU II C/ OU S/ DEBRIDAMENTO":
        "Curativo grau II",

    "RADIOTERAPIA DE PROSTATA":
        "Radioterapia de próstata",

    "QUIMIOTERAPIA DE MIELOMA MULTIPLO ? 1ª LINHA":
        "Quimioterapia de mieloma",

    "CATETERISMO CARDIACO":
        "Cateterismo cardíaco",

    "CONSULTA DE PROFISSIONAIS DE NIVEL SUPERIOR NA ATENCAO ESPECIALIZADA (EXCETO MEDICO)":
        "Consulta especializada (não médico)",

    "CONSULTA MEDICA EM ATENCAO ESPECIALIZADA":
        "Consulta médica especializada",

    "HEMODIALISE (MAXIMO 3 SESSOES POR SEMANA)":
        "Hemodiálise",

    "OMALIZUMABE 150MG SOLUCAO INJETAVEL":
        "Omalizumabe 150 mg",

    "MEPOLIZUMABE 100 MG/ML SOLUCAO INJETAVEL":
        "Mepolizumabe 100 mg/ml"
}
