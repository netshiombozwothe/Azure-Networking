terraform{
    required_providers{
        name = "hashicorp/azurerm"
        version = ">= 3.0.02"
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
    
    location = azurerm_resource_group.finance-rg.location

    address_space = ["21.0.0.0/25"]
}

resource "azurerm_subnet" "subnet1"{
    name = "subnet1"
    virtual_network_name = azurerm_virtual_network.finance-vnet.name

    address_prefix = ["21.0.0.0/26"]
}

resource "azurerm_subnet" "subnet2"{
    name = "subnet2"
    virtual_network_name = azurerm_virtual_network.finance-vnet.name

    address_prefix = ["21.0.0.128/26"]
}

resource "azurerm_network_security_group" "nsg1"{
    name = "nsg1"
    location = azurerm_resource_group.finance-rg.location

}

resource "azurerm_network_security_group" "nsg2"{
    name = "nsg2"
    location = azurerm_resource_group.finance-rg.location

}

resource azurerm_network_security_group_association "nsg1"{
    subnet_id = azurerm_subnet.subnet1.id
}
resource azurerm_network_security_group_association "nsg2"{
    network_interface_ids = azurerm_network_interface.nic2.id
}

resource "azurerm_network_interface" "nic1"{
    name = "nic1"
    location = location = azurerm_resource_group.finance-rg.location

    subnet_id = azurerm_subnet.subnet1.id

    private_ip{
        name = "private-ip1"
        private_ip_addressing = "static"
        private_ip = "21.0.0.10"
    }
}
resource "azurerm_network_interface" "nic2"{
    name = "nic2"
    location = azurerm_resource_group.finance-rg.location

    subnet_id = azurerm_subnet.subnet2.id

    private_ip{
        name = "private-ip2"
        private_ip_addressing = "static"
        private_ip = "21.0.0.140"
    }
}

resource "azurerm_windows_virtual_machine" "webserver1"{
    name = "webserver1"
    location = azurerm_resource_group.finance-rg.location

    size = "Standard_B2s_v1"

    user_name = "azureuser"
    user_password = ""
    disable_password_protection = false

    network_interface_ids{azurerm_network_interface.nic1.id}

    os_disk{
        = Premium
        sku = Standard_LRS
    }
    
    reference{
        = "Microsoft"
        ="WindowsServer"
        = "2022Datacenter"
    }

}

resource "azurerm_windows_virtual_machine" "webserver2"{
    name = "webserver2"
    location = azurerm_resource_group.finance-rg.location

    size = "Standard_B2s-v1"

    user_name = "azureuser"
    user_password = ""
    disable_password_protection = false
        
    network_interface_ids{azurerm_network_interface.nic2.id}

}