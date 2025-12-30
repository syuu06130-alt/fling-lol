-- LocalScript (Client側で実行)
local TARGET_PLACE_ID = 6961824067
if game.PlaceId ~= TARGET_PLACE_ID then
    warn("このスクリプトは Fling Things and People (あのさがち) でしか動きません！")
    return
end

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local Mouse = LocalPlayer:GetMouse()

-- 通知で検知表示
game:GetService("StarterGui"):SetCore("SendNotification", {
    Title = "俺限定FE Fling Loaded",
    Text = "あのさがち専用ガチfling起動！ クリックで超投げ",
    Duration = 8
})

-- FE Fling機能 (他のプレイヤーからも見える強力投げ)
Mouse.Button1Down:Connect(function()
    local target = Mouse.Target
    if target and target.Parent then
        local humanoid = target.Parent:FindFirstChild("Humanoid")
        if humanoid and Players:GetPlayerFromCharacter(target.Parent) then
            -- 超強力fling (速度調整可能)
            local bodyVelocity = Instance.new("BodyVelocity")
            bodyVelocity.Velocity = (target.Position - LocalPlayer.Character.Head.Position).unit * 1000 + Vector3.new(0, 500, 0)  -- 上+前方向にぶっ飛ばす
            bodyVelocity.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
            bodyVelocity.Parent = target.Parent:FindFirstChild("HumanoidRootPart") or target.Parent:FindFirstChild("Torso")
            game.Debris:AddItem(bodyVelocity, 0.5)
        end
    end
end)

print("俺限定あのさがちFE Flingスクリプト起動完了")
