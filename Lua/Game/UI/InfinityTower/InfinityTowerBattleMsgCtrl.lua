local InfinityTowerBattleMsgCtrl = class("InfinityTowerBattleMsgCtrl", BaseCtrl)
local BarHeight = 40
local BarWidth = 816
local BarPosY = 12
local BarPosX = -510
local BarPosXLength = 336
InfinityTowerBattleMsgCtrl._mapNodeConfig = {
  TimeRoot = {},
  EscapeRoot = {},
  TMPChallengeTime = {sComponentName = "TMP_Text"},
  TMPTitle = {sComponentName = "TMP_Text"},
  TMPDesc = {
    sComponentName = "TMP_Text",
    sLanguageId = "InfinityTower_Task_Target"
  },
  animatorTime = {
    sNodeName = "rtChallengeTime",
    sComponentName = "Animator"
  },
  canvasGroup = {
    sNodeName = "----SafeAreaRoot----",
    sComponentName = "CanvasGroup"
  },
  SafeAreaRootAni = {
    sNodeName = "----SafeAreaRoot----",
    sComponentName = "Animator"
  },
  rtMonsterCount = {},
  imgMonsterCountFill = {
    sComponentName = "HpBarRectTransform"
  },
  texMonsterRemaining = {
    sComponentName = "TMP_Text",
    sLanguageId = "InfinityTower_MonsterRemaining"
  },
  imgMonsterCountRecoverLight = {},
  rtnfo = {},
  rtSeason = {},
  rtSeasonCount = {},
  txtPointNow = {
    sComponentName = "TMP_Text",
    sLanguageId = "Infinity_SeasonLevel_Point"
  },
  goRecordEmpty = {},
  txtLevelNumEmpty = {sComponentName = "TMP_Text"},
  txtLevelEmpty = {
    sComponentName = "TMP_Text",
    sLanguageId = "Infinity_SeasonLevel_PointEmpty"
  },
  goRecordNum = {},
  imgHeadNumAni = {sNodeName = "imgHeadNum", sComponentName = "Animator"},
  txtLevelNum = {sComponentName = "TMP_Text"},
  txtLevelPointNum = {sComponentName = "TMP_Text"},
  txtLevelPointNumAni = {
    sNodeName = "txtLevelPointNum",
    sComponentName = "Animator"
  },
  txtLevelPlusNum = {sComponentName = "TMP_Text"},
  imgFill = {sComponentName = "Image"},
  txtSeasonCount = {sComponentName = "TMP_Text"},
  UIParticleRecord = {},
  UIParticleFillFire = {}
}
InfinityTowerBattleMsgCtrl._mapEventConfig = {
  Infinity_Tower_RunTime = "OnEvent_RunTime",
  Infinity_Tower_StartTime = "OnEvent_StartTime",
  Infinity_Hide_Time = "OnEvent_HideTime",
  Infinity_Refresh_Msg = "OnEvent_RefreshMsg",
  InputEnable = "OnEvent_InputEnable",
  Infinity_RefreshCountRemaining = "OnEvent_RefreshMonsterCountFill",
  InteractiveBtnClick = "OnEvent_InteractiveBtnClick",
  Infinity_Season_MultiplierChange = "SetMultiplier",
  Infinity_Season_PointChange = "SeasonPointChange",
  Infinity_Close_MonsterCount = "CloseMonsterCount"
}

function InfinityTowerBattleMsgCtrl:Awake()
  self.str_1 = "<color=#ffffff>%s:%s</color>"
  self.str_2 = "<color=#D85054>%s:%s</color>"
end

function InfinityTowerBattleMsgCtrl:FadeIn()
end

function InfinityTowerBattleMsgCtrl:FadeOut()
end

function InfinityTowerBattleMsgCtrl:OnEnable()
  self._mapNode.TimeRoot:SetActive(false)
  self._mapNode.rtMonsterCount:SetActive(false)
  self._mapNode.EscapeRoot:SetActive(true)
  self:InitMsg()
  self._mapNode.SafeAreaRootAni.enabled = true
  self:AddTimer(1, 0.5, function()
    self._mapNode.SafeAreaRootAni.enabled = false
  end, true, true, true)
end

function InfinityTowerBattleMsgCtrl:OnDisable()
end

function InfinityTowerBattleMsgCtrl:OnDestroy()
end

function InfinityTowerBattleMsgCtrl:OnRelease()
end

function InfinityTowerBattleMsgCtrl:InitMsg()
  local isSeason = PlayerData.InfinityTower:GetIsSeasonLevel()
  if isSeason == false then
    local lvId = PlayerData.InfinityTower:GetCurrentLv()
    local lvData = ConfigTable.GetData("InfinityTowerLevel", lvId)
    local diffData = ConfigTable.GetData("InfinityTowerDifficulty", lvData.DifficultyId)
    local towerId = diffData.TowerId
    local diffSort = diffData.Sort
    local data = PlayerData.InfinityTower:GetTowerDiffData(towerId, diffSort)
    local dataLv = data.level
    local firstFloor = data.firstFloor
    local endFloor = data.endFloor
    local indexlvCount = 0
    for i = firstFloor, endFloor do
      local tmpData = dataLv[i]
      indexlvCount = indexlvCount + 1
      if tmpData.Id == lvId then
        break
      end
    end
    local strIndex = indexlvCount
    if indexlvCount < 10 then
      strIndex = "0" .. indexlvCount
    end
    NovaAPI.SetTMPText(self._mapNode.TMPTitle, string.format(ConfigTable.GetUIText("Infinity_Diff_Lv"), diffSort, strIndex))
  else
    self._mapNode.UIParticleFillFire:SetActive(false)
    self.isPointChange = false
    self.nLastPoint = 0
    self.nLastTmpIndex = 0
    self._mapNode.goRecordEmpty:SetActive(true)
    self._mapNode.goRecordNum:SetActive(false)
    NovaAPI.SetTMPText(self._mapNode.txtLevelNum, 1)
    NovaAPI.SetTMPText(self._mapNode.txtLevelPointNum, 0)
    NovaAPI.SetTMPText(self._mapNode.txtLevelNumEmpty, 0)
    self:SetMultiplier(false)
  end
  self._mapNode.rtnfo:SetActive(not isSeason)
  self._mapNode.rtSeason:SetActive(isSeason)
  self._mapNode.rtSeasonCount:SetActive(isSeason)
  self:InitMonsterCountFill()
end

function InfinityTowerBattleMsgCtrl:OnEvent_StartTime()
  if PlayerData.InfinityTower:GetIsSeasonLevel() == false then
    self._mapNode.TimeRoot:SetActive(true)
    local lvId = PlayerData.InfinityTower:GetCurrentLv()
    local lvData = ConfigTable.GetData("InfinityTowerLevel", lvId)
    local floorId = lvData.FloorId
    local floorData = ConfigTable.GetData("InfinityTowerFloor", floorId)
    self.totalTime = floorData.LimitTime
    self:OnEvent_RunTime(0)
    self._mapNode.rtMonsterCount:SetActive(floorData.FloorFunc == GameEnum.fixedRoguelikeFunc0.Battle)
  else
    self._mapNode.TimeRoot:SetActive(true)
    local floorData = ConfigTable.GetData("InfinityTowerFloor", PlayerData.InfinityTower.TowerFloorId)
    self.totalTime = floorData.LimitTime
    self:OnEvent_RunTime(0)
    self._mapNode.rtMonsterCount:SetActive(floorData.FloorFunc == GameEnum.fixedRoguelikeFunc0.Battle)
  end
end

function InfinityTowerBattleMsgCtrl:OnEvent_RunTime(rTime)
  local remainingT = self.totalTime - rTime
  local min = math.floor(remainingT / 60)
  local sec = remainingT - min * 60
  local strMin = tostring(min)
  if min < 10 then
    strMin = "0" .. strMin
  end
  local strSec = tostring(sec)
  if sec < 10 then
    strSec = "0" .. strSec
  end
  if 10 < remainingT then
    NovaAPI.SetTMPText(self._mapNode.TMPChallengeTime, string.format(self.str_1, strMin, strSec))
  else
    NovaAPI.SetTMPText(self._mapNode.TMPChallengeTime, string.format(self.str_2, strMin, strSec))
    self._mapNode.animatorTime:Play("BossChallengeTime_show")
  end
  if rTime ~= 0 and PlayerData.InfinityTower:GetIsSeasonLevel() then
    self:SetRtImgFill()
  end
end

function InfinityTowerBattleMsgCtrl:OnEvent_HideTime()
  self._mapNode.TimeRoot:SetActive(false)
  self._mapNode.rtMonsterCount:SetActive(false)
end

function InfinityTowerBattleMsgCtrl:OnEvent_RefreshMsg()
  self:InitMsg()
end

function InfinityTowerBattleMsgCtrl:OnEvent_InputEnable(bEnable)
  NovaAPI.SetCanvasGroupAlpha(self._mapNode.canvasGroup, bEnable == true and 1 or 0)
end

function InfinityTowerBattleMsgCtrl:InitMonsterCountFill()
  self._mapNode.imgMonsterCountFill:SetTarget(Vector2(BarWidth, BarHeight), 0)
  self._mapNode.imgMonsterCountRecoverLight:SetActive(false)
end

function InfinityTowerBattleMsgCtrl:OnEvent_RefreshMonsterCountFill(count, maxCount)
  self._mapNode.imgMonsterCountRecoverLight:SetActive(true)
  local nWidth = 1 <= count / maxCount and BarWidth or count / maxCount * BarWidth
  self._mapNode.imgMonsterCountFill:SetTarget(Vector2(nWidth, BarHeight), 0)
end

function InfinityTowerBattleMsgCtrl:OnEvent_InteractiveBtnClick()
  PlayerData.InfinityTower:OnEvent_PlayTwinEffect()
end

function InfinityTowerBattleMsgCtrl:SetMultiplier(isLastOrder)
  self.isLastOrder = isLastOrder
  self.nMultiplier = PlayerData.InfinityTower:GetSeasonMultiplier()
  NovaAPI.SetTMPText(self._mapNode.txtLevelPlusNum, orderedFormat(ConfigTable.GetUIText("Infinity_SeasonLevel_Multiplier"), self.nMultiplier))
  self.nPhaseOrder = PlayerData.InfinityTower:GetPhaseOrder()
  NovaAPI.SetTMPText(self._mapNode.txtSeasonCount, self.nPhaseOrder)
  if self.isLastOrder then
    self._mapNode.UIParticleFillFire:SetActive(true)
  end
  if self.isLastOrder == false then
    local imgName = "bar_infinitytower_angry" .. math.floor(self.nPhaseOrder)
    NovaAPI.SetImageSpriteAsset(self._mapNode.imgFill, self:GetAtlasSprite("09_bar", imgName))
    self.totalOrderTime = PlayerData.InfinityTower:GetSeasonMultiplierOrderTime()
    self._mapNode.imgFill.gameObject.transform.localPosition = Vector3(BarPosX, BarPosY, 0)
  end
  self.orderRunTime = 0
end

function InfinityTowerBattleMsgCtrl:SetRtImgFill()
  if self.isLastOrder then
    return
  end
  self.orderRunTime = self.orderRunTime + 1
  local widthX = BarPosX + BarPosXLength * self.orderRunTime / self.totalOrderTime
  self._mapNode.imgFill.gameObject.transform.localPosition = Vector3(widthX, BarPosY, 0)
end

function InfinityTowerBattleMsgCtrl:SeasonPointChange()
  local point = PlayerData.InfinityTower:GetDamageAndKillToScore()
  point = math.floor(point)
  NovaAPI.SetTMPText(self._mapNode.txtLevelPointNum, point)
  if self.nLastPoint ~= point then
    self._mapNode.txtLevelPointNumAni:Play("txtLevelPointNum_in")
    self.nLastPoint = point
  end
  local tmpIndex = PlayerData.InfinityTower:GetCurrentSeasonLvStar()
  NovaAPI.SetTMPText(self._mapNode.txtLevelNum, tmpIndex)
  if self.nLastTmpIndex ~= tmpIndex then
    self._mapNode.imgHeadNumAni:Play("imgHeadNum_in")
    self.nLastTmpIndex = tmpIndex
  end
  if not self.isPointChange then
    self.isPointChange = true
    self._mapNode.goRecordEmpty:SetActive(false)
    self._mapNode.goRecordNum:SetActive(true)
  end
end

function InfinityTowerBattleMsgCtrl:CloseMonsterCount()
  self._mapNode.rtMonsterCount:SetActive(false)
end

return InfinityTowerBattleMsgCtrl
