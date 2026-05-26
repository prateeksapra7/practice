resource "random_string" "test_random" {
  length = 6
  special = false
  lower = true
  upper = false
}

resource "azurerm_resource_group" "test_resource" {
  name = random_string.test_random.result
  location = var.location
}