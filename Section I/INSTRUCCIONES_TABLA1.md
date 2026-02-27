# Cómo replicar la Tabla 1 (Sección I)

Resumen basado en **Readme.txt** y en los archivos `.do` de la carpeta `Do files`.

---

## 1. Fuentes de datos

### 1.1 Dealscan (WRDS) — suscripción requerida

- **Qué es:** base de datos de préstamos sindicados (Thomson Reuters), accesible vía [WRDS](https://wrds-www.wharton.upenn.edu/).
- **Tablas que necesitas** (nombres como en WRDS/Dealscan):
  - **FINANCIALCOVENANT** — covenants financieros
  - **NETWORTHCOVENANT** — covenants de net worth
  - **PACKAGE** — información de cada “package” (préstamo)
  - **COMPANY** — información de empresas (prestatarias y acreedoras)
- **Formato:** los `.do` esperan archivos en Stata (`.dta`). Si WRDS te da SAS, hay que exportar/convertir a `.dta` (p. ej. desde SAS o con un paso intermedio a CSV y luego Stata).
- **Nota del Readme:** los nombres de tablas y variables en los `.do` coinciden con los de Dealscan.

### 1.2 Deflactor del PIB (FRED) — público

- **Uso:** deflactar montos nominales (Readme: “Section I for deflating”).
- **Código FRED:** **A191RD3A086NBEA** (GDP deflator).
- **Referencia:** los códigos FRED exactos también están en la Tabla A.7 del Online Appendix; en la Sección III hay más detalle en `Section III/SVAR/Data/Data_Construction_Details.xlsx`.

Hay que construir un archivo **gdpdeflator.dta** con (al menos) una variable de año y el deflactor (p. ej. en 2012=100). Los años deben cubrir el periodo de Dealscan que uses (en el código: 1994–2017).

---

## 2. Estructura de carpetas que asumen los .do

Los scripts están pensados para una carpeta base (en el ejemplo del autor: `D:\Documents\DATA folder\Dealscan\`). Dentro de ella:

- **Dealscan 2020 WRDS SAS\**  
  Aquí van los `.dta` descargados de WRDS:
  - `FINANCIALCOVENANT.dta`
  - `NETWORTHCOVENANT.dta`
  - `PACKAGE.dta`
  - `COMPANY.dta`

- **Extra Tables 2020\**  
  Aquí se guardan/leen:
  - `AllCovenant.dta` — lo crea el **step 1** a partir de FINANCIALCOVENANT y NETWORTHCOVENANT.
  - `gdpdeflator.dta` — lo tienes que crear tú desde FRED (véase más abajo).

Puedes usar otra ruta; en ese caso hay que **ajustar la línea `cd "..."`** al inicio de ambos `.do` (Readme: “local directories need to be adjusted”).

---

## 3. Orden de ejecución (Readme)

1. **Primero:** `step1_covenants_append.do`  
   - Lee FINANCIALCOVENANT y NETWORTHCOVENANT.  
   - Genera `Extra Tables 2020\AllCovenant.dta`.

2. **Después:** `step2_covenants_analyze.do`  
   - Lee PACKAGE, COMPANY, AllCovenant.dta y gdpdeflator.dta.  
   - Construye la muestra (corporaciones USA, 1994–2017, dólares, etc.) y **produce la Tabla 1** (y la base para la Figura 1).

Los `.do` contienen comentarios adicionales; conviene leerlos al ajustar rutas.

---

## 4. Crear gdpdeflator.dta desde FRED

1. Descargar la serie **A191RD3A086NBEA** desde [FRED](https://fred.stlouisfed.org/) (anual o trimestral; el merge en el .do es por `year`, así que necesitas año).
2. En Stata (o en otro programa y luego importar a Stata):
   - Crear variable `year`.
   - Crear variable de deflactor (p. ej. `gdpdef2012`, con 2012 = 100 si es lo que usa el paper).
   - Guardar como **gdpdeflator.dta** en la carpeta **Extra Tables 2020**.

El `step2` hace:
```stata
merge m:1 year using "Extra Tables 2020\gdpdeflator.dta"
...
gen dealamount_real = DealAmount / (gdpdef2012/100)
```
Así que el `.dta` debe tener al menos: `year`, `gdpdef2012`.

---

## 5. Resumen de pasos prácticos

| Paso | Acción |
|------|--------|
| 1 | Tener acceso WRDS y descargar las 4 tablas Dealscan en formato Stata (o convertirlas a `.dta`). |
| 2 | Descargar A191RD3A086NBEA de FRED y crear `gdpdeflator.dta` con `year` y `gdpdef2012` en `Extra Tables 2020\`. |
| 3 | Crear la estructura de carpetas (o elegir una base) y colocar los `.dta` de Dealscan en `Dealscan 2020 WRDS SAS\`. |
| 4 | En ambos `.do`, cambiar la línea `cd "..."` para que apunte a tu carpeta base. |
| 5 | En Stata: ejecutar `step1_covenants_append.do` (desde la carpeta base). |
| 6 | En Stata: ejecutar `step2_covenants_analyze.do`. La Tabla 1 se genera en los resultados (y en los `collapse` del script); si quieres, se puede añadir al final un `export` o `putexcel` para guardarla en Excel. |

---

## 6. Sobre “Data underlying Table 1 and Figure 1, provided in two Excel tables”

El Readme indica que en la Sección I se proporcionan “dos tablas Excel” con los datos subyacentes a la Tabla 1 y la Figura 1. En la copia actual del paquete de replicación **no aparecen** esos Excel en la carpeta Section I; solo están los `.do` y la carpeta Plotting (Figura 1). Por tanto, para replicar desde cero hay que seguir el flujo anterior: Dealscan + deflactor FRED y ejecutar los dos `.do` en orden.

---

## Referencias rápidas

- **Readme.txt** (raíz del replication package): requisitos de software, fuentes de datos, instrucciones por sección.
- **Tabla A.7, Online Appendix:** códigos FRED usados en el paper.
- **Section III/SVAR/Data/Data_Construction_Details.xlsx:** construcción paso a paso de datos (incl. FRED y Flow of Funds), útil para el deflactor y criterios homogéneos con el resto del paper.
