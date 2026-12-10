# Retention Analytics with dbt and BigQuery

A hands-on project building a tested, version-controlled analytics pipeline on BigQuery with dbt. It uses Google's public `thelook_ecommerce` dataset (a fictional online store) to explore customer retention: repeat purchases, cohorts, and returns.

## Stack

- BigQuery (sandbox) as the warehouse
- dbt Core for modeling and testing
- Git and GitHub for version control and pull requests

## Status

In progress.

- [x] dbt project connected to BigQuery
- [x] Source declaration and staging model for orders, with tests
- [ ] Customer-level and cohort retention models
- [ ] Automated checks on pull requests (GitHub Actions)
- [ ] Small Cloudflare Worker serving a result

## Repository layout

    retention_dbt/
      models/staging/    sources, staging models, and tests

## Running it locally

1. Install dbt: `pip install dbt-bigquery`
2. Authenticate: `gcloud auth application-default login`
3. Configure a BigQuery profile named `retention_dbt` in `~/.dbt/profiles.yml` (OAuth, location `US`)
4. From the `retention_dbt` folder, run `dbt build`

BigQuery sandbox objects expire after 60 days, so rebuild anytime with `dbt build`.
