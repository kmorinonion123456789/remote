local remoteList = "-- GAME REMOTES LIST --\n"
local count = 0

-- ゲーム内のすべてのインスタンスをチェック
for _, v in pairs(game:GetDescendants()) do
    if v:IsA("RemoteEvent") or v:IsA("RemoteFunction") then
        local path = v:GetFullName()
        local typeName = v.ClassName
        remoteList = remoteList .. string.format("[%s] %s\n", typeName, path)
        count = count + 1
    end
end

remoteList = remoteList .. "\n-- Total Remotes Found: " .. tostring(count)

-- クリップボードにコピー
if setclipboard then
    setclipboard(remoteList)
    print(tostring(count) .. "個のリモートをコピーしました。メモ帳に貼り付けてください。")
else
    -- setclipboardが使えない環境用：コンソールに出力
    print(remoteList)
    warn("お使いのExecutorは自動コピー非対応です。コンソールから手動でコピーしてください。")
end
