# dbt_dw — SQL Server practice project

Extract this folder under C:\DataEngineering_Practice\dbt_dw and open it in VS Code.
Run from the dbt_dw folder:

    python -m venv .venv
    .\.venv\Scripts\python.exe -m pip install dbt-sqlserver
    .\.venv\Scripts\dbt.exe --version
    .\.venv\Scripts\dbt.exe debug --profiles-dir .

The profile uses Windows login, ODBC Driver 18, and assumes TCP port 1433.
If debug fails, check the server TCP setup. trust_cert: true is for local
training only; use certificate verification for production.

Only after the connection succeeds:

    .\.venv\Scripts\dbt.exe test --select "source:*" --profiles-dir .
    .\.venv\Scripts\dbt.exe build --select path:models/stage --profiles-dir .

The stage models use the same names as the manually created stage tables.
A build may rebuild those stage tables, but does not modify crm or erp.
Once dbt manages stage, stop invoking stage.usp_refresh_stage for those tables.
prep, ssot and presentation are intentionally empty for the next lessons.
Warnings for unused folder configs are expected until models are added.
The custom schema macro uses exact schema names only for the local target.
For other targets it retains a prefix to keep environments separate.

A prep model can select from {{ ref('stg_crm__customers') }}.
Models under models/prep use schema prep; models under models/ssot use ssot;
models under models/presentation use presentation.
