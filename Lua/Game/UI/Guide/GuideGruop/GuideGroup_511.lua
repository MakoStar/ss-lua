local GuideGroup_511 = class("GuideGroup_511")
local mapEventConfig = {
  SoldierItemDragStart = "OnEvent_SoldierItemDragStart",
  Guide_511_InstalledSuccess = "OnEvent_InstalledSuccess",
  SoldierItemDragEnd = "OnEvent_SoldierItemDragEnd",
  Guide_511_Recommend = "OnEvent_Recommend"
}
local groupId = 511
local totalStep = 10
local current = 1

function GuideGroup_511:Init(parent, runStep)
  self.isDragSuccess = false
  self:BindEvent()
  self.parent = parent
  current = 1
  local funName = "Step_" .. current
  local func = handler(self, self[funName])
  func()
end

function GuideGroup_511:BindEvent()
  if type(mapEventConfig) ~= "table" then
    return
  end
  for nEventId, sCallbackName in pairs(mapEventConfig) do
    local callback = self[sCallbackName]
    if type(callback) == "function" then
      EventManager.Add(nEventId, self, callback)
    end
  end
end

function GuideGroup_511:UnBindEvent()
  if type(mapEventConfig) ~= "table" then
    return
  end
  for nEventId, sCallbackName in pairs(mapEventConfig) do
    local callback = self[sCallbackName]
    if type(callback) == "function" then
      EventManager.Remove(nEventId, self, callback)
    end
  end
end

function GuideGroup_511:SendGuideStep(step)
  local seasonId = PlayerData.SoldierData:GetCurSelectSeasonId()
  self.parent:SendGuideStep(groupId, step, AllEnum.GuideType.Soldier, seasonId)
end

function GuideGroup_511:Clear()
  self.runGuide = false
  self:UnBindEvent()
  self.parent = nil
end

function GuideGroup_511:HasEquippedChess(levelData)
  local tbDeploy, tbWaiting, tbOther = levelData:GetDeploy()
  for _, tbChess in ipairs({tbDeploy, tbWaiting}) do
    for _, chess in ipairs(tbChess) do
      for _, equip in ipairs(chess.tbEquips) do
        if levelData:GetEquipByUid(equip.nUid) then
          return true
        end
      end
    end
  end
  if 0 < #tbOther then
    for _, nUid in ipairs(levelData.tbOtherUids) do
      if 0 < #levelData:GetChessEquipDisplayList(nUid) then
        return true
      end
    end
  end
  return false
end

function GuideGroup_511:Step_1()
  local levelData = PlayerData.SoldierData:GetCurLevelData()
  if levelData and self:HasEquippedChess(levelData) then
    self:SendGuideStep(-1)
    self.parent:ClearCurGuide(true)
    return
  end
  EventManager.Hit("Guide_CloseSoldierShop", true)
  self.msg = {
    BindIcon = "SoldierSandtablePanel/----SafeAreaRoot----",
    Deviation = {0, 0},
    Desc = "Guide_511_1",
    DescDeviation = {0, -180},
    Type = GameEnum.guidetype.Introductory
  }
  self.parent:ActiveHide(true)
  current = 1
  self.parent:PlayTypeMask(self.msg)
end

function GuideGroup_511:Step_2()
  self.msg = {
    BindIcon = "SoldierSandtablePanel/----SafeAreaRoot----/goEquipmentList/goEquipmentLayout/DownItem",
    Deviation = {-100, 0},
    Desc = "Guide_511_2",
    DescDeviation = {-800, -180},
    Type = GameEnum.guidetype.Introductory
  }
  self.parent:ActiveHide(true)
  current = 2
  self.parent:PlayTypeMask(self.msg)
end

function GuideGroup_511:Step_3()
  EventManager.Hit("OnEvent_InGuide511_3", true)
  self.msg = {
    BindIcon = "SoldierSandtablePanel/----SafeAreaRoot----/goEquipmentList/goEquipmentLayout/DownItem/goDownItem(Clone)/dragRoot/goItem",
    Deviation = {0, 0},
    Desc = "Guide_511_3",
    DescDeviation = {-800, -180},
    HandDeviation = {0, 120},
    HandRotation = 180,
    Type = GameEnum.guidetype.PopPicture
  }
  self.parent:ActiveHide(true)
  current = 3
  self.parent:PlayTypeMask_505(self.msg)
end

function GuideGroup_511:Step_4()
  EventManager.Hit("OnEvent_InGuide511_3", false)
  self.msg = {
    BindIcon = "SoldierSandtablePanel/BattleTipsRoot/goSurroundTips2/EquipTipsLayout1/EquipItem1",
    Deviation = {-220, 60},
    Desc = "Guide_511_4",
    DescDeviation = {-100, -300},
    HandDeviation = {0, 120},
    HandRotation = 180,
    Type = GameEnum.guidetype.ForcedClick
  }
  self.parent:ActiveHide(true)
  current = 4
end

function GuideGroup_511:Step_5()
  local index, type = self:GetDeployIndexType()
  self.msg = {
    BindIcon = "SoldierSandtablePanel/----SafeAreaRoot----/MiddleContainer/EntranceContainer/EntranceItemTemplate1/HaveStatus/goGearLayout/charEquipmentItem1",
    Deviation = {0, 0},
    Desc = "Guide_511_5",
    DescDeviation = {0, -180},
    Type = GameEnum.guidetype.Introductory
  }
  self.parent:ActiveHide(true)
  current = 5
  if type == 1 then
    self.msg.BindIcon = "SoldierSandtablePanel/----SafeAreaRoot----/MiddleContainer/EntranceContainer/EntranceItemTemplate" .. index .. "/HaveStatus/goGearLayout/charEquipmentItem1"
  elseif type == 2 then
    self.msg.BindIcon = "SoldierSandtablePanel/----SafeAreaRoot----/MiddleContainer/UpportingContainer/UpportingLayout/UpportingItemTemplate" .. index .. "/HaveStatus/goGearLayout/charEquipmentItem1"
  end
  
  local function wait()
    coroutine.yield(CS.UnityEngine.WaitForSeconds(0.2))
    self.parent:PlayTypeMask(self.msg)
  end
  
  cs_coroutine.start(wait)
end

function GuideGroup_511:Step_6()
  local index, type = self:GetDeployIndexType()
  self.msg = {
    BindIcon = "SoldierSandtablePanel/----SafeAreaRoot----/MiddleContainer/EntranceContainer/EntranceItemTemplate1/HaveStatus/btn_char",
    Deviation = {0, 0},
    Desc = "Guide_511_6",
    DescDeviation = {0, -180},
    HandDeviation = {0, 120},
    HandRotation = 180,
    Type = GameEnum.guidetype.ForcedClick
  }
  self.parent:ActiveHide(true)
  current = 6
  if type == 1 then
    self.msg.BindIcon = "SoldierSandtablePanel/----SafeAreaRoot----/MiddleContainer/EntranceContainer/EntranceItemTemplate" .. index .. "/HaveStatus/btn_char"
  elseif type == 2 then
    self.msg.BindIcon = "SoldierSandtablePanel/----SafeAreaRoot----/MiddleContainer/UpportingContainer/UpportingLayout/UpportingItemTemplate" .. index .. "/HaveStatus/btn_char"
  end
  
  local function wait()
    coroutine.yield(CS.UnityEngine.WaitForSeconds(0.2))
    self.parent:PlayTypeMask(self.msg)
  end
  
  cs_coroutine.start(wait)
end

function GuideGroup_511:Step_7()
  self.msg = {
    BindIcon = "SoldierSandtablePanel/EquipExpandContainer/imgEquipBg/goEquipment1/dragRoot/goItem",
    Deviation = {0, 0},
    Desc = "Guide_511_7",
    DescDeviation = {0, -180},
    HandDeviation = {0, 120},
    HandRotation = 180,
    Type = GameEnum.guidetype.ForcedClick
  }
  self.parent:ActiveHide(true)
  current = 7
  
  local function wait()
    coroutine.yield(CS.UnityEngine.WaitForSeconds(0.2))
    self.parent:PlayTypeMask(self.msg)
  end
  
  cs_coroutine.start(wait)
end

function GuideGroup_511:Step_8()
  self.msg = {
    BindIcon = "SoldierSandtablePanel/----SafeAreaRoot----",
    Deviation = {0, 0},
    Desc = "Guide_511_8",
    DescDeviation = {0, -180},
    Type = GameEnum.guidetype.Introductory
  }
  self.parent:ActiveHide(true)
  current = 8
  self.parent:PlayTypeMask(self.msg)
end

function GuideGroup_511:Step_9()
  self.msg = {
    BindIcon = "SoldierSandtablePanel/EquipExpandContainer/imgEquipBg",
    Deviation = {0, 64},
    Desc = "Guide_511_9",
    DescDeviation = {0, -180},
    Type = GameEnum.guidetype.Introductory
  }
  self.parent:ActiveHide(true)
  current = 9
  
  local function wait()
    coroutine.yield(CS.UnityEngine.WaitForSeconds(0.2))
    self.parent:PlayTypeMask(self.msg)
  end
  
  cs_coroutine.start(wait)
end

function GuideGroup_511:Step_10()
  current = 10
  local nEntryId = 400905
  EventManager.Hit(EventId.OpenPanel, PanelId.DictionaryEntry, nEntryId)
  self.parent:FinishCurrentStep()
end

function GuideGroup_511:FinishCurrentStep()
  self.msg = nil
  self.openPanelId = nil
  self.waitAinEnd = nil
  self.runGuide = false
  self.waitAnimTime = 0
  if current == 3 then
    self:SendGuideStep(-1)
  end
  if current == 8 then
    EventManager.Hit(EventId.ClosePanel, PanelId.SoldierEquipmentTips)
  end
  if current == totalStep then
    self.parent:ClearCurGuide(true)
    return
  end
  local funName = "Step_" .. current + 1
  local func = handler(self, self[funName])
  func()
end

function GuideGroup_511:GetDeployIndexType()
  local levelData = PlayerData.SoldierData:GetCurLevelData()
  local tbDeploy, tbWaiting, tbOther = levelData:GetDeploy()
  for _, v in ipairs(tbDeploy) do
    if v.nPositionType == GameEnum.SoldierPositionType.FightPosition then
      if v.nId ~= 0 then
        return v.nIndex, 1
      end
    elseif v.nId ~= 0 then
      return v.nIndex, 2
    end
  end
  return 1, 1
end

function GuideGroup_511:OnEvent_SoldierItemDragStart()
  self.parent:ActiveHide(false)
  self.parent._mapNode.typeMask:SetActive(false)
  self.parent._mapNode.btnCount.gameObject:SetActive(false)
end

function GuideGroup_511:OnEvent_InstalledSuccess()
  self.isDragSuccess = true
  
  local function wait()
    coroutine.yield(CS.UnityEngine.WaitForSeconds(0.2))
    if self.isDragSuccess then
      self:SendGuideStep(-1)
    end
  end
  
  cs_coroutine.start(wait)
end

function GuideGroup_511:OnEvent_SoldierItemDragEnd()
  self.parent:ActiveHide(true)
  
  local function wait()
    coroutine.yield(CS.UnityEngine.WaitForSeconds(0.2))
    if self.isDragSuccess then
    else
      self.parent._mapNode.btnCount.gameObject:SetActive(true)
      self.parent._mapNode.typeMask:SetActive(true)
      self:Step_3()
    end
  end
  
  cs_coroutine.start(wait)
end

function GuideGroup_511:OnEvent_Recommend(index)
  local tmpIndex = index
  self:Step_4()
  if tmpIndex == 0 or tmpIndex == 1 then
    self.msg.BindIcon = "SoldierSandtablePanel/BattleTipsRoot/goSurroundTips2/EquipTipsLayout1/EquipItem1"
    self.msg.Deviation = {220, 60}
    self.msg.HandDeviation = {220, 200}
  elseif tmpIndex == 2 then
    self.msg.BindIcon = "SoldierSandtablePanel/BattleTipsRoot/goSurroundTips2/EquipTipsLayout1/EquipItem2"
    self.msg.Deviation = {220, 60}
    self.msg.HandDeviation = {220, 200}
  elseif tmpIndex == 3 then
    self.msg.BindIcon = "SoldierSandtablePanel/BattleTipsRoot/goSurroundTips2/EquipTipsLayout2/EquipItem3"
    self.msg.Deviation = {-220, 60}
    self.msg.HandDeviation = {-220, 200}
  elseif tmpIndex == 4 then
    self.msg.BindIcon = "SoldierSandtablePanel/BattleTipsRoot/goSurroundTips2/EquipTipsLayout2/EquipItem4"
    self.msg.Deviation = {-220, 60}
    self.msg.HandDeviation = {-220, 200}
  end
  
  local function wait()
    coroutine.yield(CS.UnityEngine.WaitForSeconds(0.4))
    self.parent:PlayTypeMask(self.msg)
  end
  
  cs_coroutine.start(wait)
end

return GuideGroup_511
