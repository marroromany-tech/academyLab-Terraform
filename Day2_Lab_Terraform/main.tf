module "web_app" {
  source = "./modules/web-app-node"

  student_name        = var.student_name
  resource_group_name = data.azurerm_resource_group.lab.name
  location            = data.azurerm_resource_group.lab.location
  sku_name            = var.sku_name
  tags                = var.tags
}

# 1. توليد كلمة مرور عشوائية وقوية لقاعدة البيانات
resource "random_password" "db_password" {
  length           = 16
  special          = true
  override_special = "!#$%&*()-_=+[]{}<>:?"
}

# 2. إنشاء خادم قاعدة البيانات Azure SQL Server
resource "azurerm_mssql_server" "sql_server" {
  name                         = "mario-sql-server-lab-unique" # اسم بسيط وفريد عالمياً
  resource_group_name          = data.azurerm_resource_group.lab.name
  location                     = data.azurerm_resource_group.lab.location
  version                      = "12.0"
  administrator_login          = "dbadmin"
  administrator_login_password = random_password.db_password.result # ربطه بكلمة المرور العشوائية
}

# 3. إنشاء قاعدة البيانات نفسها Azure SQL Database
resource "azurerm_mssql_database" "sql_db" {
  name                 = "remo-db"
  server_id            = azurerm_mssql_server.sql_server.id
  collation            = "SQL_Latin1_General_CP1_CI_AS"
  license_type         = "BasePrice"
  max_size_gb          = 2
  sku_name             = "Basic" # حجم صغير ومناسب للـ Lab والاختبارات
  storage_account_type = "Local" # الحل: استخدام التخزين المحلي لتخطي قيد الـ Geo-Redundant في هذه المنطقة
}