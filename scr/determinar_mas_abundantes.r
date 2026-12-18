library(dplyr)
library(ggplot2)

avistamientos_totales <- read_csv("data/treated_data/avistamientos_totales.csv")

#-- Determinar ordenes más y menos abundantes

orden <- avistamientos_totales |>  group_by(orden) |>  summarise(sum(conteo))

ggplot(avistamientos_totales)+aes(x = conteo, y = orden)+
  geom_col(fill = "steelblue")+theme_minimal()


# -- Determinar Familias más y menos abundantes

familia <- avistamientos_totales |> group_by(familia) |>  summarise(sum(conteo))

ggplot(avistamientos_totales)+aes(x = conteo, y = familia)+
  geom_col(fill = "red")+theme_minimal()

# --- Determinar las especies más y menos abundantes

especie <- avistamientos_totales |> group_by(especie) |>  summarise(sum(conteo))

ggplot(avistamientos_totales)+aes(x = conteo, y = especie)+
  geom_col(fill = "green4")+theme_minimal()



