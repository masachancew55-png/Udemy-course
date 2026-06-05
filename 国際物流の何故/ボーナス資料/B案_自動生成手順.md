---
title: Udemy（B案）ボーナス資料の自動生成手順
tags:
  - Udemy
  - ボーナス資料
  - 自動化
created: 2026-05-13
---

## できること（B案：個別添付向け）
この手順で、以下を**自動生成**します。
- `00_Readme_最初にお読みください.pdf`
- `01_5層構造チェックリスト.pdf`
- `02_契約書テンプレート集.pdf`
- `02_契約書テンプレート集_編集用.docx`
- `03_事故事例集_詳細版.pdf`
- `04_クイックリファレンスカード.pdf`
- `04_クイックリファレンスカード.png`（任意：スマホ保存用）

出力先はデフォルトで  
`10_Udemy_Course/国際物流の何故/_export/bonus_resources_B案/` です。

---

## 事前準備（1回だけ）
### 1) `pandoc` を入れる
- 公式配布（Windows Installer）を入れてください

### 2) `wkhtmltopdf` を入れる（PDF変換用）
- `pandoc`のPDF出力に使います

### 3) PNGも作る場合は `ImageMagick` を入れる
- コマンド `magick` が使える状態にします

> もし会社PCでインストールが難しければ、PNG生成だけ後回しにして `-SkipPng` で回せます。

---

## 実行手順（毎回）
1) Vaultルート（このObsidianフォルダの一番上）をPowerShellで開く
2) 次を実行

```powershell
pwsh "10_Udemy_Course\国際物流の何故\ボーナス資料\generate_bonus_resources_B案.ps1"
```

PNGが不要なら：

```powershell
pwsh "10_Udemy_Course\国際物流の何故\ボーナス資料\generate_bonus_resources_B案.ps1" -SkipPng
```

---

## Udemyへのアップロード（B案）
Udemyの該当レクチャーのResourcesに、出力フォルダ内のファイルを**個別に添付**してください。

---

## うまくいかない時（よくある原因）
- `pandoc` が見つからない：インストール後にPowerShellを開き直す
- `wkhtmltopdf` が見つからない：同上（PATH反映）
- PDFの文字化け：PCのフォント環境に依存します。必要なら次の対策を入れます
  - PDF生成を別エンジン（例：Chrome印刷 or WeasyPrint）に切替
  - CSSで日本語フォント指定

