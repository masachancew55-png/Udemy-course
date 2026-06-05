param(
  [string]$VaultRoot = (Resolve-Path ".").Path,
  [string]$CourseRelPath = "10_Udemy_Course\国際物流の何故",
  [string]$OutRelPath = "10_Udemy_Course\国際物流の何故\_export\bonus_resources_B案",
  [switch]$SkipPng
)

$ErrorActionPreference = "Stop"

function Assert-Command($name) {
  if (-not (Get-Command $name -ErrorAction SilentlyContinue)) {
    throw "必要コマンド '$name' が見つかりません。手順書の「事前準備」を参照してインストールしてください。"
  }
}

Assert-Command "pandoc"
Assert-Command "wkhtmltopdf"
if (-not $SkipPng) { Assert-Command "magick" }

$coursePath = Join-Path $VaultRoot $CourseRelPath
$bonusDir = Join-Path $coursePath "ボーナス資料"
$outDir = Join-Path $VaultRoot $OutRelPath

if (-not (Test-Path $bonusDir)) { throw "ボーナス資料フォルダが見つかりません: $bonusDir" }

New-Item -ItemType Directory -Force -Path $outDir | Out-Null

$readmeMd = Join-Path $outDir "00_Readme_最初にお読みください.md"
$readmePdf = Join-Path $outDir "00_Readme_最初にお読みください.pdf"
$checklistMd = Join-Path $bonusDir "01_5層構造チェックリスト.md"
$contractMd = Join-Path $bonusDir "02_契約書テンプレート集.md"
$casesMd = Join-Path $bonusDir "03_事故事例集_詳細版.md"
$quickMd = Join-Path $bonusDir "04_クイックリファレンスカード.md"

$pdf1 = Join-Path $outDir "01_5層構造チェックリスト.pdf"
$pdf2 = Join-Path $outDir "02_契約書テンプレート集.pdf"
$docx2 = Join-Path $outDir "02_契約書テンプレート集_編集用.docx"
$pdf3 = Join-Path $outDir "03_事故事例集_詳細版.pdf"
$pdf4 = Join-Path $outDir "04_クイックリファレンスカード.pdf"
$png4 = Join-Path $outDir "04_クイックリファレンスカード.png"

@"
# ボーナス資料の使い方
この資料は講座「国際物流の何故」の受講者向け補助資料です。

1) まず「クイックリファレンスカード」で全体像を掴む
2) 「5層構造チェックリスト」で自社の壁を診断する
3) 「事故事例集」でリスクの具体像を理解する
4) 「契約書テンプレート集」を実務の契約・発注書へ反映する

## 重要：免責・注意
本資料は一般的な情報提供を目的としています。個別案件への適用可否は、
必ず自社の法務部門または弁護士等の専門家へ確認してください。
本資料の利用により生じたいかなる損害についても、作成者は責任を負いません。

© 国際物流の何故｜Mitsutake
"@ | Set-Content -Encoding UTF8 $readmeMd

Write-Host "出力先: $outDir"

function MdToPdf($inFile, $outFile) {
  if (-not (Test-Path $inFile)) { throw "入力が見つかりません: $inFile" }
  pandoc "$inFile" `
    --from gfm `
    --to html `
    --standalone `
    --metadata title="" `
    --pdf-engine=wkhtmltopdf `
    -o "$outFile" | Out-Null
}

function MdToDocx($inFile, $outFile) {
  if (-not (Test-Path $inFile)) { throw "入力が見つかりません: $inFile" }
  pandoc "$inFile" `
    --from gfm `
    --to docx `
    -o "$outFile" | Out-Null
}

Write-Host "PDF生成: Readme"
MdToPdf $readmeMd $readmePdf

Write-Host "PDF生成: 01 チェックリスト"
MdToPdf $checklistMd $pdf1

Write-Host "PDF生成: 02 契約書テンプレ"
MdToPdf $contractMd $pdf2

Write-Host "DOCX生成: 02 契約書テンプレ（編集用）"
MdToDocx $contractMd $docx2

Write-Host "PDF生成: 03 事故事例集"
MdToPdf $casesMd $pdf3

Write-Host "PDF生成: 04 クイックリファレンス"
MdToPdf $quickMd $pdf4

if (-not $SkipPng) {
  Write-Host "PNG生成: 04 クイックリファレンス（1枚目）"
  # 1ページ目だけPNG化（必要なら [0] を外して全ページに）
  magick convert -density 220 "$pdf4[0]" -quality 95 "$png4" | Out-Null
}

Write-Host ""
Write-Host "完了。UdemyのResourcesに以下を個別添付してください（B案）:"
Write-Host " - 00_Readme_最初にお読みください.pdf"
Write-Host " - 01_5層構造チェックリスト.pdf"
Write-Host " - 02_契約書テンプレート集.pdf"
Write-Host " - 02_契約書テンプレート集_編集用.docx"
Write-Host " - 03_事故事例集_詳細版.pdf"
Write-Host " - 04_クイックリファレンスカード.pdf"
if (-not $SkipPng) { Write-Host " - 04_クイックリファレンスカード.png" }

