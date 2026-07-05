library(openxlsx)
library(dplyr)
# install.packages("openxlsx")
# install.packages("dplyr")

# ── CONFIGURACIÓN ──────────────────────────────────────────
# Cambia estos valores según tu archivo y plantilla
archivo_base       <- "Data/datos_base.xlsx"
archivo_plantilla  <- "Data/plantilla.xlsx"
carpeta_salida     <- "Reportes_Proveedores"
columnas_exportar  <- c("Proveedor", "SKU", "Producto",
                        "Cantidad", "Venta", "Fecha")  # Columnas a exportar en orden
fila_inicio        <- 9                 # Fila donde empiezan los datos en la plantilla
columna_inicio     <- 2                 # Columna donde empiezan los datos en la plantilla

columna_separar    <- "Proveedor"       # Cambia por Cliente, Region, etc.
hoja_datos         <- "base"            # Nombre de la hoja en tu archivo base

# ── PREPARACIÓN ────────────────────────────────────────────
if (!dir.exists(carpeta_salida)) dir.create(carpeta_salida)

# ── LEER DATOS ─────────────────────────────────────────────
datos <- read.xlsx(archivo_base, sheet = hoja_datos)

# str(datos)  # útil para verificar tipos de variables

datos <- datos |>
  mutate(Fecha = as.Date(Fecha, origin = "1899-12-30"))

cat("Datos cargados:", nrow(datos), "filas\n")
cat("Valores únicos en", columna_separar, ":",
    length(unique(datos[[columna_separar]])), "\n\n")

# ── PROCESAR POR PROVEEDOR ─────────────────────────────────
valores <- unique(datos[[columna_separar]])

for (valor in valores) {
  
  # Filtrar y seleccionar columnas
  datos_filtrados <- datos |>
    filter(.data[[columna_separar]] == valor) |>
    select(all_of(columnas_exportar))
  
  # Cargar plantilla fresca en cada iteración
  wb <- loadWorkbook(archivo_plantilla)
  
  # Pegar datos en la plantilla
  writeData(
    wb,
    sheet    = hoja_datos,
    x        = datos_filtrados,
    startRow = fila_inicio,
    startCol = columna_inicio,
    colNames = FALSE
  )
  
  # Nombre del archivo de salida
  nombre_archivo <- file.path(
    carpeta_salida,
    paste0("Reporte_", valor, "_", Sys.Date(), ".xlsx")
  )
  
  # Guardar
  saveWorkbook(wb, nombre_archivo, overwrite = TRUE)
  cat("Guardado:", nombre_archivo, "\n")
}

cat("\nProceso completado:", length(valores), "archivos generados en",
    carpeta_salida, "\n") 