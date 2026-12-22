local SoldierHandbookSelectCtrl = class("SoldierHandbookSelectCtrl", BaseCtrl)
local avgId = "ST_sys_soldier_intro"
SoldierHandbookSelectCtrl._mapNodeConfig = {
  TopBar = {
    sNodeName = "TopBarPanel",
    sCtrlName = "Game.UI.TopBarEx.TopBarCtrl"
  },
  btn_End = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_End"
  },
  txt_End = {
    sComponentName = "TMP_Text",
    sLanguageId = "Soldier_Handbook_End"
  },
  txt_EndCount = {sComponentName = "TMP_Text"},
  btn_Boss = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Boss"
  },
  txt_Boss = {
    sComponentName = "TMP_Text",
    sLanguageId = "Soldier_Handbook_Boss"
  },
  txt_BossCount = {sComponentName = "TMP_Text"},
  btn_Char = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Character"
  },
  txt_Char = {
    sComponentName = "TMP_Text",
    sLanguageId = "Soldier_Handbook_Character"
  },
  txt_CharCount = {sComponentName = "TMP_Text"},
  btn_Partner = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Partner"
  },
  txt_Partner = {
    sComponentName = "TMP_Text",
    sLanguageId = "Soldier_Handbook_Partner"
  },
  txt_PartnerCount = {sComponentName = "TMP_Text"},
  btn_StrategyCard = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_StrategyCard"
  },
  txt_StrategyCard = {
    sComponentName = "TMP_Text",
    sLanguageId = "Soldier_Handbook_StrategyCard"
  },
  txt_StrategyCardCount = {sComponentName = "TMP_Text"},
  btn_Equip = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Equip"
  },
  txt_Equip = {
    sComponentName = "TMP_Text",
    sLanguageId = "Soldier_Handbook_Equip"
  },
  txt_EquipCount = {sComponentName = "TMP_Text"},
  btn_NoviceStory = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_NoviceStory"
  },
  txt_NoviceStory = {
    sNodeName = "txt_BtnNoviceStory",
    sComponentName = "TMP_Text",
    sLanguageId = "Soldier_Handbook_NoviceStory"
  }
}
SoldierHandbookSelectCtrl._mapEventConfig = {}
SoldierHandbookSelectCtrl._mapRedDotConfig = {}

function SoldierHandbookSelectCtrl:Awake()
end

function SoldierHandbookSelectCtrl:OnEnable()
  self:RefreshEndCount()
  self:RefreshBossCount()
  self:RefreshCharCount()
  self:RefreshPartnerCount()
  self:RefreshStrategyCardCount()
  local bUnlock = PlayerData.SoldierData:CheckEquipSystemUnlock()
  self._mapNode.btn_Equip.gameObject:SetActive(bUnlock)
  self:RefreshEquipCount()
end

function SoldierHandbookSelectCtrl:RefreshEndCount()
  local nCount = 0
  local nUnlockCount = 0
  local nSeasonId = PlayerData.SoldierData:GetCurSelectSeasonId()
  
  local function func_ForEach_End(mapEndData)
    if nSeasonId == mapEndData.SeasonId then
      nCount = nCount + 1
      if PlayerData.SoldierData:CheckEndingUnlock(mapEndData.Id) then
        nUnlockCount = nUnlockCount + 1
      end
    end
  end
  
  ForEachTableLine(DataTable.SoldierEndingPlan, func_ForEach_End)
  NovaAPI.SetTMPText(self._mapNode.txt_EndCount, nUnlockCount .. "/" .. nCount)
end

function SoldierHandbookSelectCtrl:RefreshBossCount()
  local nCount = 0
  
  local function func_ForEach_Boss(mapBossData)
    nCount = nCount + 1
  end
  
  ForEachTableLine(DataTable.SoldierBossTemplate, func_ForEach_Boss)
  NovaAPI.SetTMPText(self._mapNode.txt_BossCount, nCount)
end

function SoldierHandbookSelectCtrl:RefreshCharCount()
  local nCount = 0
  local nSeasonId = PlayerData.SoldierData:GetCurSelectSeasonId()
  local seasonConfig = ConfigTable.GetData("SoldierSeason", nSeasonId)
  if seasonConfig == nil then
    return
  end
  
  local function func_ForEach_Char(mapCharData)
    if seasonConfig.ChessGroupId == mapCharData.GroupId and mapCharData.IsBookHide == false then
      nCount = nCount + 1
    end
  end
  
  ForEachTableLine(DataTable.SoldierCharacter, func_ForEach_Char)
  NovaAPI.SetTMPText(self._mapNode.txt_CharCount, nCount)
end

function SoldierHandbookSelectCtrl:RefreshPartnerCount()
  local nCount = 0
  
  local function func_ForEach_Partner(mapPartnerData)
    nCount = nCount + 1
  end
  
  ForEachTableLine(DataTable.SoldierPartnerGroup, func_ForEach_Partner)
  NovaAPI.SetTMPText(self._mapNode.txt_PartnerCount, nCount)
end

function SoldierHandbookSelectCtrl:RefreshStrategyCardCount()
  local nCount = 0
  local nSeasonId = PlayerData.SoldierData:GetCurSelectSeasonId()
  local seasonConfig = ConfigTable.GetData("SoldierSeason", nSeasonId)
  if seasonConfig == nil then
    return
  end
  
  local function func_ForEach_StrategyCard(mapStrategyCardData)
    if seasonConfig.StrategyGroupId == mapStrategyCardData.GroupId and mapStrategyCardData.IsBookHide == false then
      nCount = nCount + 1
    end
  end
  
  ForEachTableLine(DataTable.SoldierStrategyCard, func_ForEach_StrategyCard)
  NovaAPI.SetTMPText(self._mapNode.txt_StrategyCardCount, nCount)
end

function SoldierHandbookSelectCtrl:RefreshEquipCount()
  local nCount = 0
  local nUnlockCount = 0
  local nSeasonId = PlayerData.SoldierData:GetCurSelectSeasonId()
  local seasonConfig = ConfigTable.GetData("SoldierSeason", nSeasonId)
  if seasonConfig == nil then
    return
  end
  
  local function func_ForEach_Equip(mapEquipData)
    if seasonConfig.EquipGroupId == mapEquipData.GroupId and mapEquipData.IsBookHide == false then
      nCount = nCount + 1
      if PlayerData.SoldierData:CheckEquipUnlock(mapEquipData.Id) then
        nUnlockCount = nUnlockCount + 1
      end
    end
  end
  
  ForEachTableLine(DataTable.SoldierEquipment, func_ForEach_Equip)
  
  local function func_ForEach_Item(mapItemData)
    if seasonConfig.SpecialItemGroupId == mapItemData.GroupId and mapItemData.IsBookHide == false then
      nCount = nCount + 1
      if PlayerData.SoldierData:CheckItemUnlock(mapItemData.Id) then
        nUnlockCount = nUnlockCount + 1
      end
    end
  end
  
  ForEachTableLine(DataTable.SoldierSpecialItem, func_ForEach_Item)
  NovaAPI.SetTMPText(self._mapNode.txt_EquipCount, nUnlockCount .. "/" .. nCount)
end

function SoldierHandbookSelectCtrl:OnBtnClick_Boss()
  EventManager.Hit(EventId.OpenPanel, PanelId.SoldierHandbookPanel, AllEnum.SoldierHandbookType.Boss)
end

function SoldierHandbookSelectCtrl:OnBtnClick_Character()
  EventManager.Hit(EventId.OpenPanel, PanelId.SoldierHandbookPanel, AllEnum.SoldierHandbookType.Character)
end

function SoldierHandbookSelectCtrl:OnBtnClick_Partner()
  EventManager.Hit(EventId.OpenPanel, PanelId.SoldierHandbookPanel, AllEnum.SoldierHandbookType.Partner)
end

function SoldierHandbookSelectCtrl:OnBtnClick_StrategyCard()
  EventManager.Hit(EventId.OpenPanel, PanelId.SoldierHandbookPanel, AllEnum.SoldierHandbookType.StrategyCard)
end

function SoldierHandbookSelectCtrl:OnBtnClick_End()
  EventManager.Hit(EventId.OpenPanel, PanelId.SoldierHandbookPanel, AllEnum.SoldierHandbookType.End)
end

function SoldierHandbookSelectCtrl:OnBtnClick_Equip()
  EventManager.Hit(EventId.OpenPanel, PanelId.SoldierHandbookPanel, AllEnum.SoldierHandbookType.Equip)
end

function SoldierHandbookSelectCtrl:OnBtnClick_NoviceStory()
  EventManager.Hit("StoryDialog_DialogStart", avgId)
end

return SoldierHandbookSelectCtrl
