local TrainingCharacterDetailCtrl = class("TrainingCharacterDetailCtrl", BaseCtrl)
local Actor2DManager = require("Game.Actor2D.Actor2DManager")
local GamepadUIManager = require("GameCore.Module.GamepadUIManager")
local GameResourceLoader = require("Game.Common.Resource.GameResourceLoader")
local CharacterAttrData = require("GameCore.Data.DataClass.CharacterAttrData")
local AdventureModuleHelper = CS.AdventureModuleHelper
local UI_NAME = "TrainingCharacterDetailCtrl"
TrainingCharacterDetailCtrl._mapNodeConfig = {
  goProperty = {
    nCount = 5,
    sCtrlName = "Game.UI.TemplateEx.TemplatePropertyCtrl"
  },
  txtTitleAttr = {
    sComponentName = "TMP_Text",
    sLanguageId = "StarTower_Depot_Info_Property"
  },
  btnChar = {
    nCount = 3,
    sComponentName = "UIButton",
    callback = "OnBtnClick_Char"
  },
  imgHead = {nCount = 3, sComponentName = "Image"},
  goSelect = {nCount = 3},
  txtLeaderCn = {
    sComponentName = "TMP_Text",
    sLanguageId = "Build_Leader"
  },
  txtSubCn = {
    nCount = 2,
    sComponentName = "TMP_Text",
    sLanguageId = "Build_Sub"
  },
  btnPopSkill = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Skill"
  },
  btnAttrDetail = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Detail"
  },
  txtBtnSkill = {sComponentName = "TMP_Text", sLanguageId = "SkillCn"},
  rtInfo = {
    sCtrlName = "Game.UI.TemplateEx.TemplateCharInfoCtrl"
  },
  rtEquipment = {},
  btnEquipment = {
    nCount = 2,
    sComponentName = "UIButton",
    callback = "OnBtnClick_Equipment"
  },
  txtTitleEquipment = {
    sComponentName = "TMP_Text",
    sLanguageId = "StarTower_Depot_Info_Equipment"
  },
  imgEquipment = {nCount = 3, sComponentName = "Transform"},
  goEquipment = {nCount = 3},
  txtEquipmentLock = {nCount = 3, sComponentName = "TMP_Text"},
  goBlur = {
    sNodeName = "t_fullscreen_blur_01"
  },
  aniRoot = {
    sNodeName = "----SafeAreaRoot----",
    sComponentName = "Animator"
  },
  aniActor = {
    sNodeName = "----Actor2D_PNG----",
    sComponentName = "Animator"
  },
  aniActorBg = {sNodeName = "imgActorBg", sComponentName = "Animator"},
  TopBar = {
    sNodeName = "TopBarPanel",
    sCtrlName = "Game.UI.TopBarEx.TopBarCtrl"
  }
}

function TrainingCharacterDetailCtrl:OnEnable()
  local node = self._mapNode
  PanelManager.InputDisable()
  EventManager.Hit(EventId.BattleDashboardVisible, false)
  GamepadUIManager.EnableGamepadUI(UI_NAME, self:GetGamepadUINode(), nil, true)
  node.aniRoot.gameObject:SetActive(false)
  node.aniActor.gameObject:SetActive(false)
  node.aniActorBg.gameObject:SetActive(false)
  node.goBlur:SetActive(true)
  self.coEnter = cs_coroutine.start(function()
    coroutine.yield(CS.UnityEngine.WaitForEndOfFrame())
    self.coEnter = nil
    if not self._panel.tbTeam[1] then
      EventManager.Hit(EventId.ClosePanel, self:GetPanelId())
      return
    end
    node.rtEquipment:SetActive(true)
    self:RefreshBattleData()
    for i = 1, 3 do
      local nCharId = self._panel.tbTeam[i]
      node.btnChar[i].gameObject:SetActive(nCharId ~= nil)
      if nCharId then
        local skin = ConfigTable.GetData_CharacterSkin(self._panel.mapCharData[nCharId].nSkinId)
        self:SetPngSprite(node.imgHead[i], skin.Icon, AllEnum.CharHeadIconSurfix.L)
      end
    end
    self:SelectChar(1)
    node.aniRoot.gameObject:SetActive(true)
    node.aniActor.gameObject:SetActive(true)
    node.aniActorBg.gameObject:SetActive(true)
    node.aniRoot:Play("depot_t_in", 0, 0)
    node.aniActor:Play("Actor2D_PNG_down_in", 0, 0)
    node.aniActorBg:Play("imgActorBg_in", 0, 0)
  end)
end

function TrainingCharacterDetailCtrl:RefreshBattleData()
  self.mapBattleData = {}
  local actors = AdventureModuleHelper.GetCurrentGroupPlayers()
  for i = 0, actors.Count - 1 do
    local actorId = actors[i]
    local nCharId = AdventureModuleHelper.GetCharacterId(actorId)
    if nCharId and 0 < nCharId then
      self.mapBattleData[nCharId] = {
        health = AdventureModuleHelper.GetEntityHealthInfo(actorId),
        info = AdventureModuleHelper.GetEntityInfo(actorId),
        element = AdventureModuleHelper.GetEntityElementInfo(actorId),
        skillCd = AdventureModuleHelper.GetPlayerSkillCd(actorId),
        energyEfficiency = AdventureModuleHelper.GetPlayerAttributeValue(nCharId, GameEnum.playerAttributeType.FRONT_ADD_ENERGY),
        energyConvRatio = AdventureModuleHelper.GetPlayerAttributeValue(nCharId, GameEnum.playerAttributeType.ADD_ENERGY)
      }
    end
  end
end

local mapInfoField = {
  Atk = "atk",
  Def = "def",
  CritRate = "critRate",
  CritPower = "critPower",
  Suppress = "suppressRatio",
  DefPierce = "defPenetrate",
  DefIgnore = "defIgnore"
}

local function GetBattleAttr(data, attr)
  local key = attr.sKey
  if key == "Hp" then
    return data.health and data.health.hpMax or 0
  end
  if key == "UltraEnergy" then
    return data.skillCd and data.skillCd:GetTotalEnergy() or 0
  end
  if key == "EnergyEfficiency" then
    return (data.energyEfficiency or 0) * 100
  end
  if key == "EnergyConvRatio" then
    return (data.energyConvRatio or 0) * 100
  end
  local field = mapInfoField[key]
  if field then
    local value = data.info and data.info[field]:AsFloat() or 0
    return value * (attr.bPercent and 100 or 1)
  elseif attr.nEET then
    local value = data.element and data.element[key]:AsFloat() or 0
    return value * (attr.bPercent and 100 or 1)
  end
end

function TrainingCharacterDetailCtrl:SelectChar(nIndex)
  local nCharId = self._panel.tbTeam[nIndex]
  if not nCharId then
    return
  end
  self.nSelectIndex = nIndex
  self.nCharId = nCharId
  local node = self._mapNode
  local char = self._panel.mapCharData[nCharId]
  local data = self.mapBattleData[nCharId] or {}
  for i = 1, 3 do
    node.goSelect[i]:SetActive(i == nIndex)
  end
  Actor2DManager.SetActor2D_PNG(node.aniActor.transform, PanelId.MainView, nCharId, char.nSkinId)
  node.rtInfo:Refresh(char, ConfigTable.GetData_Character(nCharId))
  self:RefreshEquipment(nCharId, char.nLevel)
  for i = 1, 5 do
    local attr = AllEnum.CharAttr[i]
    local value = GetBattleAttr(data, attr)
    local hpMax
    if i == 1 and nIndex == 1 then
      hpMax = value
      value = data.health and data.health.hp or 0
    end
    node.goProperty[i]:SetCharProperty(attr, {totalValue = value, baseValue = value}, i <= 3, hpMax)
  end
  node.goProperty[1].gameObject:SetActive(true)
end

function TrainingCharacterDetailCtrl:RefreshEquipment(nCharId, nLevel)
  local node = self._mapNode
  local equipmentData = PlayerData.Equipment
  local nPreset = equipmentData:GetSelectPreset(nCharId)
  local tbSlot = nPreset and equipmentData:GetSlotWithIndex(nCharId, nPreset) or equipmentData:GetSlotCfgWithIndex()
  for i, slot in ipairs(tbSlot) do
    local bUnlocked = nLevel >= slot.nLevel
    local equipment
    if bUnlocked and slot.nGemIndex and slot.nGemIndex > 0 then
      equipment = equipmentData:GetEquipmentByGemIndex(nCharId, slot.nSlotId, slot.nGemIndex)
    end
    local trIcon = node.imgEquipment[i]
    delChildren(trIcon)
    trIcon.gameObject:SetActive(equipment ~= nil)
    node.goEquipment[i]:SetActive(equipment == nil)
    if equipment then
      local sPrefab = equipment.sIcon .. ".prefab"
      if GameResourceLoader.ExistsAsset(Settings.AB_ROOT_PATH .. sPrefab) then
        local prefab = self:LoadAsset(sPrefab)
        if prefab then
          local goEquip = instantiate(prefab, trIcon)
          goEquip.transform:Find("goFx").gameObject:SetActive(0 < equipment:GetUpgradeCount())
        end
      end
    elseif bUnlocked then
      NovaAPI.SetTMPText(node.txtEquipmentLock[i], ConfigTable.GetUIText("CharEquipment_UnEquip"))
    else
      NovaAPI.SetTMPText(node.txtEquipmentLock[i], orderedFormat(ConfigTable.GetUIText("Equipment_SlotActiveLevel"), slot.nLevel))
    end
  end
end

function TrainingCharacterDetailCtrl:OnBtnClick_Char(btn, nIndex)
  if nIndex ~= self.nSelectIndex then
    self:SelectChar(nIndex)
  end
end

function TrainingCharacterDetailCtrl:OnBtnClick_Skill()
  EventManager.Hit(EventId.OpenPanel, PanelId.PopupSkillPanel, self._panel.tbTeam, false, {}, self._panel.mapCharData, self.nCharId, false)
end

function TrainingCharacterDetailCtrl:OnBtnClick_Equipment()
  local tbEquipment = PlayerData.Equipment:GetEquipedGem(self.nCharId)
  if next(tbEquipment) == nil then
    EventManager.Hit(EventId.OpenMessageBox, ConfigTable.GetUIText("Equipment_CharEquipNone"))
  else
    EventManager.Hit(EventId.OpenPanel, PanelId.EquipmentAttrPreview, self.nCharId, tbEquipment)
  end
end

function TrainingCharacterDetailCtrl:OnBtnClick_Detail()
  local nCharId = self.nCharId
  local cfg = ConfigTable.GetData_Character(nCharId)
  if not cfg then
    return
  end
  local char = self._panel.mapCharData[nCharId]
  local attrList = CharacterAttrData.new(nCharId, {mapChar = char}):GetAttrList()
  local data = self.mapBattleData[nCharId] or {}
  for i, attr in ipairs(AllEnum.CharAttr) do
    local value = GetBattleAttr(data, attr)
    if value ~= nil then
      attrList[i].totalValue = value
      if 5 < i then
        attrList[i].baseValue = value
      end
    end
  end
  EventManager.Hit(EventId.OpenPanel, PanelId.CharAttrDetail, attrList, cfg.EET)
end

function TrainingCharacterDetailCtrl:OnDisable()
  if self.coEnter then
    cs_coroutine.stop(self.coEnter)
    self.coEnter = nil
  end
  GamepadUIManager.DisableGamepadUI(UI_NAME)
  EventManager.Hit(EventId.BattleDashboardVisible, true)
  PanelManager.InputEnable()
end

return TrainingCharacterDetailCtrl
