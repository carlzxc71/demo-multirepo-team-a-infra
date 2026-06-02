resource "azurerm_resource_group" "this" {
  name     = "rg-team-a-data-weu"
  location = "westeurope"

  tags = {
    team        = "team-a"
    environment = "production"
  }
}

resource "random_password" "postgres_admin" {
  length  = 24
  special = true
}

module "postgres" {
  source = "git::https://github.com/carlzxc71/demo-multirepo-tf-module-postgres.git?ref=v1.0.0"

  name                = "psql-team-a-weu"
  resource_group_name = azurerm_resource_group.this.name
  location            = azurerm_resource_group.this.location

  administrator_login    = "teamaadmin"
  administrator_password = random_password.postgres_admin.result

  backup_retention_days = 14
}
