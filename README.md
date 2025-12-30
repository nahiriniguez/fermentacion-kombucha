# Análisis Predictivo de Fermentación de Kombucha

[![R](https://img.shields.io/badge/R-4.2.2-blue.svg)](https://www.r-project.org/)
[![License](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

Estudio de análisis de datos y modelado estadístico aplicado a procesos de fermentación biotecnológica. Desarrollo de modelo predictivo de pH con R² = 0.9765 basado en 336 mediciones simuladas.

![Banner](resultados/01_evolucion_temporal.png)

---

##  Descripción

Proyecto de ciencia de datos aplicada a biotecnología que demuestra:
-  **Análisis exploratorio** de datos de fermentación
-  **Modelado estadístico** avanzado (regresión polinomial)
-  **Visualizaciones profesionales** con ggplot2
-  **Aplicación de fundamentos** de biotecnología

### Resultados Principales
- ✅ Modelo predictivo con **97.65% de precisión**
- ✅ Identificación de **4 fases** de fermentación
- ✅ Análisis de **336 mediciones** horarias
- ✅ **5 visualizaciones** de calidad publicable

**Alcance:** Análisis de datos y modelado estadístico (no incluye implementación experimental)

---

##  Estructura del Proyecto
```
01-monitor-ph-kombucha/
├── README.md                          # Descripción del proyecto
├── scripts/                           # Scripts de análisis en R
│   ├── 01_generar_datos.R            # Generación de datos sintéticos
│   ├── 02_analisis_exploratorio.R    # EDA y visualizaciones
│   └── 03_analisis_estadistico.R     # Modelado estadístico
├── datos/                             # Dataset generado
│   └── fermentacion_kombucha_simulada.csv
├── resultados/                        # Visualizaciones (300 DPI)
│   ├── 01_evolucion_temporal.png
│   ├── 02_distribucion_pH.png
│   ├── 03_heatmap_temporal.png
│   ├── 04_modelo_predictivo.png
│   └── 05_residuos.png
└── documentacion/                     # Reporte técnico
    └── REPORTE.md
    ```

    ---

##  Cómo Reproducir

### Requisitos
```r
# R 4.2.2 o superior
install.packages(c("ggplot2", "dplyr", "tidyr"))
```

### Ejecución
```bash
# Clonar repositorio
git clone https://github.com/tu-usuario/monitor-ph-kombucha.git
cd monitor-ph-kombucha

# Ejecutar scripts en orden
Rscript scripts/01_generar_datos.R
Rscript scripts/02_analisis_exploratorio.R
Rscript scripts/03_analisis_estadistico.R

# Ver resultados en resultados/
```

---

##  Resultados

### Modelo Predictivo
```
pH = 3.65 - 8.23*día + 1.23*día² - 0.46*día³ - 0.003*temp

Métricas:
- R² = 0.9765 (97.65%)
- RSE = 0.0823
- F-statistic: 3445 (p < 2e-16)
```

### Hallazgos Clave

1. **El tiempo es el único predictor significativo** del pH (p < 2e-16)
2. **Temperatura no afecta pH** en rango 22-28°C (p = 0.318)
3. **Patrón sigmoidal** característico de fermentación microbiana
4. **4 fases identificadas:** Lag, Exponencial, Estacionaria, Declive

---

##  Tecnologías

- **R 4.2.2:** Análisis estadístico
- **ggplot2:** Visualización de datos
- **dplyr:** Manipulación de datos
- **Git:** Control de versiones

---

##  Documentación

**[Reporte Técnico Completo](documentacion/REPORTE.md)**
- Metodología detallada
- Análisis estadístico completo
- Interpretación de resultados
- Referencias bibliográficas

---

##  Propósito del Proyecto

Este proyecto fue desarrollado como demostración de:
- Competencias en análisis de datos con R
- Conocimiento de procesos biotecnológicos
- Capacidad de modelado estadístico
- Comunicación científica mediante visualizaciones

---

##  Licencia

MIT License

---

##  Autor

**[Nahir Iñiguez]**

Ingeniero Mecatrónico | Análisis de Datos

Experiencia en:
- Análisis estadístico (R)
- Ciencia de datos aplicada
- Procesos industriales
- Visualización de información

- `email` 	[nahir.iniguez@gmail.com]
- `LinkedIn`	[Nahir Iniguez]
- `GitHub`	[nahiriniguez]

---

##  Visualizaciones

### Evolución Temporal
![Evolución](resultados/01_evolucion_temporal.png)

### Distribución por Fase
![Distribución](resultados/02_distribucion_pH.png)

### Modelo Predictivo
![Modelo](resultados/04_modelo_predictivo.png)

---

*Proyecto académico de análisis de datos aplicado a biotecnología*
