library(tidyverse)
library(vegan)

#--- ESTIMADORES NO PARAMETRICOS PARA TODO EL MUESTREO

avistamientos_totales <- read_csv("data/treated_data/avistamientos_totales.csv")

df_total <- avistamientos_totales|> select(especie, conteo, fecha) |> 
  pivot_wider(names_from = especie, values_from = conteo, values_fill = 0, values_fn = sum) |> 
  column_to_rownames(var = "fecha")


total <- df_total |> colSums() |> estimateR() |>data.frame() |>
  rownames_to_column(var = "Estimador")

total$estimateR.colSums.df_total.. <- round(total$estimateR.colSums.df_total.., digits = 2)


#-- TABLA PARA MOSTRAR ESTIMADORES NO PARAMETRICOS 

a <- data.frame(
  Estimador = c("CHAO1", "ACE"),
  "Riqueza estimada" = total[c(2,4),2],
  "Incertidumbre" = c(sprintf("± %s", total[3,2]), sprintf("± %s", total[5,2])),
  "Especies faltantes" = c(total[2,2] - total[1,2], total[4,2]-total[1,2] ),
  `% representado`= c(
    round(total[1,2]/total[2,2]*100, digits = 2),
    round(total[1,2]/total[4,2]*100, digits= 2)
  ), check.names = FALSE
)

library(tinytable)
tt(a) |> theme_typst()
