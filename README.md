    MINING OPERATIONS ANALYTICS

![R](https://img.shields.io/badge/R-276DC3?style=for-the-badge\&logo=r\&logoColor=white)
![Tidyverse](https://img.shields.io/badge/Tidyverse-1F425F?style=for-the-badge\&logo=tidyverse\&logoColor=white)
![ggplot2](https://img.shields.io/badge/ggplot2-4E79A7?style=for-the-badge)
![Data Analysis](https://img.shields.io/badge/Data%20Analysis-000000?style=for-the-badge)
![Statistics](https://img.shields.io/badge/Statistics-8B0000?style=for-the-badge)

    Sobre o projeto

O **Mining Operations Analytics** é um projeto de análise de dados desenvolvido em **R** para simular um fluxo de análise operacional em uma empresa de mineração.

O projeto analisa dados relacionados à produção, desempenho dos equipamentos, consumo de combustível, horas de operação, temperatura, vibração e falhas, transformando esses dados em indicadores que podem auxiliar na tomada de decisões operacionais.

> **Observação:** os dados utilizados são sintéticos e foram criados exclusivamente para fins educacionais e de portfólio.

---

    Objetivos

O projeto busca responder perguntas de negócio como:

* Qual mina apresenta maior produção?
* Qual mina apresenta maior produtividade?
* Quais tipos de equipamentos são mais produtivos?
* Quais equipamentos apresentam melhor eficiência de combustível?
* Com que frequência ocorrem falhas?
* Existe relação entre condições operacionais e risco de falha?
* Como a produção varia ao longo do tempo?
* Existem registros com comportamento operacional fora do padrão?

---

    Análises realizadas

    Produção

Análise da produção total e das horas de operação por mina.

    Produtividade dos equipamentos

Comparação da produtividade entre:

* Excavators
* Loaders
* Haul Trucks
* Drills

A produtividade é medida em:

```text
toneladas / hora de operação
```

    Eficiência de combustível

Análise do consumo de combustível em relação à produção:

```text
litros de combustível / tonelada produzida
```

Quanto menor esse indicador, menor o consumo de combustível por tonelada produzida.

    Análise de falhas

Avaliação de:

* quantidade de falhas;
* taxa de falhas;
* temperatura;
* vibração;
* risco de falha.

    Análise de correlação

Avaliação das relações entre variáveis operacionais, incluindo:

* horas de operação;
* produção;
* consumo de combustível;
* temperatura;
* vibração;
* produtividade;
* falhas;
* risco de falha.

    Detecção de outliers

Identificação de valores de produção potencialmente fora do comportamento esperado utilizando o método **IQR (Intervalo Interquartil)**.

---

    Visualizações

    Produção por mina

![Produção por Mina](plots/production_by_mine.png)

    Produtividade por equipamento

![Produtividade por Equipamento](plots/productivity_by_equipment.png)

    Eficiência de combustível

![Eficiência de Combustível](plots/fuel_efficiency.png)

    Temperatura vs. risco de falha

![Temperatura vs Risco de Falha](plots/temperature_vs_failure_risk.png)

    Produção diária

![Produção Diária](plots/daily_production.png)

    Produção vs. horas de operação

![Produção vs Horas](plots/production_vs_hours.png)

---

    Tecnologias utilizadas

Programação e análise

* **R**
* **Tidyverse**
* **dplyr**
* **readr**
* **ggplot2**
* **tidyr**

    Técnicas utilizadas

* Estatística descritiva
* Agregação de dados
* Análise exploratória de dados (EDA)
* Análise de correlação
* Detecção de outliers
* Comparação entre grupos
* Análise de indicadores operacionais (KPIs)
* Visualização de dados

---

    Estrutura do projeto

```text
mining_operations_analytics/
│
├── data/
│   └── mining_operations.csv
│
├── R/
│   ├── data_cleaning.R
│   ├── analysis.R
│   └── visualization.R
│
├── plots/
│   ├── production_by_mine.png
│   ├── productivity_by_equipment.png
│   ├── fuel_efficiency.png
│   ├── temperature_vs_failure_risk.png
│   ├── daily_production.png
│   └── production_vs_hours.png
│
├── reports/
│
├── README.md
└── .gitignore
```

---

    Fluxo de análise

```text
Dados operacionais
        │
        ▼
Importação dos dados
        │
        ▼
Validação e tratamento
        │
        ▼
Análise exploratória
        │
        ▼
Indicadores operacionais
        │
        ▼
Análise estatística
        │
        ▼
Visualização dos dados
        │
        ▼
Insights para o negócio
```

---

    Dados utilizados

O conjunto de dados possui **1.200 registros e 13 variáveis**.

| Variável                  | Descrição                           |
| ------------------------- | ----------------------------------- |
| `date`                    | Data da operação                    |
| `mine`                    | Identificação da mina               |
| `equipment_id`            | Identificação do equipamento        |
| `equipment_type`          | Tipo de equipamento                 |
| `operating_hours`         | Horas de operação                   |
| `production_tonnes`       | Produção em toneladas               |
| `fuel_liters`             | Consumo de combustível              |
| `failures`                | Quantidade de falhas                |
| `temperature_c`           | Temperatura do equipamento          |
| `vibration_mm_s`          | Vibração do equipamento             |
| `productivity_t_h`        | Produtividade em toneladas/hora     |
| `failure_risk`            | Indicador de risco de falha         |
| `fuel_efficiency_l_per_t` | Consumo de combustível por tonelada |

---

    Principais resultados

A análise permite identificar diferenças relevantes entre minas e equipamentos.

Entre os resultados observados:

* A **Mine C** apresentou a maior produtividade média entre as minas analisadas.
* A **Mine A** apresentou a maior produção total devido ao maior volume de horas de operação.
* Os **Excavators** apresentaram a maior produtividade média entre os tipos de equipamentos.
* A eficiência de combustível permite comparar equipamentos considerando não apenas quanto produzem, mas também o consumo necessário para essa produção.
* A análise de temperatura, vibração e risco de falha permite investigar possíveis relações entre condições operacionais e problemas nos equipamentos.

Esses indicadores demonstram como dados operacionais podem ser transformados em informações úteis para acompanhamento de desempenho e tomada de decisão.

---

    Como executar

Com o R instalado, abra o terminal na pasta principal do projeto.

Executar a análise

```powershell
R.exe --vanilla -f R/analysis.R
```

Gerar os gráficos

```powershell
R.exe --vanilla -f R/visualization.R
```

Os gráficos serão salvos automaticamente na pasta:

```text
plots/
```

O parâmetro `--vanilla` evita que o projeto dependa de um workspace previamente salvo no R, tornando a execução mais reproduzível.

---

    Possíveis melhorias futuras

O projeto pode ser expandido futuramente com:

* integração com PostgreSQL;
* consultas SQL;
* pipelines de dados;
* dashboard em R Shiny;
* geração automatizada de relatórios;
* integração com APIs;
* integração com sistemas operacionais de mineração.

Machine Learning não faz parte do escopo atual do projeto.

---

    Aviso

Este projeto utiliza dados sintéticos e não representa informações confidenciais, dados operacionais ou processos internos de nenhuma empresa real de mineração.

O objetivo é demonstrar conhecimentos práticos em **R, análise de dados, estatística e visualização de dados**, aplicados a um cenário de negócio.

---

    Autor

github.com/henridedantas

Projeto com análise de dados utilizando R.
