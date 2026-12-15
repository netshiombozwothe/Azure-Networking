terraform{
    required_providers{
        azurerm = {
            source = "hashicorp/azurerm"
            version = ">= 3.0.02"
        }
    }
    required_version = ">= 1.0.0"

}

provider "azurerm"{
    features{}
}

resource "azurerm_resource_group" "finance-rg"{
    name = "network-rg"
    location = "southafricanorth"
}

resource "azurerm_virtual_network" "finance-vnet"{
    name = "finance-vnet"
    resource_group_name = azurerm_resource_group.finance-rg.name
    location = azurerm_resource_group.finance-rg.location

    address_space = ["10.0.0.0/24"]
}

resource "azurerm_subnet" "subnet1"{
    name = "subnet1"
    resource_group_name = azurerm_resource_group.finance-rg.name
    virtual_network_name = azurerm_virtual_network.finance-vnet.name

    address_prefixes = ["10.0.0.0/26"]
}

resource "azurerm_subnet" "subnet2"{
    name = "subnet2"
    virtual_network_name = azurerm_virtual_network.finance-vnet.name
    resource_group_name = azurerm_resource_group.finance-rg.name

    address_prefixes = ["10.0.0.128/26"]
}

resource "azurerm_network_security_group" "nsg1"{
    name = "nsg1"
    location = azurerm_resource_group.finance-rg.location
    resource_group_name = azurerm_resource_group.finance-rg.name

}

resource "azurerm_network_security_group" "nsg2"{
    name = "nsg2"
    location = azurerm_resource_group.finance-rg.location
    resource_group_name = azurerm_resource_group.finance-rg.name

}

resource "azurerm_subnet_network_security_group_association" "subnet1-nsg1"{
    subnet_id = azurerm_subnet.subnet1.id
    network_security_group_id = azurerm_network_security_group.nsg1.id
}
resource "azurerm_network_interface_network_security_group_association" "nic2-nsg2"{
    network_interface_id = azurerm_network_interface.nic2.id
    network_security_group_id = azurerm_network_security_group.nsg2.id
}

resource "azurerm_network_interface" "nic1"{
    name = "nic1"
    location = location = azurerm_resource_group.finance-rg.location
    resource_group_name = azurerm_resource_group.finance-rg.name

    ip_configuration{
        name = "private-ip1"
        subnet_id = azurerm_subnet.subnet1.id
        private_ip_address_allocation = "Static"
        private_ip_address = "21.0.0.10"
    }
}
resource "azurerm_network_interface" "nic2"{
    name = "nic2"
    location = azurerm_resource_group.finance-rg.location
    resource_group_name = azurerm_resource_group.finance-rg.name

    ip_configuration{
        name = "private-ip2"
        subnet_id = azurerm_subnet.subnet2.id
        private_ip_address_allocation = "Static"
        private_ip_address = "21.0.0.140"
    }
}

resource "azurerm_windows_virtual_machine" "webserver1"{
    name = "webserver1"
    location = azurerm_resource_group.finance-rg.location
    resource_group_name = azurerm_resource_group.finance-rg.name

    size = "Standard_DS1_v2"

    user_name = "azureuser"
    user_password = var.admin_password
    disable_password_authentication = false

    network_interface_ids =[azurerm_network_interface.nic1.id]

    os_disk{
        caching = "ReadWrite"
        storage_account_type = "Standard_LRS"
    }
    
    source_image_reference{
        publisher = "MicrosoftWindowsServer"
        offer ="WindowsServer"
        sku = "2022-Datacenter"
        version = "latest"
    }

}

resource "azurerm_windows_virtual_machine" "webserver2"{
    name = "webserver2"
    location = azurerm_resource_group.finance-rg.location
    resource_group_name = azurerm_resource_group.finance-rg.name

    size = "Standard_DS1_v2"

    user_name = "azureuser"
    user_password = var.admin_password
    disable_password_authentication = false
        
    network_interface_ids = [azurerm_network_interface.nic2.id]

    os_disk{
        caching = "ReadWrite"
        storage_account_type = "Standard_LRS"

    }
    source_image_reference{
        publisher = "MicrosoftWindowsServer"
        offer = "WindowsServer"
        sku = "2022-Datacenter"
        version = "latest"
    }

}

variable "admin_password"{
    type = string 
    sensitive = true
}