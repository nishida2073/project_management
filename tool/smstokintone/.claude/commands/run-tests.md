---
description: 結合テスト（UI試験）を実行する
argument-hint: [シナリオの絞り込み文字列]
allowed-tools: PowerShell
---

## 目的

結合テストを実行します。引数は `-Filter` によるシナリオの絞り込みです（`doc\03_結合テスト\maestro\*.yaml` のファイル名に含まれる文字列）。引数がなければ全シナリオを実行します。利用者が「セットアップも実行」など `-Setup` を指示した場合は、`-Setup` を追加してください（`maestro\setup` のフローを先に実行し、失敗したら本テストは実行されません）。

## 実行条件

- PowerShell ツールで実行してください（Bash ツール、Git Bash では実行しない）。
- 作業フォルダは `.claude` の親フォルダ（`.`）です。別の場所から実行する場合は、先にそこへ移動してください。

## 手順

次のコマンドを実行してください（引数は `$ARGUMENTS`）。`run-tests.bat` は最後に `pause` で止まるため使わず、`.ps1` を直接呼びます。実機は既定の `emulator-5554` を指定します（別の実機を使う場合は利用者の指示に従い `-Device` を変えてください）。

```
powershell -NoProfile -ExecutionPolicy Bypass -File "doc\03_結合テスト\bats\run-tests.ps1" -Device "emulator-5554" -Filter "$ARGUMENTS"
```

## 報告

実行後は、次を報告してください。

1. 実行したシナリオの件数と、成功・失敗の件数。
2. 失敗したシナリオ名と、そのエラー内容。エラー内容は `結果.txt` には書かれていないため、該当シナリオの `logs\maestro.log` と `report.html` から読み取ってください。
3. 証跡の場所。`doc\03_結合テスト\エビデンス\<yyyyMMdd-HHmmss>\` の中に、実行全体の `結果.txt` と `maestro.log`、シナリオごとに `<シナリオ名>\`（`logs`、`takeScreenshot`、`report.html`、`commands.json`、`manifest.json`）が作られます。

## 注意

実行中は、アプリの画面に触らないでください。途中で止めた場合は、残ったアプリのプロセスも確認してください。
