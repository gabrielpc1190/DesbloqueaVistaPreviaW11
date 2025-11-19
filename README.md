# Windows File Preview Fixer (Mark of the Web Remediation)

**Herramienta automatizada y segura para restaurar la vista previa de archivos en Windows.**

Este proyecto soluciona el problema común donde archivos descargados (PDF, Excel, Word, Imágenes) no muestran su vista previa en el Explorador de Windows debido al bloqueo de seguridad "Mark of the Web" (*Zone.Identifier*).

> **Enfoque de Seguridad:** A diferencia de otros scripts que desbloquean todo indiscriminadamente, esta herramienta utiliza una **Lista Blanca (Whitelist)** estricta. Solo desbloquea documentos y archivos multimedia seguros, ignorando ejecutables (`.exe`, `.bat`, `.ps1`) para mantener la integridad del sistema.

---

## 🚀 Características

* **🛡️ Desbloqueo Selectivo (Whitelist):** Solo afecta a extensiones seguras (`.pdf`, `.docx`, `.xlsx`, `.jpg`, etc.).
* **🔄 Recursividad Profunda:** Escanea subcarpetas automáticamente.
* **☁️ Soporte OneDrive:** Detecta y procesa automáticamente la carpeta de OneDrive si está configurada.
* **🔇 Ejecución Silenciosa y Limpia:** Maneja errores de permisos sin interrumpir el flujo y cierra la ventana automáticamente al finalizar.
* **⚡ Lanzador Directo:** Incluye un archivo `.bat` para ejecutar con doble clic sin restricciones de políticas de PowerShell.

## 📂 Estructura del Proyecto

El funcionamiento requiere que ambos archivos estén en la misma carpeta:

1.  **`DesbloquearSeguros.ps1`**: El script lógico (Core). Contiene la matriz de extensiones seguras y la lógica de escaneo.
2.  **`EjecutarDesbloqueo.bat`**: El lanzador (Wrapper). Ejecuta el script de PowerShell en modo *Bypass* para evitar restricciones de ejecución locales.

## 🛠️ Instalación y Uso

### Opción A: Uso Directo
1.  Descarga los archivos `DesbloquearSeguros.ps1` y `EjecutarDesbloqueo.bat`.
2.  Colócalos juntos en una carpeta de tu preferencia (ej. `C:\Utilidades`).
3.  Haz doble clic en **`EjecutarDesbloqueo.bat`**.

### Opción B: Crear Acceso Directo (Recomendado para usuarios finales)
1.  Haz clic derecho sobre `EjecutarDesbloqueo.bat`.
2.  Selecciona **Enviar a > Escritorio (crear acceso directo)**.
3.  (Opcional) Cambia el icono del acceso directo por un candado o escudo y renómbralo a "Reparar Vista Previa".

## ⚙️ Configuración (Personalización)

Si deseas agregar más extensiones de archivo a la lista segura, edita el archivo `DesbloquearSeguros.ps1` con el Bloc de notas:

```powershell
# 2. DEFINICIÓN DE LA LISTA BLANCA (WHITELIST)
$extensionesSeguras = @(
    ".pdf",           # Documentos portables
    ".docx", ".doc",  # Word
    ".xlsx", ".xls",  # Excel
    ".pptx", ".ppt",  # PowerPoint
    ".jpg", ".jpeg",  # Imágenes
    # Agrega tu extensión aquí, ej: ".dwg"
)