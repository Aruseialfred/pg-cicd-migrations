# PostgreSQL CI/CD Migration Pipeline

Versioned PostgreSQL migrations with an idempotent Bash runner, SQL integrity assertions, and automated GitHub Actions verification on every Pull Request.

## Local Usage

    export DATABASE_URL="postgresql://user:password@localhost:5432/dbname"
    ./scripts/migrate.sh
    psql "$DATABASE_URL" -v ON_ERROR_STOP=1 -f tests/test_schema.sql
