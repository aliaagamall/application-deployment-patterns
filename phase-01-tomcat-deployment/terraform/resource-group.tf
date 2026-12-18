resource "azurerm_resource_group" "main" {
  name     = "rg-appdeploy-tomcat"
  location = "spaincentral"

  tags = {
    project = "application-deployment-patterns"
    phase   = "phase-01"
  }
}