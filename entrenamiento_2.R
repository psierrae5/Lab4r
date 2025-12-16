#Cargamos libreías y datos

library(dplyr)
library(tidyr)
data(mtcars)
df <- as.data.frame(mtcars)

print("Cargamos el dataset mtcars:")
print(head(df))

# 2. Selección de columnas y filtrado

df_filtrado <- df %>%
  select(mpg, cyl, hp, gear) %>%
  filter(cyl > 4)

print("Selección de columnas y filtrado (cyl > 4):")
print(df_filtrado)

# 3. Ordenación y renombrado

df_3 <- df_filtrado %>% arrange(desc(hp)) %>% rename(consumo = mpg,potencia = hp)

print("Datos ordenados por potencia y columnas renombradas:")
print(df_3)

# 4. Nueva columna y agregación

df_4 <- df_3 %>% mutate(eficiencia = consumo / potencia)

print("Datos con nueva columna eficiencia:")
print(df_4)

df_4_2 <- df_4 %>% group_by(cyl) %>% summarise(consumo_medio = mean(consumo),potencia_maxima = max(potencia),.groups = "drop")

print("Agregación por cilindros:")
print(df_4_2)

# 5. Creación del segundo dataframe y unión

df_5 <- data.frame(gear = c(3, 4, 5),tipo_transmision = c("Manual", "Automática", "Semiautomática"))

df_5 <- df_4 %>%
  left_join(df_5, by = "gear")

print("Dataframe tras left_join con tipo de transmisión:")
print(df_5)

# Transformaciones

df_6_1 <- df_5 %>% pivot_longer(cols = c(consumo, potencia, eficiencia), names_to = "medida",values_to = "valor")

print("Dataframe en formato largo:")
print(head(df_6_1))

# Duplicados y agregación
df_6_2 <- df_6_1 %>% group_by(cyl, gear, tipo_transmision, medida) %>% summarise(valor = mean(valor), .groups = "drop")

print("Combinaciones duplicadas identificadas y agregadas con mean():")
print(df_6_2)

# Transformación de vuelta a formato ancho
df_6_3 <- df_6_2 %>% pivot_wider(names_from = medida,values_from = valor)

print("Aplicamos pivot_wider():")
print(df_6_3)
