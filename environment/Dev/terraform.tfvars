# ============================
# Resource Groups
# ============================

rgs = {
  rg1 = {
    rg_name    = "jd-devrg001"
    location   = "Japan East"
    managed_by = null
    tags = {
      environment = "dev"
      owner       = "jd"
      project     = "todo_app"
      costcenter  = "IT-001"
    }
  }
}

# ============================
# Storage Accounts
# ============================

stg_details = {
  stg1 = {
    stg_name                 = "devstgjd001"
    location                 = "Japan East"
    rg_name                  = "jd-devrg001"
    account_replication_type = "LRS"
    account_tier             = "Standard"
    access_tier              = "Cool"
    account_kind             = "StorageV2"
    is_hns_enabled           = true
    tags = {
      environment = "dev"
      owner       = "jd"
      project     = "todo_app"
      costcenter  = "IT-001"
    }
  }
}

# ============================
# Virtual Network & Subnets
# ============================

networks = {
  vnet1 = {
    vnet_name     = "devvnet002"
    location      = "Japan East"
    rg_name       = "jd-devrg001"
    address_space = ["10.0.0.0/24"]
    tags = {
      environment = "dev"
      owner       = "jd"
      project     = "todo_app"
      costcenter  = "IT-001"
    }
    subnets = [
      {
        name             = "frontend-subnet"
        address_prefixes = ["10.0.0.0/28"]
      },
      {
        name             = "backend-subnet"
        address_prefixes = ["10.0.0.64/28"]
      }
    ]
  }
}

# ============================
# Network Security Groups
# ============================

nsgs = {
  web_nsg = {
    nsg_name = "web-nsg"
    location = "Japan East"
    rg_name  = "jd-devrg001"
    security_rules = [
      {
        rule_name                  = "Allow-HTTP"
        priority                   = 100
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        source_port_range          = "*"
        destination_port_range     = "80"
        source_address_prefix      = "*"
        destination_address_prefix = "*"
      },
      {
        rule_name                  = "Allow-SSH"
        priority                   = 110
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        source_port_range          = "*"
        destination_port_range     = "22"
        source_address_prefix      = "*"
        destination_address_prefix = "*"
      }
    ]
  }
}

# ============================
# Public IP
# ============================

pip_details = {
  pip1 = {
    pip_name             = "fe-devjdpip001"
    rg_name              = "jd-devrg001"
    location             = "Japan East"
    allocation_method    = "Static"
    ddos_protection_mode = "Enabled"
    sku                  = "Standard"
    tags = {
      environment = "dev"
      owner       = "jd"
      project     = "todo_app"
      costcenter  = "IT-001"
    }
  }
}

# ============================
# Virtual Machines
# ============================

vms = {
  frontend_vm = {
    nic_name         = "front-nic"
    location         = "Japan East"
    rg_name          = "jd-devrg001"
    subnet_name      = "frontend-subnet"
    pip_name         = "fe-devjdpip001"
    vnet_name        = "devvnet002"
    vm_name          = "frontendjdvm001"
    size             = "Standard_F2"
    kv_name          = "devjdkv"
    admin_username   = "adminuser"
    admin_password   = "admin@123456"
    enable_public_ip = true
    source_image_reference = {
      publisher = "Canonical"
      offer     = "0001-com-ubuntu-server-jammy"
      sku       = "22_04-lts"
      version   = "latest"
    }
  }
}

# ============================
# Key Vault
# ============================

kv = {
  kv1 = {
    kv_name  = "devjdkv"
    location = "Japan East"
    rg_name  = "jd-devrg001"
  }
}

# ============================
# Key Vault Secrets
# ============================

kv_data = {
  kvdata1 = {
    kv_name = "devjdkv"
    rg_name = "jd-devrg001"
  }
}

kv_secret = {
  secret1 = {
    kv_secret_name  = "username"
    kv_secret_value = "adminuser"
  }
  secret2 = {
    kv_secret_name  = "password"
    kv_secret_value = "adminuser@123456"
  }
}

# ============================
# MSSQL Server
# ============================

sql_servers = {
  sqlserver1 = {
    sql_svr_name                 = "dev-sql-server001"
    rg_name                      = "jd-devrg001"
    location                     = "Japan East"
    administrator_login          = "adminuser"
    administrator_login_password = "sqlPassword@123456"
    tags = {
      environment = "dev"
      owner       = "jd"
      project     = "todo_app"
      costcenter  = "IT-001"
    }
  }
}

# ============================
# MSSQL Database
# ============================

sql_databases = {
  sqldb1 = {
    db_name      = "dev-jd-sql-db001"
    sql_svr_name = "dev-sql-server001"
    rg_name      = "jd-devrg001"
    tags = {
      environment = "dev"
      owner       = "jd"
      project     = "todo_app"
      costcenter  = "IT-001"
    }
  }
}
