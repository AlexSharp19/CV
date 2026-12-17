# 📄 Alexis Saleme | Backend Developer .NET
> Currículum como código: generado desde YAML con [RenderCV](https://github.com/rendercv/rendercv) y publicado con GitHub Actions en GitHub Pages.

![Deploy](https://img.shields.io/github/actions/workflow/status/AlexSharp19/CV/static.yml?branch=main&label=Deploy&style=flat-square)
![Stack](https://img.shields.io/badge/Stack-.NET-512BD4?style=flat-square&logo=dotnet)

## 🚀 Versiones
👉 **[Ver CV online](https://alexsharp19.github.io/CV/)**

👉 **[Descargar PDF](https://alexsharp19.github.io/CV/Alexis_Saleme_CV.pdf)**

## 🛠️ Cómo funciona
1. **Datos en YAML**: `Alexis_Saleme_CV_spa.yaml` contiene toda la información, versionada en Git. La versión en inglés está en `borradores/` para activarla más adelante.
2. **Generación**: `generate.ps1` usa `rendercv` para crear el PDF, una imagen por página, versiones HTML/Markdown y el `index.html` con botón de descarga.
3. **CI/CD**: cada `push` a `main` ejecuta el workflow, genera todo y lo despliega en GitHub Pages.

## 💻 Generar en local
```powershell
pip install "rendercv[full]==2.8"
./generate.ps1
```

## 📂 Estructura
* `/Alexis_Saleme_CV_spa.yaml`: datos del CV.
* `/borradores/`: versión en inglés (no se publica).
* `/generate.ps1`: generación del PDF, imágenes y sitio.
* `/.github/workflows/static.yml`: build y despliegue a GitHub Pages.

## 👨‍💻 Perfil
Backend Developer con +5 años en **.NET**: APIs REST, microservicios y Worker Services sobre **Azure Service Bus**,
arquitecturas orientadas a eventos, **SQL Server** y modernización de sistemas legacy, con desarrollo asistido por IA.

[LinkedIn](https://www.linkedin.com/in/alexsharp19) · [GitHub](https://github.com/AlexSharp19)
