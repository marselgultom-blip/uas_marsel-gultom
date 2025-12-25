# --- 03_uji_asumsi.R ---

# 1. Tentukan Kolom Analisis
kolom_x <- "Biaya_Akuisisi_Pelanggan_Juta_IDR"
kolom_y <- "Pendapatan_Tahunan_Miliar_IDR"

# 2. Membuat Model Regresi untuk mengambil Residual
model_asumsi <- lm(get(kolom_y) ~ get(kolom_x), data = data_bersih)
residu <- residuals(model_asumsi)

# 3. Uji Normalitas Shapiro-Wilk (Statistik)
uji_shapiro <- shapiro.test(residu)
print("--- HASIL UJI NORMALITAS SHAPIRO-WILK ---")
print(uji_shapiro)

# 4. Visualisasi Q-Q Plot (Sesuai Permintaan)
qqnorm(residu, main = "Normal Q-Q Plot", col = "steelblue", pch = 16)
qqline(residu, col = "red", lwd = 2)