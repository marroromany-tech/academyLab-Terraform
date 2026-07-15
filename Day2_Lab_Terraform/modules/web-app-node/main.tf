locals {
  safe_name = replace(lower(var.student_name), " ", "-")
  plan_name = "asp-${local.safe_name}"
  app_name  = "app-${local.safe_name}-${random_string.suffix.result}"
}

resource "random_string" "suffix" {
  length  = 4
  special = false
  upper   = false
}

resource "azurerm_service_plan" "plan" {
  name                = local.plan_name
  resource_group_name = var.resource_group_name
  location            = var.location
  os_type             = "Linux"
  sku_name            = var.sku_name
  tags                = var.tags
}

# 1. هذا الكود يقوم بضغط ملفات تطبيق الويب الخاص بك تلقائياً في ملف zip
data "archive_file" "lambda_zip" {
  type        = "zip"
  source_dir  = "${path.module}" # هذا يعني ضغط الملفات الموجودة في مجلد web-app-node
  output_path = "${path.module}/payload.zip"
  excludes    = ["main.tf", "variables.tf", "outputs.tf", "README.md", "payload.zip"]
}

resource "azurerm_linux_web_app" "app" {
  name                = local.app_name
  resource_group_name = var.resource_group_name
  location            = var.location
  service_plan_id     = azurerm_service_plan.plan.id
  tags                = var.tags

  # إعداد يطلب من Azure فك الضغط وبناء وتثبيت المكتبات تلقائياً
  app_settings = {
    "SCM_DO_BUILD_DURING_DEPLOYMENT" = "true"
  }

  # 2. هذا الجزء يقوم برفع ملف الـ zip المضغوط إلى Azure تلقائياً عند تشغيل terraform apply
  zip_deploy_file = data.archive_file.lambda_zip.output_path

  site_config {
    always_on = false

    # تشغيل ملف app.js المرفوع
    app_command_line = "node app.js" 

    application_stack {
      node_version = "18-lts" 
    }
  }
}