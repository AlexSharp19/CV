# 📄 CV | Backend Developer .NET
> Currículum como código: generado desde YAML con [RenderCV](https://github.com/rendercv/rendercv) y publicado con GitHub Actions en GitHub Pages.

![Deploy](https://img.shields.io/github/actions/workflow/status/AlexSharp19/CV/static.yml?branch=main&label=Deploy&style=flat-square)
![Stack](https://img.shields.io/badge/Stack-.NET-512BD4?style=flat-square&logo=dotnet)

## 🚀 Versiones
👉 **[Ver CV online](https://alexsharp19.github.io/CV/)** (Español / English, con descarga en PDF)

## 🛠️ Cómo funciona
1. **Datos en YAML**: `Alex_CV_spa.yaml` y `Alex_CV_eng.yaml` contienen toda la información, versionada en Git.
2. **Generación**: `generate.ps1` usa `rendercv` para crear PDF, Markdown y HTML por idioma, más un `index.html`.
3. **CI/CD**: cada `push` a `main` ejecuta el workflow, genera todo y lo despliega en GitHub Pages.

## 💻 Generar en local
```powershell
pip install "rendercv[full]==2.8"
./generate.ps1
```

## 📂 Estructura
* `/*_CV_<idioma>.yaml`: datos por idioma.
* `/generate.ps1`: generación de PDF/MD/HTML e `index.html`.
* `/.github/workflows/static.yml`: build y despliegue a GitHub Pages.
