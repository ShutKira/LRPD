# LRPD 3

# 1. Descripción del proyecto

Este proyecto consiste en organizar, preparar y analizar estadísticamente una base de datos relacionada con el asma, haciendo uso del programa RStudio y del lenguaje de programación R.

De igual manera, se utilizan herramientas como Git y GitHub, que permiten almacenar los archivos del proyecto, controlar las modificaciones realizadas y mantener una estructura ordenada que facilite su desarrollo y colaboración.

# 2. Objetivo general

Realizar el procesamiento y análisis estadístico de la base de datos S10 Asma mediante métodos descriptivos e inferenciales, con el propósito de identificar características importantes de la información y presentar los resultados mediante tablas y representaciones gráficas.

# 3. Base de datos

Para desarrollar el trabajo se emplea la base de datos S10 Asma, conformada por 120 observaciones y cuatro variables principales:

- *Sexo:* identifica el sexo de cada participante.
- *Infec_resp_recur:* indica si la persona presenta infecciones respiratorias recurrentes.
- *GHQ-12:* registra el puntaje obtenido en el cuestionario de salud general.
- *Episod_asma:* representa la cantidad de episodios de asma registrados.

# 4. Preparación y depuración de los datos

En esta etapa se importa la base de datos original a RStudio para examinar su contenido y verificar que la información esté correctamente registrada. También se identifican datos faltantes, posibles inconsistencias y valores duplicados.

Posteriormente, se organizan las variables y se realizan los ajustes necesarios para generar una base de datos depurada, adecuada para los análisis estadísticos posteriores.

# 5. Análisis estadístico

Para estudiar la información recopilada se consideran diferentes procedimientos estadísticos, divididos en dos categorías:
    
5.1. Estadística descriptiva

Se utilizan técnicas que permiten resumir y comprender las características principales de los datos, entre ellas:

- Elaboración de tablas de distribución de frecuencias.
- Cálculo de frecuencias absolutas y porcentajes.
- Obtención de medidas estadísticas como la media, mediana y desviación estándar.
- Resumen de los valores correspondientes a las variables cuantitativas.

5.2. Estadística inferencial

Se aplican métodos estadísticos para examinar posibles relaciones y diferencias entre las variables estudiadas. Entre los procedimientos considerados se encuentran:

- Análisis de correlación de Pearson.
- Aplicación de modelos de regresión lineal.
- Prueba t de Welch para comparar medias.
- Comprobación de los supuestos necesarios para los análisis.
- Interpretación de los valores obtenidos y sus respectivos intervalos de confianza.

# 6. Representación y visualización de los datos

Para facilitar la comprensión de los resultados se elaboran diferentes gráficos estadísticos, seleccionados de acuerdo con el tipo de variable y el análisis realizado:

- *Gráficos de barras:* permiten mostrar las frecuencias de las variables cualitativas.
- *Histogramas:* ayudan a visualizar cómo se distribuyen las variables numéricas.
- *Diagramas de caja (boxplots):* permiten observar la dispersión, los valores centrales y posibles datos atípicos.
- *Gráficos de dispersión:* muestran el comportamiento y la posible asociación entre dos variables cuantitativas.
- *Gráficos de regresión:* representan las tendencias y relaciones identificadas mediante los modelos estadísticos.

# 7. Organización del proyecto

Los archivos se distribuyen en diferentes carpetas para mantener un orden adecuado y facilitar el acceso a la información:

```text
LRPD/
├── datos/
│   ├── s10_asma_original.csv
│   └── s10_asma_limpio.csv
├── scripts/
│   └── preparacion_datos.R
├── resultados/
│   ├── frecuencia_sexo.csv
│   ├── frecuencia_infecciones.csv
│   ├── resumen_variables_numericas.csv
│   ├── evaluacion_sobredispersion.csv
│   └── comparacion_modelos_AIC.csv
├── graficos/
│   ├── frecuencia_sexo.png
│   ├── frecuencia_infecciones.png
│   ├── episodios_asma.png
│   ├── ghq12.png
│   ├── asma_por_sexo.png
│   ├── asma_por_infecciones.png
│   └── ghq12_vs_asma.png
├── redaccion/
│   └── informe_asma.html
└── README.md
```

# 8. Recursos y herramientas empleadas

Para la ejecución del proyecto se utilizan los siguientes recursos tecnológicos:

- R como lenguaje de programación estadística.
- RStudio como entorno de trabajo.
- Git para el seguimiento de los cambios realizados.
- GitHub para almacenar y compartir el proyecto.
- Archivos CSV para importar y guardar los datos.
- Paquetes de R destinados al análisis estadístico y la elaboración de gráficos.

# 9. Resultados que se esperan obtener

Al finalizar el proyecto se espera conseguir los siguientes resultados:

- Disponer de una base de datos revisada, depurada y correctamente estructurada.
- Reconocer las principales características de las variables incluidas en el estudio.
- Examinar la existencia de asociaciones o diferencias entre las variables.
- Elaborar tablas y gráficos que faciliten la presentación de los resultados.
- Explicar los resultados obtenidos mediante los procedimientos estadísticos aplicados.
- Conservar un proyecto organizado que permita repetir los análisis y consultar las modificaciones realizadas.

# 10. Conclusión

El desarrollo de este proyecto brinda la oportunidad de poner en práctica los conocimientos de estadística y programación mediante el análisis de información relacionada con el asma. A través de RStudio se pueden realizar tareas de limpieza, organización y procesamiento de datos, así como aplicar diferentes métodos estadísticos y generar gráficos para interpretar los resultados.

Por otro lado, el uso de Git y GitHub contribuye a una mejor administración de los archivos y permite llevar un seguimiento de los cambios efectuados durante el trabajo. De esta manera, se obtiene un proyecto estructurado y reproducible que facilita el análisis y la presentación de la información.
