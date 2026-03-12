resource "azurerm_resource_group" "this" {
  name     = "rg-team-a-data-weu"
  location = "westeurope"

  tags = {
    team        = "team-a"
    environment = "production"
  }
}
