local TARGET_ID = "13269929260"
local BATCH_SIZE = 500

local function normalize(id)
    return tostring(id):match("%d+") or ""
end

local descendants = game:GetDescendants()
local matches = 0
local scanned = 0

print("[AnimationScanner] Starting scan:", TARGET_ID)
print("[AnimationScanner] Total objects:", #descendants)

for i = 1, #descendants, BATCH_SIZE do
    local stopIndex = math.min(i + BATCH_SIZE - 1, #descendants)

    for j = i, stopIndex do
        local obj = descendants[j]

        if obj:IsA("Animation") then
            local id = normalize(obj.AnimationId)

            if id == TARGET_ID then
                matches += 1

                print("[AnimationScanner] MATCH #" .. matches)
                print("Name:", obj.Name)
                print("ID:", obj.AnimationId)
                print("Path:", obj:GetFullName())
                print("Parent:", obj.Parent and obj.Parent:GetFullName() or "nil")
            end
        end
    end

    scanned = stopIndex
    print("[AnimationScanner] Progress:", scanned, "/", #descendants)

    task.wait()
end

print("[AnimationScanner] Finished.")
print("[AnimationScanner] Objects scanned:", scanned)
print("[AnimationScanner] Matches:", matches)
