local SoldierAttrData = require("GameCore.Data.DataClass.Soldier.SoldierAttrData")
local CommonTipsBaseCtrl = require("Game.UI.CommonTipsEx.CommonTipsBaseCtrl")
local SoldierPartnerTipsCtrl = class("SoldierPartnerTipsCtrl", CommonTipsBaseCtrl)
local GamepadUIManager = require("GameCore.Module.GamepadUIManager")
SoldierPartnerTipsCtrl._mapNodeConfig = {
  btnCloseTips = {
    sComponentName = "Button",
    callback = "OnBtnClick_ClosePanel"
  },
  rtContent = {
    sComponentName = "RectTransform"
  },
  safeAreaRoot = {
    sNodeName = "----SafeAreaRoot----",
    sComponentName = "RectTransform"
  },
  TipsContent = {
    sComponentName = "RectTransform"
  },
  imgTipsBg = {
    sComponentName = "RectTransform"
  },
  ScrollView = {sComponentName = "ScrollRect"},
  rtDescContent = {
    sComponentName = "RectTransform"
  },
  srDesc = {
    sComponentName = "RectTransform"
  },
  goCharItem = {sComponentName = "Transform"},
  goEffectItem = {sComponentName = "Transform"},
  imgPartnerBg = {sComponentName = "Image"},
  imgPartnerIcon = {sComponentName = "Image"},
  txtPartnerName = {sComponentName = "TMP_Text"},
  btnTrace = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Trace"
  },
  btnCancel = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Trace"
  },
  txtPartnerDesc = {sComponentName = "TMP_Text"},
  TMP_Link = {
    sNodeName = "txtPartnerDesc",
    sComponentName = "TMPHyperLink",
    callback = "OnLinkClick_Word"
  },
  btnShortcutClose = {
    sComponentName = "NaviButton",
    callback = "OnBtnClick_ClosePanel"
  },
  btnCloseWordTip = {
    sComponentName = "Button",
    callback = "OnBtnClick_CloseWord"
  },
  imgWordTipBg = {},
  TMPWordDesc = {sComponentName = "TMP_Text"},
  TMPWordTipsTitle = {sComponentName = "TMP_Text"},
  partner_desc = {nCount = 5},
  go_Char = {
    sNodeName = "tc_char_small",
    sComponentName = "Transform"
  },
  go_BadgeItem = {
    sNodeName = "tc_item_small",
    sComponentName = "Transform"
  },
  goPartnerTitle = {
    sComponentName = "RectTransform"
  },
  charDetialRoot = {sComponentName = "Transform"},
  txtBtnTrace = {
    sComponentName = "TMP_Text",
    sLanguageId = "Solider_Trace"
  },
  txtBtnCancel = {sComponentName = "TMP_Text", sLanguageId = "BtnCancel"},
  imgBG = {sNodeName = "----BG----", sComponentName = "Image"}
}
SoldierPartnerTipsCtrl._mapEventConfig = {
  OnSetParnterTipsPosition = "OnEvent_SetParnterTipsPosition",
  SoldierCharTips_ShowBg = "OnEvent_ShowBg"
}
SoldierPartnerTipsCtrl._mapRedDotConfig = {}
local iconPartnerPath = "Icon/SoldierPartner/"
local RootPath = "Icon/SoldierOtherIcon/"
local contentHeight = 882
SoldierPartnerTipsCtrl.minTipHeight = 59.13
SoldierPartnerTipsCtrl.maxTipHeight = 896
local replace_Harvest = "==HARVEST=="

function SoldierPartnerTipsCtrl:Awake()
  local tbParam = self:GetPanelParam()
  if type(tbParam) == "table" then
    self.rtTarget = tbParam[1]
    self.partnerType = tbParam[2]
    self.activityLevel = tbParam[3]
    self.bTrace = tbParam[4]
    self.tbChars = tbParam[5] or nil
    self.bCanCheckCharTips = tbParam[6] ~= false
    self.bShowTrace = tbParam[7] or true
    self.bShowBattleEquipment = tbParam[8] == true
  end
  self._tbCharItemCtrl = {}
end

function SoldierPartnerTipsCtrl:OnEnable()
  self._mapNode.btnCloseWordTip.gameObject:SetActive(false)
  self._mapNode.imgWordTipBg:SetActive(false)
  self._mapNode.btnTrace.gameObject:SetActive(not self.bTrace and self.tbChars == nil and self.bShowTrace)
  self._mapNode.btnCancel.gameObject:SetActive(self.bTrace and self.tbChars == nil and self.bShowTrace)
  if GamepadUIManager.GetInputState() then
    GamepadUIManager.EnableGamepadUI("SoldierPartnerTipsCtrl", self:GetGamepadUINode(), nil, true)
  end
  self:RefreshPanel()
  
  local function wait()
    coroutine.yield(CS.UnityEngine.WaitForEndOfFrame())
    coroutine.yield(CS.UnityEngine.WaitForEndOfFrame())
    if self._mapNode == nil then
      return
    end
    local nContentHeight = self._mapNode.rtDescContent.sizeDelta.y
    if nContentHeight > self.maxTipHeight then
      nContentHeight = self.maxTipHeight
      NovaAPI.SetScrollRectVertical(self._mapNode.ScrollView, true)
    end
    if nContentHeight < self.minTipHeight then
      nContentHeight = self.minTipHeight
      NovaAPI.SetScrollRectVertical(self._mapNode.ScrollView, false)
    end
    self._mapNode.srDesc.sizeDelta = Vector2(self._mapNode.srDesc.sizeDelta.x, nContentHeight)
    nContentHeight = nContentHeight + self._mapNode.goPartnerTitle.sizeDelta.y + 20
    local nTipsBgHeight = nContentHeight + 10
    self._mapNode.imgTipsBg.sizeDelta = Vector2(self._mapNode.imgTipsBg.sizeDelta.x, nTipsBgHeight)
    if nTipsBgHeight < contentHeight then
      local nDiff = contentHeight - nTipsBgHeight
      local rtTargetRect = self.rtTarget:GetComponent("RectTransform")
      local anchoredPos = rtTargetRect.anchoredPosition
      self._tbTargetOriginPos = anchoredPos
      rtTargetRect.anchoredPosition = Vector2(anchoredPos.x, anchoredPos.y + nDiff)
    end
    self:SetTipsPosition(self.rtTarget, self._mapNode.rtContent, self._mapNode.safeAreaRoot)
    if self.bSetTipsPos ~= true then
      self._mapNode.charDetialRoot.position = self._mapNode.imgTipsBg.position
    end
  end
  
  cs_coroutine.start(wait)
end

function SoldierPartnerTipsCtrl:OnDisable()
  if GamepadUIManager.GetInputState() then
    GamepadUIManager.DisableGamepadUI("SoldierPartnerTipsCtrl")
  end
  if self._tbTargetOriginPos ~= nil and not self.rtTarget:IsNull() then
    local rtTargetRect = self.rtTarget:GetComponent("RectTransform")
    rtTargetRect.anchoredPosition = self._tbTargetOriginPos
    self._tbTargetOriginPos = nil
  end
end

function SoldierPartnerTipsCtrl:RefreshPanel()
  self:RefreshTitle()
  self:RefreshLevelItems()
  self:RefreshCharItems()
end

function SoldierPartnerTipsCtrl:RefreshTitle()
  local partnerGroupCfg = CacheTable.GetData("_SoldierPartnerGroup", self.partnerType)
  self:SetPngSprite(self._mapNode.imgPartnerIcon, iconPartnerPath .. partnerGroupCfg.Icon .. "_M")
  local tbAttrData = SoldierAttrData.GetPartnerLevelsByType(self.partnerType)
  local level = math.max(1, self.activityLevel)
  local mapCfg = ConfigTable.GetData("SoldierPartner", tbAttrData[level].nConfigId)
  if mapCfg == nil then
    return
  end
  local sPath = self.activityLevel > 0 and RootPath .. AllEnum.SoldierPartnerLevelIcon[mapCfg.PartnerLevelQuality].bg or RootPath .. AllEnum.SoldierPartnerLevelIcon[GameEnum.PartnerLevelQuality.None].bg
  self:SetPngSprite(self._mapNode.imgPartnerBg, sPath)
  NovaAPI.SetTMPText(self._mapNode.txtPartnerName, partnerGroupCfg.Name)
  local nHarvest = 0
  if PlayerData.SoldierData:GetCurLevelData() ~= nil then
    nHarvest = PlayerData.SoldierData:GetCurLevelData():GetClientHarvestCount()
  end
  local sDesc = UTILS.ParseDesc(partnerGroupCfg)
  sDesc = string.gsub(sDesc, replace_Harvest, nHarvest)
  NovaAPI.SetTMPText(self._mapNode.txtPartnerDesc, sDesc)
end

function SoldierPartnerTipsCtrl:RefreshLevelItems()
  local tbAttrData = SoldierAttrData.GetPartnerLevelsByType(self.partnerType)
  for i = 1, 5 do
    self._mapNode.partner_desc[i].gameObject:SetActive(tbAttrData[i] ~= nil)
    if tbAttrData[i] ~= nil then
      local canvasGroup = self._mapNode.partner_desc[i]:GetComponent("CanvasGroup")
      local imgEffectLv = self._mapNode.partner_desc[i].transform:Find("imgEffectLv"):GetComponent("Image")
      local txtEffectDesc = self._mapNode.partner_desc[i].transform:Find("txtEffectDesc"):GetComponent("TMP_Text")
      local txt_level = self._mapNode.partner_desc[i].transform:Find("imgEffectLv/txt_level"):GetComponent("TMP_Text")
      local mapCfg = ConfigTable.GetData("SoldierPartner", tbAttrData[i].nConfigId)
      if mapCfg == nil then
        return
      end
      self:SetPngSprite(imgEffectLv, RootPath .. AllEnum.SoldierPartnerLevelIcon[mapCfg.PartnerLevelQuality].levelIcon)
      NovaAPI.SetTMPText(txtEffectDesc, mapCfg.Desc)
      NovaAPI.SetTMPText(txt_level, mapCfg.Num)
      NovaAPI.SetCanvasGroupAlpha(canvasGroup, i == self.activityLevel and 1 or 0.5)
    end
  end
end

function SoldierPartnerTipsCtrl:RefreshCharItems()
  self._mapNode.go_Char.gameObject:SetActive(false)
  self._mapNode.go_BadgeItem.gameObject:SetActive(false)
  local partnerGroupCfg = CacheTable.GetData("_SoldierPartnerGroup", self.partnerType)
  if partnerGroupCfg == nil then
    return
  end
  local tbEntries = {}
  for _, nId in ipairs(partnerGroupCfg.ChessCharacterIds) do
    table.insert(tbEntries, {nId = nId})
  end
  table.sort(tbEntries, function(a, b)
    local charCfgA = ConfigTable.GetData("SoldierCharacter", a.nId)
    local charCfgB = ConfigTable.GetData("SoldierCharacter", b.nId)
    if charCfgA.Rarity ~= charCfgB.Rarity then
      return charCfgA.Rarity > charCfgB.Rarity
    end
    return a.nId < b.nId
  end)
  local nBadgeTid = self:_CollectAffinityBadgeEntries(tbEntries)
  for i = 1, #tbEntries do
    local itemCtrl = self._tbCharItemCtrl[i]
    if itemCtrl == nil then
      local goItem = instantiate(self._mapNode.go_Char, self._mapNode.goCharItem)
      itemCtrl = self:BindCtrlByNode(goItem, "Game.UI.Soldier.Template.Character.SoldierCharItemCtrl")
      self._tbCharItemCtrl[i] = itemCtrl
    end
    self:RefreshCharInfo(itemCtrl, tbEntries[i])
    itemCtrl.gameObject.gameObject:SetActive(true)
  end
  for i = #tbEntries + 1, #self._tbCharItemCtrl do
    self._tbCharItemCtrl[i].gameObject.gameObject:SetActive(false)
  end
  self:_RefreshBadgeIcon(nBadgeTid)
end

function SoldierPartnerTipsCtrl:_CollectAffinityBadgeEntries(tbEntries)
  local function IsMatchingBadge(cfg)
    return cfg ~= nil and cfg.EquipType == GameEnum.SoldierEquipType.AffinityBadge and cfg.PartnerType == self.partnerType
  end
  
  local curLevelData = PlayerData.SoldierData:GetCurLevelData()
  local bEquipUnlock
  if curLevelData ~= nil then
    bEquipUnlock = curLevelData:CheckEquipmentUnlock()
  else
    bEquipUnlock = PlayerData.SoldierData:CheckEquipSystemUnlock()
  end
  if not bEquipUnlock then
    return nil
  end
  local bAnyAttached = false
  local tbDeployChess, tbWaitingChess
  if curLevelData ~= nil then
    tbDeployChess, tbWaitingChess = curLevelData:GetDeploy()
  else
    tbDeployChess = self.tbChars
    tbWaitingChess = {}
  end
  
  local function ScanAttached(tbChessList, bDeployed)
    for _, chess in ipairs(tbChessList or {}) do
      if chess.nId and chess.nId ~= 0 and chess.tbEquips then
        for _, equip in ipairs(chess.tbEquips) do
          if IsMatchingBadge(ConfigTable.GetData("SoldierEquipment", equip.nTid)) then
            table.insert(tbEntries, {
              nId = chess.nId,
              nStar = chess.nStar,
              nUid = chess.nUid,
              bBadge = true,
              nEquipTid = equip.nTid,
              bInBattle = bDeployed,
              bInWaiting = not bDeployed
            })
            bAnyAttached = true
            break
          end
        end
      end
    end
  end
  
  ScanAttached(tbDeployChess, true)
  ScanAttached(tbWaitingChess, false)
  if bAnyAttached then
    return nil
  end
  return CacheTable.GetData("_SoldierAffinityBadgeTid", self.partnerType)
end

function SoldierPartnerTipsCtrl:_RefreshBadgeIcon(nEquipTid)
  local bShow = nEquipTid ~= nil
  if self._badgeItemCtrl == nil then
    if not bShow then
      return
    end
    local goItem = instantiate(self._mapNode.go_BadgeItem, self._mapNode.goCharItem)
    self._badgeItemCtrl = self:BindCtrlByNode(goItem, "Game.UI.Soldier.Template.SoldierItemGridCtrl")
  end
  self._badgeItemCtrl.gameObject.gameObject:SetActive(bShow)
  if bShow then
    self._badgeItemCtrl:SetEquipItem(nEquipTid, nil, function()
      EventManager.Hit(EventId.OpenPanel, PanelId.SoldierEquipmentTips, self._badgeItemCtrl.gameObject.transform, nEquipTid, 0, nil)
    end)
  end
end

function SoldierPartnerTipsCtrl:RefreshCharInfo(itemCtrl, entry)
  local charId = entry.nId
  local bInBattle, bInWaiting, nStar, nChessUid
  if entry.bBadge then
    bInBattle = entry.bInBattle
    bInWaiting = entry.bInWaiting
    nStar = entry.nStar or 0
    nChessUid = entry.nUid
  else
    bInBattle = false
    bInWaiting = false
    nStar = 0
    local tbDeployChess = {}
    local tbWaitingChess = {}
    if self.tbChars == nil or 0 >= #self.tbChars then
      local curLevelData = PlayerData.SoldierData:GetCurLevelData()
      if curLevelData ~= nil then
        tbDeployChess, tbWaitingChess = curLevelData:GetDeploy()
      end
    else
      tbDeployChess = self.tbChars
    end
    for _, char in ipairs(tbDeployChess) do
      if char.nId == charId then
        bInBattle = true
        nStar = math.max(nStar, char.nStar)
        nChessUid = char.nUid
        break
      end
    end
    for _, char in ipairs(tbWaitingChess) do
      if char.nId == charId then
        bInWaiting = true
        nStar = math.max(nStar, char.nStar)
        break
      end
    end
  end
  itemCtrl:SetItemData(charId)
  if entry.bBadge then
    itemCtrl:SetItemState(bInBattle, false)
  else
    itemCtrl:SetItemState(bInBattle, not bInWaiting and not bInBattle)
  end
  itemCtrl:SetCharLevel(nStar)
  itemCtrl:SetEquipBadge(entry.nEquipTid)
  if self.bCanCheckCharTips then
    itemCtrl:SetCharItemBtnFunc(function()
      local chessData = {
        nPositionType = self.partnerType,
        nId = charId,
        nStar = math.max(nStar, 1)
      }
      local tbEquipment
      if bInBattle and nChessUid ~= nil then
        local curLevelData = PlayerData.SoldierData:GetCurLevelData()
        if curLevelData ~= nil then
          if self.bShowBattleEquipment then
            chessData.nBattleChessUid = nChessUid
            tbEquipment = curLevelData:GetBattleChessEquips(nChessUid)
          end
          if tbEquipment == nil then
            tbEquipment = curLevelData:GetChessEquipTipsList(nChessUid)
          end
        end
      end
      EventManager.Hit(EventId.OpenPanel, PanelId.SoldierCharCardTips, self._mapNode.charDetialRoot, chessData, {}, {}, {}, false, tbEquipment)
      EventManager.Hit("OnSetTipsPosition", self.skillTipsPos, self.potentialTipsPos, self.partnerTipsPos, self.equipListPos)
    end)
  end
end

function SoldierPartnerTipsCtrl:OnBtnClick_ClosePanel()
  local guide = PlayerData.Guide
  if (guide:CheckInGuideGroup(505) or guide:CheckInGuideGroup(508)) and CS.InputManager.Instance:GetKeyDown(CS.UnityEngine.InputSystem.Key.Escape) then
    return
  end
  EventManager.Hit(EventId.ClosePanel, PanelId.SoldierPartnerTips)
end

function SoldierPartnerTipsCtrl:OnBtnClick_Trace()
  local function callback()
    self.bTrace = not self.bTrace
    
    self._mapNode.btnTrace.gameObject:SetActive(not self.bTrace)
    self._mapNode.btnCancel.gameObject:SetActive(self.bTrace)
  end
  
  local curLevelData = PlayerData.SoldierData:GetCurLevelData()
  if curLevelData ~= nil then
    curLevelData:SetPartnerTrace(self.partnerType, not self.bTrace, callback)
  end
end

function SoldierPartnerTipsCtrl:OnBtnClick_CloseWord(btn)
  self._mapNode.btnCloseWordTip.gameObject:SetActive(false)
  self._mapNode.imgWordTipBg:SetActive(false)
end

function SoldierPartnerTipsCtrl:OnLinkClick_Word(link, sWordId)
  UTILS.ClickWordLink(link, sWordId)
end

function SoldierPartnerTipsCtrl:OnEvent_ShowBg()
  self._mapNode.imgBG.enabled = true
end

function SoldierPartnerTipsCtrl:OnEvent_SetParnterTipsPosition(charTipsPos, skillTipsPos, pontentialTipsPos, partnerTipsPos, equipListPos)
  self.bSetTipsPos = true
  if charTipsPos ~= nil and self._mapNode.charDetialRoot ~= nil then
    self._mapNode.charDetialRoot.position = charTipsPos
  end
  if skillTipsPos ~= nil then
    self.skillTipsPos = skillTipsPos
  end
  if pontentialTipsPos ~= nil then
    self.potentialTipsPos = pontentialTipsPos
  end
  if partnerTipsPos ~= nil then
    self.partnerTipsPos = partnerTipsPos
  end
  if equipListPos ~= nil then
    self.equipListPos = equipListPos
  end
end

return SoldierPartnerTipsCtrl
