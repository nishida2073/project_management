---
description: 結合テスト（UI試験）を実行する
argument-hint: [シナリオの絞り込み文字列]
allowed-tools: PowerShell
---

## 目的

結合テストを実行します。引数は `-Filter` によるシナリオの絞り込みです。引数がなければ全シナリオを実行します。

## 実行条件

- PowerShell ツールで実行してください（Bash ツール、Git Bash では実行しない）。
- 作業フォルダは `.claude` の親フォルダ（`.`）です。別の場所から実行する場合は、先にそこへ移動してください。

## 手順

次のコマンドを実行してください（引数は `$ARGUMENTS`）。

```
powershell -NoProfile -ExecutionPolicy Bypass -File "doc\03_結合テスト\bats\run-tests.ps1" -Filter "$ARGUMENTS"
```

## 報告

実行後は、次を報告してください。

1. 実行したシナリオの件数と、成功・失敗の件数。
2. 失敗したシナリオ名と、そのエラー内容。
3. 証跡（`doc\03_結合テスト\エビデンス\<実行フォルダ>\<シナリオ名>\` の clients・download・logs・config・checked・screenshots）の場所。

## 注意

実行中は、アプリの画面に触らないでください。途中で止めた場合は、残ったアプリのプロセスも確認してください。
