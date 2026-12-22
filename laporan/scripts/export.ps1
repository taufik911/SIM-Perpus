# Ekspor laporan Markdown SIM-Perpus ke Word (.docx) menggunakan Pandoc
# Jalankan dari root folder proyek: powershell -ExecutionPolicy Bypass -File laporan/scripts/export.ps1

$ErrorActionPreference = "Stop"

$docs = @(
    "laporan/docs/00-sampul-dan-daftar.md",
    "laporan/docs/01-bab1-pendahuluan.md",
    "laporan/docs/02-bab2-srs.md",
    "laporan/docs/03-bab3-analisis-sistem.md",
    "laporan/docs/04-bab4-evaluasi-model.md",
    "laporan/docs/05-daftar-pustaka.md"
)

$outFile = "laporan/output/Laporan-RPL-SIM-Perpus.docx"
$template = "laporan/templates/template.docx"

if (Test-Path $template) {
    pandoc $docs --reference-doc=$template --resource-path="laporan/docs;laporan/assets" -o $outFile
} else {
    Write-Host "Info: template.docx belum ditemukan di laporan/templates/, memakai format default Pandoc." -ForegroundColor Yellow
    pandoc $docs --resource-path="laporan/docs;laporan/assets" -o $outFile
}

Write-Host "Selesai! File tersimpan di: $outFile" -ForegroundColor Green
