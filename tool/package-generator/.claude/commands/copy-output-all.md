---
description: 出力フォルダと結合テスト仕様書をドキュメントフォルダへコピーする
allowed-tools: PowerShell
---

## 目的

`pdf変換` フォルダの中の `0` で始まる各フォルダにある `output` の中身を `ドキュメント` フォルダへ、`doc\03_結合テスト\テスト仕様書.xlsx` を `ドキュメント\03_結合テスト` へコピーします。引数はありません。

## 実行条件

- PowerShell ツールで実行してください（Bash ツール、Git Bash では実行しない）。
- 作業フォルダは `.claude` の親フォルダ（`.`）です。別の場所から実行する場合は、先にそこへ移動してください。

## 手順

次の PowerShell スクリプトを実行してください。

```
$root = (Get-Location).Path
$base = Join-Path $root 'ドキュメント'
$err = 0
$found = 0
Get-ChildItem -LiteralPath (Join-Path $root 'pdf変換') -Directory -Filter '0*' | ForEach-Object {
    $out = Join-Path $_.FullName 'output'
    if (Test-Path -LiteralPath $out) {
        $files = @(Get-ChildItem -LiteralPath $out -File)
        if ($files.Count -gt 0) {
            $found++
            $dest = Join-Path $base $_.Name
            try {
                New-Item -ItemType Directory -Path $dest -Force | Out-Null
                $files | Copy-Item -Destination $dest -Force
                "Copied: $($_.Name)"
            } catch {
                "Copy failed: $($_.Name)"
                $err = 1
            }
        }
    }
}
if ($found -eq 0) {
    'No output folders found.'
    $err = 1
}
try {
    $specDir = Join-Path $base '03_結合テスト'
    New-Item -ItemType Directory -Path $specDir -Force | Out-Null
    Copy-Item -LiteralPath (Join-Path $root 'doc\03_結合テスト\テスト仕様書.xlsx') -Destination $specDir -Force
    'Copied: test spec'
} catch {
    'Copy failed: test spec'
    $err = 1
}
exit $err
```

## 報告

実行後は、次を報告してください。

1. 出力の各行（`Copied:` / `Copy failed:` / `No output folders found.`）をそのまま。
2. 終了コード（0 は成功、1 はエラー）。

## 注意

同じ名前のファイルは上書きされます。コピー先の既存ファイルは削除されません。
