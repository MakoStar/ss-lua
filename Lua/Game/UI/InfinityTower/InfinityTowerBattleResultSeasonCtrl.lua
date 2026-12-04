local InfinityTowerBattleResultSeasonCtrl = class("InfinityTowerBattleResultSeasonCtrl", BaseCtrl)
local WwiseAudioMgr = CS.WwiseAudioManager.Instance
local GamepadUIManager = require("GameCore.Module.GamepadUIManager")
InfinityTowerBattleResultSeasonCtrl._mapNodeConfig = {
  imgBlurredBg = {},
  safeAreaRoot = {
    sNodeName = "----SafeAreaRoot----"
  },
  safeAreaRootAni = {
    sNodeName = "----SafeAreaRoot----",
    sComponentName = "Animator"
  },
  texTowerNameSuccess = {sComponentName = "TMP_Text"},
  texLvCount = {sComponentName = "TMP_Text"},
  texLvCountTitle = {
    sComponentName = "TMP_Text",
    sLanguageId = "Infinity_SeasonLevel_TotalScore"
  },
  imgNewRocord = {},
  txtNewRecord = {
    sComponentName = "TMP_Text",
    sLanguageId = "Infinity_New_Record"
  },
  imgRank = {nCount = 4},
  txtRank = {
    nCount = 4,
    sComponentName = "TMP_Text",
    sLanguageId = "Infinity_SeasonLevel_Lv"
  },
  Title = {nCount = 5},
  txtPlusTitle1 = {
    sComponentName = "TMP_Text",
    sLanguageId = "Infinity_SeasonLevel_PlusTitle1"
  },
  txtPlusCount1 = {sComponentName = "TMP_Text"},
  txtPlusTitle2 = {
    sComponentName = "TMP_Text",
    sLanguageId = "Infinity_SeasonLevel_PlusTitle2"
  },
  txtPlusCount2 = {sComponentName = "TMP_Text"},
  txtPlusTitle3 = {
    sComponentName = "TMP_Text",
    sLanguageId = "Infinity_SeasonLevel_PlusTitle3"
  },
  txtPlusCount3 = {sComponentName = "TMP_Text"},
  txtPlusTitle4 = {
    sComponentName = "TMP_Text",
    sLanguageId = "Infinity_SeasonLevel_LevelTime"
  },
  txtPlusCount4 = {sComponentName = "TMP_Text"},
  txtPlusTitle5 = {
    sComponentName = "TMP_Text",
    sLanguageId = "Infinity_SeasonLevel_TotalScore"
  },
  txtPlusCount5 = {sComponentName = "TMP_Text"},
  btn_Complete_Quit = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Quite"
  },
  txtCompleteQuit = {
    sComponentName = "TMP_Text",
    sLanguageId = "Infinity_SeasonLevel_BtnEnd"
  },
  btn_NextLv = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Quite"
  },
  txtNextLv = {
    sComponentName = "TMP_Text",
    sLanguageId = "Infinity_SeasonLevel_BtnEnd"
  },
  bgComplete = {},
  goComplete = {},
  bgFail = {},
  goFail = {},
  btn_Fail_Quit = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Quite"
  },
  txtFailQuit = {
    sComponentName = "TMP_Text",
    sLanguageId = "InfinityTower_Quit"
  },
  txtTipShadow = {
    sComponentName = "TMP_Text",
    sLanguageId = "Battle_Result_Fail_Tip"
  },
  txtTip = {
    sComponentName = "TMP_Text",
    sLanguageId = "Battle_Result_Fail_Tip"
  },
  texTowerNameFail = {sComponentName = "TMP_Text"}
}
InfinityTowerBattleResultSeasonCtrl._mapEventConfig = {
  Infinity_Tower_SeasonSettleSuccess = "SettleSuccess",
  Infinity_Tower_SeasonSettleFail = "SettleFail"
}

function InfinityTowerBattleResultSeasonCtrl:Awake()
  self._mapNode.bgComplete:SetActive(false)
  self._mapNode.goComplete:SetActive(false)
  self._mapNode.bgFail:SetActive(false)
  self._mapNode.goFail:SetActive(false)
  self._mapNode.safeAreaRoot:SetActive(false)
  self.tbGamepadUINode = self:GetGamepadUINode()
end

function InfinityTowerBattleResultSeasonCtrl:FadeIn()
end

function InfinityTowerBattleResultSeasonCtrl:FadeOut()
end

function InfinityTowerBattleResultSeasonCtrl:OnEnable()
end

function InfinityTowerBattleResultSeasonCtrl:OnDisable()
end

function InfinityTowerBattleResultSeasonCtrl:OnDestroy()
end

function InfinityTowerBattleResultSeasonCtrl:OnRelease()
end

function InfinityTowerBattleResultSeasonCtrl:SettleSuccess(tabItem, ChangeInfo)
  GamepadUIManager.EnableGamepadUI("InfinityTowerBattleResultSeasonCtrl", self.tbGamepadUINode, nil, true)
  WwiseAudioMgr:PlaySound("ui_infinity_victory")
  self._mapNode.imgBlurredBg:SetActive(true)
  PanelManager.InputDisable()
  self._mapNode.bgComplete:SetActive(true)
  self._mapNode.goComplete:SetActive(true)
  NovaAPI.SetTMPText(self._mapNode.txtPlusCount1, math.floor(PlayerData.InfinityTower.levelKillScore))
  NovaAPI.SetTMPText(self._mapNode.txtPlusCount2, math.floor(PlayerData.InfinityTower.levelDamageScore))
  NovaAPI.SetTMPText(self._mapNode.txtPlusCount3, math.floor(PlayerData.InfinityTower.LevelTimeScore))
  local min = math.floor(PlayerData.InfinityTower.LevelUseTime / 60)
  local sec = PlayerData.InfinityTower.LevelUseTime - min * 60
  local strMin = tostring(min)
  if min < 10 then
    strMin = "0" .. strMin
  end
  local strSec = tostring(sec)
  if sec < 10 then
    strSec = "0" .. strSec
  end
  NovaAPI.SetTMPText(self._mapNode.txtPlusCount4, string.format("%s:%s", strMin, strSec))
  local totalCount = math.floor(PlayerData.InfinityTower.levelTotalScore + PlayerData.InfinityTower.LevelTimeScore)
  NovaAPI.SetTMPText(self._mapNode.txtPlusCount5, totalCount)
  NovaAPI.SetTMPText(self._mapNode.texLvCount, totalCount)
  local tmpIndex = PlayerData.InfinityTower:GetCurrentSeasonLvStar()
  for i = 1, 4 do
    self._mapNode.imgRank[i]:SetActive(tmpIndex == i)
  end
  self._mapNode.safeAreaRoot:SetActive(true)
  local lvData = ConfigTable.GetData("InfinityTowerSeasonStage", PlayerData.InfinityTower.currentLevel)
  NovaAPI.SetTMPText(self._mapNode.texTowerNameSuccess, lvData.Name)
  self._mapNode.safeAreaRootAni:Play("InfinityTowerBattleResultSeasonPanel_Complete")
  local currentLvScore = PlayerData.InfinityTower:GetCurrentSeasonLevelScore()
  self._mapNode.imgNewRocord:SetActive(totalCount > currentLvScore)
  if tabItem and 0 < #tabItem then
    EventManager.Hit(EventId.TemporaryBlockInput, 1)
    self:AddTimer(1, 1, function()
      UTILS.OpenReceiveByDisplayItem(tabItem, ChangeInfo)
    end, true, true, true)
  end
end

function InfinityTowerBattleResultSeasonCtrl:OnBtnClick_Quite()
  GamepadUIManager.DisableGamepadUI("InfinityTowerBattleResultSeasonCtrl")
  EventManager.Hit(EventId.BattleDashboardVisible, true)
  PlayerData.InfinityTower:LevelEnd()
  PanelManager.InputEnable(true)
  
  local function levelEndCallback()
    EventManager.Remove("ADVENTURE_LEVEL_UNLOAD_COMPLETE", self, levelEndCallback)
    NovaAPI.EnterModule("MainMenuModuleScene", true)
  end
  
  EventManager.Add("ADVENTURE_LEVEL_UNLOAD_COMPLETE", self, levelEndCallback)
  CS.AdventureModuleHelper.LevelStateChanged(true, 0, true)
end

function InfinityTowerBattleResultSeasonCtrl:SettleFail()
  GamepadUIManager.EnableGamepadUI("InfinityTowerBattleResultSeasonCtrl", self.tbGamepadUINode, nil, true)
  self._mapNode.imgBlurredBg:SetActive(true)
  PanelManager.InputDisable()
  self._mapNode.bgFail:SetActive(true)
  self._mapNode.goFail:SetActive(true)
  self._mapNode.safeAreaRoot:SetActive(true)
  local lvData = ConfigTable.GetData("InfinityTowerSeasonStage", PlayerData.InfinityTower.currentLevel)
  NovaAPI.SetTMPText(self._mapNode.texTowerNameFail, lvData.Name)
  self._mapNode.safeAreaRootAni:Play("InfinityTowerBattleResultSeasonPanel_Fail")
end

return InfinityTowerBattleResultSeasonCtrl
