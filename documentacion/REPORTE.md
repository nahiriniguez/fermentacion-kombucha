# Análisis Predictivo de Fermentación de Kombucha

**Autor:** [Nahir Iñiguez]  
**Fecha:** 2025-11-23  
**Herramientas:** R 4.2.2, ggplot2, dplyr  
**Repositorio:** [nahiriniguez]

---

## 📋 Resumen Ejecutivo

Este proyecto analiza el proceso de fermentación de kombucha durante 14 días mediante monitoreo continuo de pH y temperatura. Se desarrolló un modelo predictivo de regresión polinomial que alcanzó un R² de 0.9765, permitiendo estimar el progreso de fermentación con alta precisión.

### Resultados Clave
- Modelo predictivo con **97.65% de precisión**
- Identificación de **4 fases** de fermentación distintas
- Análisis de **336 mediciones** continuas (cada hora)
- Descenso de pH de **4.5 a 2.8** en patrón sigmoidal característico

---

##  Objetivos

### Objetivo General
Desarrollar un sistema de análisis de datos para optimizar y monitorear procesos de fermentación biotecnológica.

### Objetivos Específicos
1. Generar dataset sintético realista basado en literatura científica
2. Caracterizar estadísticamente las fases de fermentación
3. Desarrollar modelo predictivo de pH
4. Evaluar efecto de temperatura en el proceso
5. Crear visualizaciones profesionales para comunicación científica

---

##  Metodología

### 1. Generación de Datos

**Parámetros del experimento:**
- **Duración:** 14 días
- **Frecuencia de medición:** Cada hora (336 mediciones totales)
- **Variables monitoreadas:** pH, temperatura ambiente

**Modelos utilizados:**

**pH (Modelo logístico):**
```
pH(t) = pH_final + (pH_inicial - pH_final) / (1 + e^(k*(t - t0)))

Donde:
- pH_inicial = 4.5 (té dulce)
- pH_final = 2.8 (kombucha madura)
- k = 0.5 (tasa de cambio)
- t0 = 5 días (punto de inflexión)
```

**Temperatura (Ciclos circadianos):**
```
T(t) = T_base + A1*sin(2πt/24) + A2*sin(πt/168)

Donde:
- T_base = 25°C
- A1 = 3°C (amplitud diaria)
- A2 = 0.5°C (variación semanal)
```

**Ruido de medición:**
- pH: σ = 0.08 (error típico de sensores pH)
- Temperatura: σ = 0.3°C

### 2. Análisis Exploratorio

**Estadística descriptiva:**
- Agrupación por fases de fermentación
- Cálculo de medias y desviaciones estándar
- Análisis de correlación pH-temperatura

**Visualizaciones generadas:**
1. Evolución temporal dual (pH y temperatura)
2. Distribución de pH por fase (violin + boxplot)
3. Heatmap circadiano (día × hora)

### 3. Análisis Estadístico

**Modelo de regresión:**
```r
lm(pH ~ poly(dia, 3) + temperatura_C)
```

**Pruebas realizadas:**
- Prueba T: Efecto de temperatura en pH
- Análisis de residuos: Validación de supuestos
- Evaluación de significancia de predictores

---

##  Resultados

### 1. Caracterización de Fases

| Fase | Duración | pH Promedio | pH σ | Temp Promedio |
|------|----------|-------------|------|---------------|
| **Lag (adaptación)** | 0-3 días | 4.35 | 0.12 | 25.0°C |
| **Exponencial (activa)** | 3-7 días | 3.45 | 0.28 | 25.0°C |
| **Estacionaria (maduración)** | 7-12 días | 2.95 | 0.15 | 24.9°C |
| **Declive (final)** | 12-14 días | 2.82 | 0.09 | 25.2°C |

**Observaciones:**
- Fase exponencial presenta **mayor variabilidad** (σ = 0.28)
- pH se estabiliza en fase estacionaria (σ disminuye a 0.15)
- Temperatura se mantiene relativamente constante (25°C ± 1°C)

### 2. Evolución de pH

![Evolución temporal](../resultados/01_evolucion_temporal.png)

**Características del descenso:**
- **Inicio lento** (días 0-3): pH 4.5 → 4.0
- **Descenso rápido** (días 4-7): pH 4.0 → 3.0 
- **Estabilización** (días 8-14): pH 3.0 → 2.8

**Patrón sigmoidal característico** de procesos de fermentación controlados por microorganismos.

### 3. Distribución por Fase

![Distribución de pH](../resultados/02_distribucion_pH.png)

**Análisis violin + boxplot:**
- Fase Lag: Distribución **estrecha** (poco dispersa)
- Fase Exponencial: Distribución **ancha** (transición activa)
- Fase Estacionaria: Distribución **bimodal** (subprocesos simultáneos)
- Fase Declive: Distribución **muy estrecha** (equilibrio alcanzado)

### 4. Patrón Circadiano

![Heatmap temporal](../resultados/03_heatmap_temporal.png)

**No se observa patrón circadiano significativo** en pH, indicando que:
- Proceso es **robusto** a fluctuaciones diarias de temperatura
- Cinética de fermentación dominada por **tiempo acumulado**, no por ciclos día/noche

### 5. Modelo Predictivo

![Modelo predictivo](../resultados/04_modelo_predictivo.png)

**Ecuación del modelo:**
```
pH = 3.65 - 8.23*día + 1.23*día² - 0.46*día³ - 0.003*temp
```

**Métricas de calidad:**
```
R² = 0.9765        (97.65% de variación explicada)
Adj R² = 0.9762    (ajustado por complejidad)
RSE = 0.0823       (error estándar residual)
F-statistic: 3445  (p < 2.2e-16)
```

**Significancia de predictores:**

| Predictor | Coeficiente | t value | p-valor | Significancia |
|-----------|-------------|---------|---------|---------------|
| día (polinomio) | -8.23 | -667.12 | < 2e-16 | *** |
| temperatura | -0.003 | -1.00 | 0.318 | - |

**Conclusión:** El **tiempo es el único predictor significativo**. Temperatura no afecta pH (p = 0.318).

### 6. Análisis de Residuos

![Análisis de residuos](../resultados/05_residuos.png)

**Validación del modelo:**
- Residuos distribuidos aleatoriamente ✅
- Sin patrón sistemático ✅
- Homocedasticidad confirmada ✅
- Supuestos de regresión lineal cumplidos ✅

**Distribución de residuos:**
```
Min: -0.26
Q1:  -0.05
Med:  0.00  ← Centrado en cero
Q3:  +0.06
Max: +0.22
```

### 7. Correlación pH - Temperatura
```
Coeficiente de Pearson: r = -0.045
p-valor: > 0.05 (no significativo)
```

**Interpretación:** No existe correlación lineal significativa entre pH y temperatura ambiente en rango 22-28°C.

---

##  Discusión

### Hallazgos Principales

**1. Cinética de Fermentación**

El descenso de pH sigue un **modelo logístico clásico**, consistente con:
- Crecimiento microbiano en fase exponencial
- Producción de ácido acético por bacterias
- Limitación de nutrientes en fase estacionaria

**2. Independencia de Temperatura**

La falta de efecto significativo de temperatura (22-28°C) sugiere:
- Proceso ocurre dentro de **rango óptimo** para microorganismos
- Tasa de fermentación controlada por **disponibilidad de sustrato**, no por temperatura
- Robustez del proceso frente a fluctuaciones ambientales

**3. Fases de Fermentación**

Las 4 fases identificadas corresponden a:
- **Lag:** Adaptación de microorganismos
- **Exponencial:** Máxima actividad metabólica
- **Estacionaria:** Equilibrio producción/consumo
- **Declive:** Depleción de nutrientes

### Limitaciones

1. **Datos simulados:** Validación con experimentos reales necesaria
2. **Variables no medidas:** CO₂, etanol, ácido acético
3. **Rango de temperatura:** Limitado a 22-28°C
4. **Cepa microbiana:** Asume SCOBY estándar

### Aplicaciones Prácticas

**1. Control de Calidad**
- Monitoreo en tiempo real de pH
- Detección de desviaciones del patrón esperado
- Predicción de tiempo óptimo de cosecha

**2. Optimización de Proceso**
- Identificación de ventana óptima (pH 2.5-3.5)
- Reducción de tiempo de fermentación
- Estandarización de producto final

**3. Escalamiento Industrial**
- Modelo aplicable a diferentes volúmenes
- Base para sistema de control automatizado
- Integración con IoT/sensores

---


##  Conclusiones

### Logros del Proyecto

Este estudio demuestra la viabilidad de aplicar técnicas de ciencia de datos a procesos biotecnológicos. Los principales logros incluyen:

**1. Modelado Predictivo Exitoso**
- Modelo de regresión polinomial con R² = 0.9765
- Error de predicción promedio: ±0.08 unidades de pH
- Validación estadística completa de supuestos

**2. Caracterización de Fases**
- Identificación clara de 4 etapas de fermentación
- Cuantificación de variabilidad en cada fase
- Correlación con literatura científica existente

**3. Análisis de Factores**
- Tiempo confirmado como predictor dominante
- Temperatura sin efecto significativo en rango estudiado
- Base científica para optimización de proceso

### Aplicabilidad

Los métodos desarrollados son aplicables a:
- **Control de calidad:** Detección de desviaciones en procesos reales
- **Optimización:** Identificación de ventanas operativas óptimas
- **Investigación:** Framework para análisis de otros procesos de fermentación
- **Educación:** Caso de estudio para enseñanza de bioestadística

### Limitaciones y Consideraciones

**1. Datos Sintéticos**
- Dataset generado mediante modelos teóricos
- Basado en literatura científica publicada
- Útil para demostración metodológica
- Validación experimental recomendada para aplicaciones reales

**2. Alcance del Análisis**
- Enfocado en pH y temperatura únicamente
- No incluye variables microbiológicas o químicas
- Rango de temperatura limitado (22-28°C)

**3. Generalización**
- Modelo específico para kombucha tipo SCOBY estándar
- Variaciones por cepa microbiana no consideradas
- Condiciones ambientales idealizadas

### Valor del Proyecto

Este trabajo constituye una **demostración completa** de:
- Competencias en análisis de datos con R
- Comprensión de procesos biotecnológicos
- Capacidad de modelado estadístico avanzado
- Habilidades de comunicación científica

**El proyecto cumple su objetivo** de mostrar la aplicación práctica de ciencia de datos en el contexto de la bioingeniería.

---

##  Referencias

### Literatura Científica

      1. Jayabalan, R., et al. (2014). "A Review on Kombucha Tea—Microbiology, Composition, Fermentation, Beneficial Effects, Toxicity, and Tea Fungus." *Comprehensive Reviews in Food Science and Food Safety*, 13(4), 538-550.

      2. Marsh, A. J., et al. (2014). "Sequence-based analysis of the bacterial and fungal compositions of multiple kombucha (tea fungus) samples." *Food Microbiology*, 38, 171-178.

      3. Chakravorty, S., et al. (2016). "Kombucha tea fermentation: Microbial and biochemical dynamics." *International Journal of Food Microbiology*, 220, 63-72.

### Métodos Estadísticos

      4. James, G., et al. (2013). "An Introduction to Statistical Learning." Springer.

      5. Wickham, H., & Grolemund, G. (2017). "R for Data Science." O'Reilly Media.

      ---

## Anexos

### A. Código Fuente

Todo el código está disponible en:
- `scripts/01_generar_datos.R`
- `scripts/02_analisis_exploratorio.R`
- `scripts/03_analisis_estadistico.R`

### B. Datos

Dataset generado: `datos/fermentacion_kombucha_simulada.csv`

**Estructura:**
      ```
timestamp, dia, hora, pH, temperatura_C, fase, acidez_relativa, temp_optima, pH_optimo
      ```

### C. Visualizaciones

Todos los gráficos en alta resolución (300 DPI):
- `resultados/01_evolucion_temporal.png`
- `resultados/02_distribucion_pH.png`
- `resultados/03_heatmap_temporal.png`
- `resultados/04_modelo_predictivo.png`
- `resultados/05_residuos.png`

      ---

##  Contacto

**[Nahir Iñiguez]**  

Ingeniero Mecatrónico | Análisis de Datos  

- `email`	[nahir.iniguez@gmail.com]  
- `LinkedIn`	[Nahir Iñiguez]  
- `GitHub`	[nahiriniguez] 

      ---

	*Proyecto desarrollado como demostración de competencias en análisis de datos aplicado a biotecnología (Noviembre 2025)*
      
