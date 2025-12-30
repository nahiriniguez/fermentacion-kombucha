# ============================================================================
# ANÁLISIS ESTADÍSTICO AVANZADO
# ============================================================================

library(dplyr)
library(ggplot2)

datos <- read.csv("~/all-projects/biotecnologia/01-monitor-ph-kombucha/datos/fermentacion_kombucha_simulada.csv")

# MODELO DE REGRESIÓN: Predecir pH basado en día
modelo <- lm(pH ~ poly(dia, 3) + temperatura_C, data = datos)

cat("\n=== MODELO DE REGRESIÓN ===\n")
summary(modelo)

# Predicciones
datos$pH_predicho <- predict(modelo, datos)
datos$residuos <- datos$pH - datos$pH_predicho

# PRUEBA T: ¿Temperatura afecta pH?
grupo_frio <- datos %>% filter(temperatura_C < 24)
grupo_calido <- datos %>% filter(temperatura_C > 26)

t_test <- t.test(grupo_frio$pH, grupo_calido$pH)
cat("\n=== PRUEBA T: TEMPERATURA vs pH ===\n")
print(t_test)

# GRÁFICO: Modelo vs Real
p4 <- ggplot(datos, aes(x = dia)) +
  geom_point(aes(y = pH), alpha = 0.2, size = 0.5) +
  geom_line(aes(y = pH_predicho), color = "red", size = 1.2) +
  labs(
    title = "Modelo Predictivo de pH",
    subtitle = paste("R² =", round(summary(modelo)$r.squared, 3)),
    x = "Días",
    y = "pH"
  ) +
  theme_minimal()

ggsave("~/all-projects/biotecnologia/01-monitor-ph-kombucha/resultados/04_modelo_predictivo.png", p4,
       width = 10, height = 6, dpi = 300)

# ANÁLISIS DE RESIDUOS
p5 <- ggplot(datos, aes(x = pH_predicho, y = residuos)) +
  geom_point(alpha = 0.3) +
  geom_hline(yintercept = 0, color = "red", linetype = "dashed") +
  geom_smooth(method = "loess", color = "blue") +
  labs(
    title = "Análisis de Residuos del Modelo",
    x = "pH Predicho",
    y = "Residuos"
  ) +
  theme_minimal()
ggsave("~/all-projects/biotecnologia/01-monitor-ph-kombucha/resultados/05_residuos.png", p5,
       width = 8, height = 6, dpi = 300)

print("✅ Análisis estadístico completado")