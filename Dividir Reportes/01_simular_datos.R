library(openxlsx)

# Simular datos
set.seed(123)

proveedores <- c(
  "UniCare", "NestFood", "ProGlob", "ColFresh", "KimberPro",
  "JohnMed", "ColaMax", "PepsiVida", "KraftPlus", "DanFood",
  "LorealPro", "HenkelCo", "ReckitCare", "MarsSweet", "MondelezPro"
)

skus <- paste0("SKU-", 1:50)

datos <- data.frame(
  Proveedor = sample(proveedores, 500, replace = TRUE),
  SKU       = sample(skus, 500, replace = TRUE),
  Producto  = paste0("Producto ", sample(1:50, 500, replace = TRUE)),
  Cantidad  = sample(10:500, 500, replace = TRUE),
  Venta     = round(runif(500, 50, 5000), 2),
  Fecha     = sample(seq(as.Date("2024-01-01"),
                         as.Date("2024-12-31"), by = "day"),
                     500, replace = TRUE)
)

# Guardar como Excel base
write.xlsx(datos, "data/datos_base.xlsx", sheetName = "base")

cat("Datos simulados guardados:", nrow(datos), "filas,",
    length(unique(datos$Proveedor)), "proveedores\n")
