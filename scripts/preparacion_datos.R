# ==========================================================
# LRPD 3 - S10 ASMA
# Preparación, limpieza y análisis estadístico
# ==========================================================

dir.create("datos", showWarnings = FALSE)
dir.create("resultados", showWarnings = FALSE)
dir.create("graficos", showWarnings = FALSE)

datos <- read.csv("datos/s10_asma_original.csv", stringsAsFactors = FALSE, check.names = FALSE)

names(datos) <- tolower(names(datos))
names(datos) <- gsub("[ .-]", "_", names(datos))

variables_requeridas <- c("sexo", "infec_resp_recur", "ghq12", "episod_asma")
if (!all(variables_requeridas %in% names(datos))) {
  stop("Revisa los nombres de las columnas de tu archivo CSV.")
}

datos_limpios <- datos[, variables_requeridas]
datos_limpios$sexo <- tolower(trimws(as.character(datos_limpios$sexo)))
datos_limpios$infec_resp_recur <- tolower(trimws(as.character(datos_limpios$infec_resp_recur)))
datos_limpios$ghq12 <- as.numeric(as.character(datos_limpios$ghq12))
datos_limpios$episod_asma <- as.numeric(as.character(datos_limpios$episod_asma))

datos_limpios <- na.omit(datos_limpios)
datos_limpios <- datos_limpios[!duplicated(datos_limpios), ]

datos_limpios$sexo <- as.factor(datos_limpios$sexo)
datos_limpios$infec_resp_recur <- as.factor(datos_limpios$infec_resp_recur)

write.csv(datos_limpios, "datos/s10_asma_limpio.csv", row.names = FALSE)

frecuencia_sexo <- as.data.frame(table(datos_limpios$sexo))
names(frecuencia_sexo) <- c("sexo", "frecuencia")
frecuencia_sexo$porcentaje <- round(100 * frecuencia_sexo$frecuencia / sum(frecuencia_sexo$frecuencia), 2)
write.csv(frecuencia_sexo, "resultados/frecuencia_sexo.csv", row.names = FALSE)

frecuencia_infecciones <- as.data.frame(table(datos_limpios$infec_resp_recur))
names(frecuencia_infecciones) <- c("infec_resp_recur", "frecuencia")
frecuencia_infecciones$porcentaje <- round(100 * frecuencia_infecciones$frecuencia / sum(frecuencia_infecciones$frecuencia), 2)
write.csv(frecuencia_infecciones, "resultados/frecuencia_infecciones.csv", row.names = FALSE)

variables_numericas <- datos_limpios[c("ghq12", "episod_asma")]
resumen_numerico <- data.frame(
  variable = names(variables_numericas),
  media = sapply(variables_numericas, mean),
  mediana = sapply(variables_numericas, median),
  desviacion_estandar = sapply(variables_numericas, sd),
  minimo = sapply(variables_numericas, min),
  maximo = sapply(variables_numericas, max),
  Q1 = sapply(variables_numericas, quantile, probs = 0.25),
  Q3 = sapply(variables_numericas, quantile, probs = 0.75)
)
write.csv(resumen_numerico, "resultados/resumen_variables_numericas.csv", row.names = FALSE)

png("graficos/frecuencia_sexo.png")
barplot(table(datos_limpios$sexo), main = "Distribución por sexo", xlab = "Sexo", ylab = "Frecuencia", col = "#4A90E2")
dev.off()

png("graficos/frecuencia_infecciones.png")
barplot(table(datos_limpios$infec_resp_recur), main = "Infecciones respiratorias recurrentes", xlab = "Presencia de infecciones", ylab = "Frecuencia", col = "#50E3C2")
dev.off()

png("graficos/episodios_asma.png")
hist(datos_limpios$episod_asma, main = "Distribución de episodios de asma", xlab = "Número de episodios", ylab = "Frecuencia", col = "#F5A623")
dev.off()

png("graficos/ghq12.png")
hist(datos_limpios$ghq12, main = "Distribución del puntaje GHQ-12", xlab = "Puntaje GHQ-12", ylab = "Frecuencia", col = "#9013FE")
dev.off()

png("graficos/asma_por_sexo.png")
boxplot(episod_asma ~ sexo, data = datos_limpios, main = "Episodios de asma según sexo", xlab = "Sexo", ylab = "Episodios de asma", col = c("#F8BBD0", "#BBDEFB"))
dev.off()

png("graficos/asma_por_infecciones.png")
boxplot(episod_asma ~ infec_resp_recur, data = datos_limpios, main = "Episodios de asma según infecciones recurrentes", xlab = "Infecciones respiratorias recurrentes", ylab = "Episodios de asma", col = c("#C8E6C9", "#FFCDD2"))
dev.off()

png("graficos/ghq12_vs_asma.png")
plot(datos_limpios$ghq12, datos_limpios$episod_asma, main = "GHQ-12 y episodios de asma", xlab = "Puntaje GHQ-12", ylab = "Episodios de asma", pch = 19, col = "#2C3E50")
dev.off()

correlacion_spearman <- cor.test(datos_limpios$ghq12, datos_limpios$episod_asma, method = "spearman", exact = FALSE)
capture.output(correlacion_spearman, file = "resultados/correlacion_spearman.txt")

media_asma <- mean(datos_limpios$episod_asma)
varianza_asma <- var(datos_limpios$episod_asma)
sobredispersion <- data.frame(
  media = media_asma,
  varianza = varianza_asma,
  razon_varianza_media = varianza_asma / media_asma
)
write.csv(sobredispersion, "resultados/evaluacion_sobredispersion.csv", row.names = FALSE)

modelo_poisson <- glm(episod_asma ~ sexo + infec_resp_recur + ghq12, family = poisson(link = "log"), data = datos_limpios)
capture.output(summary(modelo_poisson), file = "resultados/modelo_poisson.txt")

if (!requireNamespace("MASS", quietly = TRUE)) install.packages("MASS")
modelo_binomial <- MASS::glm.nb(episod_asma ~ sexo + infec_resp_recur + ghq12, data = datos_limpios)
capture.output(summary(modelo_binomial), file = "resultados/modelo_binomial_negativa.txt")

comparacion_modelos <- data.frame(
  modelo = c("Poisson", "Binomial negativa"),
  AIC = c(AIC(modelo_poisson), AIC(modelo_binomial))
)
write.csv(comparacion_modelos, "resultados/comparacion_modelos_AIC.csv", row.names = FALSE)

capture.output(sessionInfo(), file = "resultados/sessionInfo.txt")
cat("\nANÁLISIS FINALIZADO CORRECTAMENTE.\n")
