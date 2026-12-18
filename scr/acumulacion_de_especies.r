library(vegan)
library(tidyverse)
library(ggplot2)

# ---- CURVA DE ACUMULACIÓN PARA TODOS LOS PUNTOS

avistamientos_totales <- read_csv("data/treated_data/avistamientos_totales.csv")

df_total <- avistamientos_totales|> select(especie, conteo, fecha) |> 
  pivot_wider(names_from = especie, values_from = conteo, values_fill = 0, values_fn = sum) |> 
  column_to_rownames(var = "fecha")

total_individuos <- df_total |> colSums() 
eje_x <- 1:sum(total_individuos)
especies_esperadas <-rarefy(total_individuos, sample = eje_x, se = TRUE)

a <- data.frame(n_individuos = eje_x, eje_y = especies_esperadas[1,], se = especies_esperadas[2,] )

ggplot(a)+aes(x= n_individuos, y= eje_y)+
  geom_line()+
  geom_ribbon(aes(ymin = eje_y-se, ymax = eje_y+se),  alpha = 0.20)+theme_bw()+
  labs(x= "Cantidad de individuos avistados", y= "Cantidad de especies esperadas")
