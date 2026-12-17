# Genera el CV (PDF, imágenes PNG, HTML y Markdown) y el sitio estático en .static/
# Uso: pip install "rendercv[full]==2.8"; ./generate.ps1
$ErrorActionPreference = "Stop"

$yaml    = "Alexis_Saleme_CV_spa.yaml"
$pdfName = "Alexis_Saleme_CV.pdf"

# Limpiar y crear carpetas de salida
if (Test-Path ".static") { Remove-Item ".static" -Recurse -Force }
New-Item -ItemType Directory -Path ".static", "spa" -Force | Out-Null

Write-Host "Generando CV desde $yaml..." -ForegroundColor Cyan
rendercv render $yaml `
    -pdf "./.static/$pdfName" `
    -png "./.static/cv.png" `
    -html "./.static/cv-texto.html" `
    -md "./spa/cv.md"
if ($LASTEXITCODE -ne 0) { throw "RenderCV falló" }

# Copia local del PDF para quien genere en su PC
Copy-Item "./.static/$pdfName" "./spa/cv.pdf" -Force

# Una imagen por página del PDF (cv_1.png, cv_2.png, ...)
$paginas = Get-ChildItem ".static" -Filter "cv_*.png" | Sort-Object { [int]($_.BaseName -replace '\D', '') }
$imagenesHtml = ""
$n = 1
foreach ($p in $paginas) {
    $imagenesHtml += "        <img src='./$($p.Name)' alt='CV de Alexis Saleme - página $n' class='page'>`n"
    $n++
}

$htmlContent = @"
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Alexis Saleme | Backend Developer .NET / C# &amp; AI | Azure | SQL &amp; NoSQL</title>
    <meta name="description" content="CV de Alexis Saleme, Backend Developer .NET (C#, ASP.NET Core, microservicios, Azure Service Bus, SQL Server).">
    <meta property="og:title" content="Alexis Saleme | Backend Developer .NET / C# &amp; AI | Azure | SQL &amp; NoSQL">
    <meta property="og:description" content="C# · .NET · IA · Azure · SQL Server · NoSQL. Descargá el CV en PDF.">
    <meta property="og:type" content="profile">
    <meta property="og:image" content="https://alexsharp19.github.io/CV/cv_1.png">
    <style>
        * { box-sizing: border-box; }
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #eef1f5;
            margin: 0;
            color: #2c3e50;
        }
        header {
            position: sticky;
            top: 0;
            z-index: 10;
            background: white;
            box-shadow: 0 2px 10px rgba(0,0,0,0.08);
            padding: 0.9rem 1.5rem;
            display: flex;
            flex-wrap: wrap;
            gap: 0.8rem;
            align-items: center;
            justify-content: space-between;
        }
        .who h1 { font-size: 1.25rem; margin: 0; }
        .who p { margin: 0.15rem 0 0; color: #512bd4; font-weight: 600; font-size: 0.9rem; }
        .actions { display: flex; flex-wrap: wrap; gap: 0.6rem; align-items: center; }
        .btn {
            text-decoration: none;
            background-color: #512bd4;
            color: white;
            padding: 10px 18px;
            border-radius: 6px;
            font-weight: 600;
            transition: background 0.3s, transform 0.2s;
        }
        .btn:hover { background-color: #3d1fa3; transform: translateY(-2px); }
        .link { color: #0078d4; text-decoration: none; font-size: 0.9rem; }
        .link:hover { text-decoration: underline; }
        main { max-width: 900px; margin: 1.5rem auto 3rem; padding: 0 1rem; }
        .page {
            display: block;
            width: 100%;
            height: auto;
            background: white;
            margin-bottom: 1.5rem;
            box-shadow: 0 10px 25px rgba(0,0,0,0.1);
        }
        footer { text-align: center; font-size: 0.85rem; color: #7f8c8d; margin-bottom: 2rem; }
        footer a { color: #7f8c8d; }
    </style>
</head>
<body>
    <header>
        <div class="who">
            <h1>Alexis Saleme</h1>
            <p>Backend Developer .NET / C# &amp; AI | Azure | SQL &amp; NoSQL</p>
        </div>
        <div class="actions">
            <a class="link" href="https://www.linkedin.com/in/alexsharp19">LinkedIn</a>
            <a class="link" href="https://github.com/AlexSharp19">GitHub</a>
            <a class="btn" href="./$pdfName" download="$pdfName">⬇ Descargar CV (PDF)</a>
        </div>
    </header>
    <main>
$imagenesHtml    </main>
    <footer>
        <a href="./cv-texto.html">Ver versión en texto</a> · Generado con RenderCV
    </footer>
</body>
</html>
"@

$htmlContent | Out-File -FilePath "./.static/index.html" -Encoding utf8
Write-Host "Listo: .static/index.html, .static/$pdfName y $($paginas.Count) página(s) PNG" -ForegroundColor Green
