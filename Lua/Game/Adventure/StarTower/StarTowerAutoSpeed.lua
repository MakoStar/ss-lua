local LocalData = require("GameCore.Data.LocalData")
local TimerManager = require("GameCore.Timer.TimerManager")
local StarTowerAutoSpeed = {}
local bEnabled

function StarTowerAutoSpeed.IsEnabled()
  if bEnabled == nil then
    bEnabled = LocalData.GetLocalData("StarTower", "AutoFastForward") == true
  end
  return bEnabled
end

function StarTowerAutoSpeed.SetEnabled(bFastForward)
  bEnabled = bFastForward == true
  LocalData.SetLocalData("StarTower", "AutoFastForward", bEnabled)
end

function StarTowerAutoSpeed.Wait(owner, nDelay, callback, isReady)
  local nDueTime = TimerManager.GetUnscaledTime() + nDelay
  local timer
  
  local function Tick()
    if not StarTowerAutoSpeed.IsEnabled() and TimerManager.GetUnscaledTime() < nDueTime then
      return
    end
    if isReady and not isReady() then
      return
    end
    timer:Cancel()
    callback()
  end
  
  if owner.AddTimer then
    timer = owner:AddTimer(0, 0, Tick, true, true, true)
  else
    timer = TimerManager.Add(0, 0, owner, Tick, true, true, true)
  end
  return timer
end

return StarTowerAutoSpeed
