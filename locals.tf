locals {
  tags = {
    "Resource Owner"    = "Dhruvi"
    "createdAt"         = formatdate("DD-MM-YYYY", timestamp())
    "Business Unit"     = "eInfochips"
    "Sub Business Unit" = "PES-IA"
    "Project Name"      = "Testing and Learning"
    "Delivery Manager"  = "Shahid Raza"
  }
}