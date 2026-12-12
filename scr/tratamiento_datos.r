library(dplyr)
library(tidyr)
library(readr)

# ------------------ HACIENDAS ------------------------

haciendas_nov_16 <- read_csv("data/raw_data/haciendas_nov_16.CSV",
col_types = cols(comentarios = col_skip()))

haciendas_nov_28 <- read_csv("data/raw_data/haciendas_nov_28.CSV",
col_types = cols(comentarios = col_skip()))

haciendas_oct_30 <- read_csv("data/raw_data/haciendas_oct_30.CSV",
col_types = cols(comentarios = col_skip()))

haciendas_total <- bind_rows(haciendas_oct_30, haciendas_nov_16, haciendas_nov_28)|>
                      separate(fecha, into =c("fecha", "hora"),sep = " ") |> 
                      select(-hora) |> mutate(punto = "haciendas")

write_csv(haciendas_total, file = "treated_data_haciendas.csv")

#--------------------- RELLENO SANITARIO --------------------

relleno_sanitario_oct_30 <- read_csv("data/raw_data/relleno_sanitario_oct_30.CSV",
col_types = cols(comentarios = col_skip()))

relleno_sanitario_nov_16 <- read_csv("data/raw_data/relleno_sanitario_nov_16.CSV",
col_types = cols(comentarios = col_skip()))

relleno_sanitario_nov_28 <- read_csv("data/raw_data/relleno_sanitario_nov_28.CSV",
col_types = cols(comentarios = col_skip()))

relleno_sanitario_total <- bind_rows(relleno_sanitario_oct_30, relleno_sanitario_nov_16, relleno_sanitario_nov_28) |> 
  separate(col = fecha, into = c("fecha", "hora"), sep = " ") |> 
  select(-hora) |> mutate(punto = "relleno sanitario")

write_csv(relleno_sanitario_total, file = "treated_data_relleno_sanitario.csv")

#------------------------- DATOS FINALES --------------------------

bind_rows(relleno_sanitario_total, haciendas_total) |> write_csv(file = "avistamientos_totales.csv")

