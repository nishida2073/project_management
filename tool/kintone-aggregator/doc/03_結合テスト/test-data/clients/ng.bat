@echo off

set "KintoneSubdomain=f3fckor0y4vh"
set "KintoneLoginName=user01"
set "KintonePassword=wrong-password"
set "KintoneBaseUrl=https://%KintoneSubdomain%.cybozu.com"
set "ThreadId=6"
set "SpaceId=3"
set "CommentTextTemplate=集計結果を更新しました。（{グループ名} / {対象日}）"
set "CommentSummaryTemplate=■ クラス名 : {クラス名}\n・業務日誌（未提出）: {業務日誌未提出人数} / {合計人数}\n・パルスサーベイ（未提出）: {パルスサーベイ未提出人数} / {合計人数}\n・アラート: {アラート人数} / {合計人数}"
set "SyncUserMasterAppId="
set "PulseTargetAppIds=6"
set "DailyTargetAppIds=5"
set "MentionUserCodes="
