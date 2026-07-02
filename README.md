# Docs Analytics — dbt Learning Project

A small dbt Core project I built to learn dbt hands-on, using a dataset modeled
on real documentation/support analytics work: which help-center articles
actually deflect support tickets, and which ones need a rewrite.

This mirrors the logic behind a real initiative I led — restructuring a
Troubleshooting/Common Issues library based on support ticket data — rebuilt
here as an actual dbt project with sources, staging models, a mart, tests,
and generated docs.

## Stack

- **dbt Core** 1.11
- **DuckDB** as the local warehouse (no cloud account needed)
- Seed CSVs standing in for CMS/support-desk exports

## Project structure

```
seeds/
  raw_articles.csv          -- documentation article metadata
  raw_support_tickets.csv   -- support tickets, linked to articles where applicable
models/
  staging/
    stg_articles.sql        -- cleaned article data
    stg_support_tickets.sql -- cleaned ticket data
  marts/
    fct_article_deflection.sql -- one row per article: tickets, resolution rate, escalations
  schema.yml                -- sources, column descriptions, tests
```

## What it answers

`fct_article_deflection` surfaces, per article:
- how many support tickets referenced it
- what share it actually resolved (`deflection_rate`)
- how many still escalated despite the article existing

In this sample data, **"Debugging Failed Personalize Events" (A013)** has the
lowest deflection rate (0.67) among articles with ticket volume — a candidate
for a content rewrite, the same kind of signal used to prioritize documentation
work in a real KB restructure.

## Running it

```bash
pip install dbt-core dbt-duckdb
export DBT_PROFILES_DIR=$(pwd)
dbt seed
dbt run
dbt test
dbt docs generate
dbt docs serve
```

## Status

Learning project, built to understand dbt's core workflow (sources → staging →
marts, testing, docs generation) before applying it professionally. Not
production experience — a self-directed exercise to go from "read about dbt"
to "used dbt."
