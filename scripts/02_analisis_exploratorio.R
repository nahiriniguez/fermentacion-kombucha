# ============================================================================
# ANÁLISIS EXPLORATORIO DE DATOS
# ============================================================================

library(dplyr)
library(ggplot2)
library(tidyr)

# Cargar datos
datos <- read.csv("~/all-projects/biotecnologia/01-monitor-ph-kombucha/datos/fermentacion_kombucha_simulada.csv")
datos$timestamp <- as.POSIXct(datos$timestamp)
datos$fase <-factor(datos$fase, levels = c(
  "Lag (adaptación)",
  "Exponencial (activa)",
  "Estacionaria (maduración)",
  "Declive (final)"
))

# ESTADÍSTICAS DESCRIPTIVAS
cat("\n=== ESTADÍSTICAS POR FASE ===\n")
stats_fase <- datos %>%
  group_by(fase) %>%
  summarise(
    n_mediciones = n(),
    pH_promedio = mean(pH),
    pH_sd = sd(pH),
    temp_promedio = mean(temperatura_C),
    temp_sd = sd(temperatura_C),
    duracion_dias = max(dia) - min(dia)
  )
print(stats_fase)

# CORRELACIÓN
cat("\n=== CORRELACIÓN pH - TEMPERATURA ===\n")
correlacion <- cor(datos$pH, datos$temperatura_C)
print(paste("Coeficiente de correlación:", round(correlacion, 3)))

# GRÁFICO 1: Evolución temporal dual
p1 <- ggplot(datos, aes(x = dia)) +
  geom_line(aes(y = pH, color = "pH"), size = 1) +
  geom_line(aes(y = temperatura_C / 6, color = "Temperatura"), size = 1) +
  geom_hline(yintercept = c(2.5, 4.5), linetype = "dashed", alpha = 0.5) +
  scale_y_continuous(
    name = "pH",
    sec.axis = sec_axis(~.*6, name = "Temperatura (°C)")
  ) +
  scale_color_manual(values = c("pH" = "#E63946", "Temperatura" = "#457B9D")) +
  facet_wrap(~fase, scales = "free_x", nrow = 1) +
  labs(
    title = "Monitoreo de Fermentación de Kombucha",
    subtitle = "pH y temperatura durante 14 días",
    x = "Días de fermentación",
    color = "Variable"
  ) +
  theme_minimal() +
  theme(
    legend.position = "bottom",
    plot.title = element_text(size = 16, face = "bold"),
    strip.text = element_text(face = "bold")
  )

ggsave("~/all-projects/biotecnologia/01-monitor-ph-kombucha/resultados/01_evolucion_temporal.png", p1, 
       width = 12, height = 6, dpi = 300)

# GRÁFICO 2: Distribución de pH por fase
p2 <- ggplot(datos, aes(x = fase, y = pH, fill = fase)) +
  geom_violin(alpha = 0.7) +
  geom_boxplot(width = 0.2, alpha = 0.5) +
  geom_hline(yintercept = c(2.5, 4.5), linetype = "dashed", color = "red") +
  labs(
    title = "Distribución de pH por Fase de Fermentación",
    x = "Fase",
    y = "pH"
  ) +
  theme_minimal() +
  theme(legend.position = "none")

ggsave("~/all-projects/biotecnologia/01-monitor-ph-kombucha/resultados/02_distribucion_pH.png", p2,
       width = 10, height = 6, dpi = 300)

# GRÁFICO 3: Heatmap hora del día vs día
datos_matriz <- datos %>%
  mutate(hora_redondeada = round(hora)) %>%
  group_by(dia_entero = floor(dia), hora_redondeada) %>%
  summarise(pH_promedio = mean(pH), .groups = "drop")

p3 <- ggplot(datos_matriz, aes(x = dia_entero, y = hora_redondeada, fill = pH_promedio)) +
  geom_tile() +
  scale_fill_gradient2(
    low = "#2A9D8F", mid = "#E9C46A", high = "#E76F51",
    midpoint = 3.5, name = "pH"
  ) +
  labs(
    title = "Patrón Temporal de pH",
    subtitle = "Variación circadiana durante fermentación",
    x = "Día",
    y = "Hora del día"
  ) +
  theme_minimal()

ggsave("~/all-projects/biotecnologia/01-monitor-ph-kombucha/resultados/03_heatmap_temporal.png", p3,
       width = 10, height = 6, dpi = 300)

print("✅ Análisis exploratorio completado")
print("📊 Gráficos guardados en resultados/")