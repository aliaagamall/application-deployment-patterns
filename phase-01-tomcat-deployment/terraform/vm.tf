# Jenkins Server

resource "azurerm_public_ip" "jenkins" {
  name                = "pip-vm-jenkins"
  location            = azurerm_resource_group.main.location
  resource_group_name = azurerm_resource_group.main.name

  allocation_method = "Static"
  sku               = "Standard"

  tags = {
    project = "application-deployment-patterns"
    phase   = "phase-01"
    service = "jenkins"
  }
}

resource "azurerm_network_interface" "jenkins" {
  name                = "nic-vm-jenkins"
  location            = azurerm_resource_group.main.location
  resource_group_name = azurerm_resource_group.main.name

  ip_configuration {
    name                          = "internal"
    subnet_id                     = azurerm_subnet.main.id
    private_ip_address_allocation = "Dynamic"
    public_ip_address_id          = azurerm_public_ip.jenkins.id
  }

  tags = {
    project = "application-deployment-patterns"
    phase   = "phase-01"
    service = "jenkins"
  }
}

resource "azurerm_network_interface_security_group_association" "jenkins" {
  network_interface_id      = azurerm_network_interface.jenkins.id
  network_security_group_id = azurerm_network_security_group.main.id
}

resource "azurerm_linux_virtual_machine" "jenkins" {
  name                = "vm-jenkins"
  computer_name       = "vm-jenkins"
  location            = azurerm_resource_group.main.location
  resource_group_name = azurerm_resource_group.main.name
  size                = "Standard_D2_v4"

  admin_username                  = "azureuser"
  disable_password_authentication = true

  network_interface_ids = [
    azurerm_network_interface.jenkins.id
  ]

  admin_ssh_key {
    username   = "azureuser"
    public_key = file(pathexpand("~/.ssh/id_ed25519.pub"))
  }

  os_disk {
    name                 = "osdisk-vm-jenkins"
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts-gen2"
    version   = "latest"
  }

  tags = {
    project = "application-deployment-patterns"
    phase   = "phase-01"
    service = "jenkins"
  }
}


# Tomcat Server

resource "azurerm_public_ip" "tomcat" {
  name                = "pip-vm-tomcat"
  location            = azurerm_resource_group.main.location
  resource_group_name = azurerm_resource_group.main.name

  allocation_method = "Static"
  sku               = "Standard"

  tags = {
    project = "application-deployment-patterns"
    phase   = "phase-01"
    service = "tomcat"
  }
}

resource "azurerm_network_interface" "tomcat" {
  name                = "nic-vm-tomcat"
  location            = azurerm_resource_group.main.location
  resource_group_name = azurerm_resource_group.main.name

  ip_configuration {
    name                          = "internal"
    subnet_id                     = azurerm_subnet.main.id
    private_ip_address_allocation = "Dynamic"
    public_ip_address_id          = azurerm_public_ip.tomcat.id
  }

  tags = {
    project = "application-deployment-patterns"
    phase   = "phase-01"
    service = "tomcat"
  }
}

resource "azurerm_network_interface_security_group_association" "tomcat" {
  network_interface_id      = azurerm_network_interface.tomcat.id
  network_security_group_id = azurerm_network_security_group.main.id
}

resource "azurerm_linux_virtual_machine" "tomcat" {
  name                = "vm-tomcat"
  computer_name       = "vm-tomcat"
  location            = azurerm_resource_group.main.location
  resource_group_name = azurerm_resource_group.main.name
  size                = "Standard_D2_v4"

  admin_username                  = "azureuser"
  disable_password_authentication = true

  network_interface_ids = [
    azurerm_network_interface.tomcat.id
  ]

  admin_ssh_key {
    username   = "azureuser"
    public_key = file(pathexpand("~/.ssh/id_ed25519.pub"))
  }

  os_disk {
    name                 = "osdisk-vm-tomcat"
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts-gen2"
    version   = "latest"
  }

  tags = {
    project = "application-deployment-patterns"
    phase   = "phase-01"
    service = "tomcat"
  }
}
