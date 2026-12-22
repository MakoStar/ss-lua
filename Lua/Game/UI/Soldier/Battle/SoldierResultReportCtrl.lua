local SoldierResultReportCtrl = class("SoldierResultReportCtrl", BaseCtrl)
local sBossSkillIconRoot = "UI/Soldier/SpriteAtlas/Common/"
local SoldierAttrData = require("GameCore.Data.DataClass.Soldier.SoldierAttrData")
SoldierResultReportCtrl._mapNodeConfig = {
  imgEnding = {},
  txtEnding = {sComponentName = "TMP_Text"},
  imgCharHead = {sComponentName = "Image"},
  txtCharName = {sComponentName = "TMP_Text"},
  goPersonality = {nCount = 3},
  txtPersonality1 = {
    sComponentName = "TMP_Text",
    sLanguageId = "Personality_Instinct"
  },
  txtPersonality2 = {
    sComponentName = "TMP_Text",
    sLanguageId = "Personality_Analyze"
  },
  txtPersonality3 = {
    sComponentName = "TMP_Text",
    sLanguageId = "Personality_Chaos"
  },
  imgPersonalityPercent = {nCount = 3, sComponentName = "Image"},
  txtSkillTitle = {sComponentName = "TMP_Text"},
  btnSkillItem = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_SkillItem"
  },
  imgSkill = {sComponentName = "Image"},
  txtSkillName = {sComponentName = "TMP_Text"},
  imgSkillInitiative = {sComponentName = "Image"},
  txtSkillInitiative = {
    sComponentName = "TMP_Text",
    sLanguageId = "Soldier_BossSkill_Active"
  },
  imgSkillPassive = {sComponentName = "Image"},
  txtSkillPassive = {
    sComponentName = "TMP_Text",
    sLanguageId = "Soldier_BossSkill_Passive"
  },
  txtKeyGrade = {sComponentName = "TMP_Text"},
  txtGradeChallenge = {sComponentName = "TMP_Text"},
  txtScore = {sComponentName = "TMP_Text"},
  txtRational = {
    sComponentName = "TMP_Text",
    sLanguageId = "Soldier_Rational_Text"
  },
  txtHp = {sComponentName = "TMP_Text"},
  txtEconomy = {
    sComponentName = "TMP_Text",
    sLanguageId = "Soldier_Economy_Text"
  },
  txtCoin = {sComponentName = "TMP_Text"},
  goCharItem = {},
  goCharList = {nCount = 2, sComponentName = "Transform"},
  txtCharTitle = {
    sComponentName = "TMP_Text",
    sLanguageId = "Soldier_Battle_Export_Char_List_Title"
  },
  txtPartnerTitle = {
    sComponentName = "TMP_Text",
    sLanguageId = "Soldier_Battle_Export_Partner_Title"
  },
  goPartnerList = {sComponentName = "Transform"},
  goPartnerItem = {sComponentName = "Transform"},
  txtCardTitle = {
    sComponentName = "TMP_Text",
    sLanguageId = "Soldier_Battle_Export_BuffCard_Title"
  },
  goStrategyCardList = {sComponentName = "Transform"},
  btnStrategyCardItem = {sComponentName = "Transform"},
  NumRoot = {},
  imgDamageEmpty = {},
  txtEmptyTitle = {
    sComponentName = "TMP_Text",
    sLanguageId = "Soldier_Battle_Export_Empty_Char_Title"
  },
  svDamageReport = {sComponentName = "ScrollRect"},
  txtDamageTitle = {
    sComponentName = "TMP_Text",
    sLanguageId = "Soldier_Battle_Export_Damage_Title"
  },
  soldierDamageReportItem = {sComponentName = "Transform"},
  goSoldierItemRoot = {sComponentName = "Transform"},
  charDetialRoot = {sComponentName = "Transform"},
  parnterDetialRoot = {sComponentName = "Transform"}
}
SoldierResultReportCtrl._mapEventConfig = {}
SoldierResultReportCtrl._mapRedDotConfig = {}
local iconPath = "Icon/SoldierOtherIcon/"
local iconCardPath = "Icon/SoldierBuffCard/"
local iconPartnerPath = "Icon/SoldierPartner/"

function SoldierResultReportCtrl:Awake()
  self.tbMainCtrl = {}
  self.tbSubCtrl = {}
  self.tbSoldierGridCtrl = {}
  self.tabPartnerBtn = {}
  self.tabStrategyCard = {}
end

function SoldierResultReportCtrl:OnEnable()
end

function SoldierResultReportCtrl:OnDisable()
end

function SoldierResultReportCtrl:OnDestroy()
  for k, ctrl in pairs(self.tbMainCtrl) do
    self:UnbindCtrlByNode(ctrl)
    self.tbMainCtrl[k] = nil
  end
  self.tbMainCtrl = {}
  for k, ctrl in pairs(self.tbSubCtrl) do
    self:UnbindCtrlByNode(ctrl)
    self.tbSubCtrl[k] = nil
  end
  self.tbSubCtrl = {}
  for k, ctrl in pairs(self.tbSoldierGridCtrl) do
    self:UnbindCtrlByNode(ctrl)
    self.tbSoldierGridCtrl[k] = nil
  end
  self.tbSoldierGridCtrl = {}
  if self.tabPartnerBtn then
    for _, v in pairs(self.tabPartnerBtn) do
      v.onClick:RemoveAllListeners()
    end
    self.tabPartnerBtn = nil
  end
  if self.tabStrategyCard then
    for _, v in pairs(self.tabStrategyCard) do
      v.onClick:RemoveAllListeners()
    end
    self.tabStrategyCard = nil
  end
end

function SoldierResultReportCtrl:SetData(mapData)
  mapData = mapData or {}
  self.tbChess = mapData.tbChess or {}
  self.mapSpecialItems = mapData.mapSpecialItems or {}
  self.tbServerBuff = mapData.tbServerBuff or {}
  self.tbServerPartner = mapData.tbServerPartner
  self.tbDamage = mapData.tbDamage or {}
  self.nBossTemplateId = mapData.nBossTemplateId or 0
  self.nHp = mapData.nHp or 0
  self.tbCard = mapData.tbCard or {}
  self.nGradeChallengeId = mapData.nGradeChallengeId or 0
  self.tbSettle = mapData.tbSettle or {}
  self.tbPartnerDamage = mapData.tbPartnerDamage or {}
  self.tbPassiveDamage = mapData.tbPassiveDamage or {}
  self.tbItemDamage = mapData.tbItemDamage or {}
  self.tbSummonDamage = mapData.tbSummonDamage or {}
  self:RefreshBossTemplate()
  self:RefreshTitle()
  self:RefreshCharList()
  self:RefreshCardList()
  self:RefreshDamage()
  self:RefreshEnding()
end

function SoldierResultReportCtrl:RefreshBossTemplate()
  if self.nBossTemplateId == 0 then
    return
  end
  local mapCfg = ConfigTable.GetData("SoldierBossTemplate", self.nBossTemplateId)
  if mapCfg == nil then
    return
  end
  NovaAPI.SetTMPText(self._mapNode.txtCharName, mapCfg.Name or "")
  self:SetPngSprite(self._mapNode.imgCharHead, mapCfg.SoldierPlayerHead)
  self:SetPngSprite(self._mapNode.imgSkill, mapCfg.SoldierRoleSkillIcon)
  NovaAPI.SetTMPText(self._mapNode.txtSkillTitle, mapCfg.Title or "")
  NovaAPI.SetTMPText(self._mapNode.txtSkillName, mapCfg.Name or "")
  local nSkillType = mapCfg.SoldierRoleSkillType
  local skillTypes = GameEnum.SoldierRoleSkillType
  local bPassive = nSkillType == skillTypes.SoldierRoleSkillType_1 or nSkillType == skillTypes.SoldierRoleSkillType_3
  local bInitiative = nSkillType == skillTypes.SoldierRoleSkillType_2 or nSkillType == skillTypes.SoldierRoleSkillType_4
  local showCfg = AllEnum.SoldierBossSkillType[nSkillType]
  if showCfg ~= nil then
    local imgBackground = bPassive and self._mapNode.imgSkillPassive or self._mapNode.imgSkillInitiative
    self:SetPngSprite(imgBackground, sBossSkillIconRoot .. showCfg.sIcon)
  end
  self._mapNode.imgSkillPassive.gameObject:SetActive(bPassive)
  self._mapNode.imgSkillInitiative.gameObject:SetActive(bInitiative)
  for i = 1, 3 do
    local nType = 0
    if i == 1 then
      nType = mapCfg.Personality_Intuition
    elseif i == 2 then
      nType = mapCfg.Personality_Analysis
    elseif i == 3 then
      nType = mapCfg.Personality_Chaos
    end
    local mapGradeCfg = ConfigTable.GetData("SoldierBossPersonalityGrade", nType)
    if mapGradeCfg ~= nil then
      self:SetPngSprite(self._mapNode.imgPersonalityPercent[i], mapGradeCfg.Icon)
    end
  end
end

function SoldierResultReportCtrl:RefreshTitle()
  NovaAPI.SetTMPText(self._mapNode.txtHp, tostring(self.nHp))
  local nCoin = 0
  if self.tbSettle ~= nil then
    nCoin = self.tbSettle.nTotalCoinQty
  end
  NovaAPI.SetTMPText(self._mapNode.txtCoin, self:ThousandsNumber(nCoin))
  local mapChallengeCfg = ConfigTable.GetData("SoldierGradeChallenge", self.nGradeChallengeId)
  if mapChallengeCfg ~= nil then
    NovaAPI.SetTMPText(self._mapNode.txtGradeChallenge, mapChallengeCfg.Name or "")
    local mapKeyGradeCfg = ConfigTable.GetData("SoldierKeyGrade", mapChallengeCfg.KeyGradeId)
    if mapKeyGradeCfg ~= nil then
      NovaAPI.SetTMPText(self._mapNode.txtKeyGrade, mapKeyGradeCfg.Name or "")
    end
  end
  local nPassedNode = self.tbSettle.nPassedNode or 0
  local nRemainingHp = self.tbSettle.nRemainingHp or 0
  local nCheckStageDps = self.tbSettle.nCheckStageDps or 0
  local nCheckStageTime = self.tbSettle.nCheckStageTime or 0
  local nChessTotalCost = self.tbSettle.nChessTotalCost or 0
  local nTotalScore = nPassedNode + nRemainingHp + nCheckStageDps + nCheckStageTime + nChessTotalCost
  NovaAPI.SetTMPText(self._mapNode.txtScore, nTotalScore)
end

function SoldierResultReportCtrl:RefreshCharList()
  self._mapNode.goCharItem:SetActive(false)
  local tabMain, tabSub = {}, {}
  for _, v in ipairs(self.tbChess) do
    if v.nPositionType == GameEnum.SoldierPositionType.FightPosition then
      tabMain[v.nIndex] = v
    elseif v.nPositionType == GameEnum.SoldierPositionType.SupportPosition then
      tabSub[v.nIndex] = v
    end
  end
  local tbActivePartner, tbPartner = SoldierAttrData.CalcActivePartners(self.tbChess, nil, self.tbServerPartner)
  self.tbActivePartner = tbActivePartner
  self.tbPartner = tbPartner
  for _, v in pairs(tabMain) do
    local goChar = instantiate(self._mapNode.goCharItem, self._mapNode.goCharList[1])
    goChar:SetActive(true)
    if not self.tbMainCtrl[v.nIndex] then
      local ctrl = self:BindCtrlByNode(goChar, "Game.UI.Soldier.Template.Character.SoldierCharCardItemCtrl")
      self.tbMainCtrl[v.nIndex] = ctrl
      if v.nId > 0 then
        ctrl:SetItemData(v.nId, GameEnum.SoldierPositionType.FightPosition)
        ctrl:SetEquip(v.tbEquips)
        ctrl:SetStar(v.nStar)
        ctrl:SetAttribute(v.nIndex)
        ctrl:SetClickCallback(_, function()
          local chessData = {
            nPositionType = GameEnum.SoldierPositionType.FightPosition,
            nId = v.nId,
            nStar = math.max(v.nStar, 1),
            tbEquips = v.tbEquips
          }
          self:OnClickCharItem(chessData)
        end)
      else
        ctrl:SetItemData(nil)
      end
    end
  end
  for _, v in pairs(tabSub) do
    local goChar = instantiate(self._mapNode.goCharItem, self._mapNode.goCharList[2])
    goChar:SetActive(true)
    if not self.tbSubCtrl[v.nIndex] then
      local ctrl = self:BindCtrlByNode(goChar, "Game.UI.Soldier.Template.Character.SoldierCharCardItemCtrl")
      self.tbSubCtrl[v.nIndex] = ctrl
      if 0 < v.nId then
        ctrl:SetItemData(v.nId, GameEnum.SoldierPositionType.SupportPosition)
        ctrl:SetEquip(v.tbEquips)
        ctrl:SetStar(v.nStar)
        ctrl:SetAttribute(0)
        ctrl:SetClickCallback(_, function()
          local chessData = {
            nPositionType = GameEnum.SoldierPositionType.SupportPosition,
            nId = v.nId,
            nStar = math.max(v.nStar, 1),
            tbEquips = v.tbEquips
          }
          self:OnClickCharItem(chessData)
        end)
      else
        ctrl:SetItemData(nil)
      end
    end
  end
  if tbPartner == nil then
    return
  end
  self._mapNode.goPartnerItem.gameObject:SetActive(false)
  self:RefreshPartnerList(tbPartner)
end

function SoldierResultReportCtrl:RefreshPartnerList(tbPartner)
  for _, v in ipairs(tbPartner) do
    local mapPartnerGroupCfg = CacheTable.GetData("_SoldierPartnerGroup", v.nType)
    if mapPartnerGroupCfg ~= nil then
      local cfgList = CacheTable.GetData("_SoldierPartner", v.nType)
      if cfgList == nil then
        return
      end
      local partnerCfg = cfgList[v.nActiveLevel] or cfgList[1]
      local goU = instantiate(self._mapNode.goPartnerItem, self._mapNode.goPartnerList)
      goU.gameObject:SetActive(true)
      local imgPartner = goU:Find("imgPartner"):GetComponent("Image")
      local imgPartnerIcon = goU:Find("imgPartnerIcon"):GetComponent("Image")
      local txtPartnerCount = goU:Find("txtPartnerCount"):GetComponent("TMP_Text")
      if v.nActiveLevel == 0 then
        self:SetPngSprite(imgPartner, iconPath .. AllEnum.SoldierPartnerLevelIcon[GameEnum.PartnerLevelQuality.None].bg)
      else
        self:SetPngSprite(imgPartner, iconPath .. AllEnum.SoldierPartnerLevelIcon[partnerCfg.PartnerLevelQuality].bg)
      end
      self:SetPngSprite(imgPartnerIcon, iconPartnerPath .. mapPartnerGroupCfg.Icon .. AllEnum.SoldierChessIconSurfix.M)
      NovaAPI.SetTMPText(txtPartnerCount, tostring(v.nCurNum or 0))
      
      local function clickCb()
        EventManager.Hit(EventId.OpenPanel, PanelId.SoldierPartnerTips, self._mapNode.parnterDetialRoot, v.nType, v.nActiveLevel, false, self.tbChess, true, false)
        local trRoot = self._mapNode.parnterDetialRoot
        local trEquip = trRoot:Find("recEquipListRoot")
        EventManager.Hit("OnSetParnterTipsPosition", trRoot:GetChild(0).position, trRoot:GetChild(1).position, trRoot:GetChild(2).position, nil, trEquip ~= nil and trEquip.position or nil)
        EventManager.Hit("SoldierCharTips_ShowBg")
      end
      
      local btn = imgPartner.gameObject:GetComponent("UIButton")
      btn.onClick:RemoveAllListeners()
      btn.onClick:AddListener(clickCb)
      table.insert(self.tabPartnerBtn, btn)
    end
  end
end

function SoldierResultReportCtrl:OnClickCharItem(chessData)
  EventManager.Hit(EventId.OpenPanel, PanelId.SoldierCharCardTips, self._mapNode.charDetialRoot, chessData, self.tbChess, self.tbActivePartner, {}, false, chessData.tbEquips or {}, self.mapSpecialItems, self.tbServerBuff)
  local trRoot = self._mapNode.charDetialRoot
  local trEquip = trRoot:Find("equipRoot")
  EventManager.Hit("OnSetTipsPosition", trRoot:GetChild(0).position, trRoot:GetChild(1).position, trRoot:GetChild(2).position, trEquip ~= nil and trEquip.position or nil)
  EventManager.Hit("SoldierCharTips_ShowBg")
end

function SoldierResultReportCtrl:RefreshCardList()
  self._mapNode.btnStrategyCardItem.gameObject:SetActive(false)
  if self.tbCard == nil then
    return
  end
  for _, v in ipairs(self.tbCard) do
    local goStrategy = instantiate(self._mapNode.btnStrategyCardItem, self._mapNode.goStrategyCardList)
    goStrategy.gameObject:SetActive(true)
    local cardBg = goStrategy:Find("AnimRoot/imgCardStrategy"):GetComponent("Image")
    local cardIcon = goStrategy:Find("AnimRoot/imgCardIconStrategy"):GetComponent("Image")
    local SoldierStrategyCardCfg = ConfigTable.GetData("SoldierStrategyCard", v.nId)
    if SoldierStrategyCardCfg ~= nil then
      local cardBgPath = iconPath .. AllEnum.SoldierStrategyCardRarityIcon[SoldierStrategyCardCfg.Rarity] .. AllEnum.SoldierChessIconSurfix.S
      self:SetPngSprite(cardBg, cardBgPath)
      self:SetPngSprite(cardIcon, iconCardPath .. SoldierStrategyCardCfg.Icon)
    end
    
    local function clickCb()
      EventManager.Hit(EventId.OpenPanel, PanelId.SoldierCardTips, v.nId)
    end
    
    local btn = goStrategy:GetComponent("UIButton")
    btn.onClick:RemoveAllListeners()
    btn.onClick:AddListener(clickCb)
    table.insert(self.tabStrategyCard, btn)
  end
end

function SoldierResultReportCtrl:RefreshDamage()
  local tbSorted = {}
  local maxDamage = 0
  for id, v in pairs(self.tbDamage or {}) do
    local n = v.nDamage or 0
    table.insert(tbSorted, {
      nType = 1,
      id = id,
      data = v,
      nDamage = n
    })
    if maxDamage < n then
      maxDamage = n
    end
  end
  
  local function collect(bucket, nType)
    if bucket == nil then
      return
    end
    for id, n in pairs(bucket) do
      n = n or 0
      table.insert(tbSorted, {
        nType = nType,
        id = id,
        data = {nDamage = n},
        nDamage = n
      })
      if n > maxDamage then
        maxDamage = n
      end
    end
  end
  
  collect(self.tbPartnerDamage, 2)
  collect(self.tbPassiveDamage, 3)
  collect(self.tbItemDamage, 4)
  collect(self.tbSummonDamage, 99)
  for key, ctrl in pairs(self.tbSoldierGridCtrl) do
    self:UnbindCtrlByNode(ctrl)
    self.tbSoldierGridCtrl[key] = nil
  end
  local trList = self._mapNode.goSoldierItemRoot
  for i = trList.childCount - 1, 0, -1 do
    local goItem = trList:GetChild(i).gameObject
    goItem:SetActive(false)
    destroy(goItem)
  end
  local bHasDamage = 0 < #tbSorted
  self._mapNode.NumRoot.gameObject:SetActive(true)
  self._mapNode.imgDamageEmpty.gameObject:SetActive(not bHasDamage)
  self._mapNode.svDamageReport.gameObject:SetActive(bHasDamage)
  self._mapNode.soldierDamageReportItem.gameObject:SetActive(false)
  if not bHasDamage then
    return
  end
  table.sort(tbSorted, function(a, b)
    if a.nDamage == b.nDamage then
      if a.nType == b.nType then
        return tostring(a.id) < tostring(b.id)
      end
      return a.nType < b.nType
    end
    return a.nDamage > b.nDamage
  end)
  for _, item in ipairs(tbSorted) do
    self:SetSoldierDamageItem(item.nType, item.id, item.data, maxDamage)
  end
end

function SoldierResultReportCtrl:RefreshEnding()
  local nEndingId = self.tbSettle.nEndingId
  if nEndingId == nil or nEndingId == 0 then
    self._mapNode.imgEnding.gameObject:SetActive(false)
    return
  end
  local mapCfg = ConfigTable.GetData("SoldierEndingPlan", nEndingId)
  if mapCfg ~= nil then
    NovaAPI.SetTMPText(self._mapNode.txtEnding, orderedFormat(ConfigTable.GetUIText("Soldier_Battle_Ending_Title"), mapCfg.EndingTitle))
  end
end

function SoldierResultReportCtrl:SetSoldierDamageItem(nType, id, damageData, maxDamage)
  local goR = instantiate(self._mapNode.soldierDamageReportItem, self._mapNode.goSoldierItemRoot)
  goR.gameObject:SetActive(true)
  local imgNumLine = goR:Find("imgNumLine"):GetComponent("RectTransform")
  local txDamageCount = goR:Find("imgNumLine/goNumLayout/txDamageCount"):GetComponent("TMP_Text")
  local trCharSmall = goR:Find("tc_char_small")
  local trItemSmall = goR:Find("tc_item_small")
  local trPartnerFold = goR:Find("goPartnerItemFold")
  local trDemonFold = goR:Find("goDemonKingItemFold")
  if trCharSmall then
    trCharSmall.gameObject:SetActive(false)
  end
  if trItemSmall then
    trItemSmall.gameObject:SetActive(false)
  end
  if trPartnerFold then
    trPartnerFold.gameObject:SetActive(false)
  end
  if trDemonFold then
    trDemonFold.gameObject:SetActive(false)
  end
  local sCtrlKey = tostring(nType) .. "_" .. tostring(id)
  if nType == 1 or nType == 99 then
    if trCharSmall then
      local nDataId = damageData.nId or id
      local cData = ConfigTable.GetData("SoldierCharacter", nDataId)
      local cSkin = ConfigTable.GetData("SoldierSkin", nDataId)
      if cData then
        trCharSmall.gameObject:SetActive(true)
        local ctrl = self:BindCtrlByNode(trCharSmall.gameObject, "Game.UI.Soldier.Template.SoldierCharGridCtrl")
        local sSkinIcon = ""
        if cSkin then
          sSkinIcon = nType == 99 and cSkin.Icon or cSkin.Icon .. AllEnum.SoldierChessIconSurfix.S
        end
        local nStar = nType == 99 and 1 or damageData.nStar or 1
        ctrl:SetItem(cData.Rarity, 0, sSkinIcon, nStar)
        self.tbSoldierGridCtrl[sCtrlKey] = ctrl
        local trGearLayout = trCharSmall:Find("AnimRoot/goGearLayout")
        if trGearLayout then
          local tbEquips = nType == 1 and damageData.tbEquips or nil
          local bHasEquip = false
          for i = 1, 3 do
            local goEquip = trGearLayout:Find("charEquipmentItem" .. i).gameObject
            local equipCtrl = self:BindCtrlByNode(goEquip, "Game.UI.Soldier.Battle.SoldierDamageEquipGridCtrl")
            equipCtrl:SetItem(tbEquips and tbEquips[i])
            bHasEquip = bHasEquip or goEquip.activeSelf
            self.tbSoldierGridCtrl[goEquip:GetInstanceID()] = equipCtrl
          end
          trGearLayout.gameObject:SetActive(bHasEquip)
        end
      end
    end
  elseif nType == 4 then
    if trItemSmall then
      trItemSmall.gameObject:SetActive(true)
      local ctrl = self:BindCtrlByNode(trItemSmall.gameObject, "Game.UI.Soldier.Template.SoldierItemGridCtrl")
      if ctrl and ctrl.SetEquipItem then
        ctrl:SetEquipItem(id, nil, nil)
      end
      self.tbSoldierGridCtrl[sCtrlKey] = ctrl
    end
  elseif nType == 2 then
    if trPartnerFold then
      trPartnerFold.gameObject:SetActive(true)
      local cfgGroup = CacheTable.GetData("_SoldierPartnerGroup", id)
      if cfgGroup then
        local trIcon = trPartnerFold:Find("imgPartnerIcon")
        if trIcon then
          self:SetPngSprite(trIcon:GetComponent("Image"), iconPartnerPath .. cfgGroup.Icon .. AllEnum.SoldierChessIconSurfix.M)
        end
      end
      local pCur
      if self.tbPartner then
        for _, p in ipairs(self.tbPartner) do
          if p.nType == id then
            pCur = p
            break
          end
        end
      end
      local trQty = trPartnerFold:Find("imgPartner")
      if trQty then
        local sBgPath
        local cfgList = CacheTable.GetData("_SoldierPartner", id)
        if pCur and pCur.nActiveLevel and 0 < pCur.nActiveLevel and cfgList then
          local partnerCfg = cfgList[pCur.nActiveLevel] or cfgList[1]
          if partnerCfg then
            sBgPath = iconPath .. AllEnum.SoldierPartnerLevelIcon[partnerCfg.PartnerLevelQuality].bg
          end
        else
          sBgPath = iconPath .. AllEnum.SoldierPartnerLevelIcon[GameEnum.PartnerLevelQuality.None].bg
        end
        if sBgPath then
          self:SetPngSprite(trQty:GetComponent("Image"), sBgPath)
        end
      end
      if pCur then
        local trCount = trPartnerFold:Find("txtPartner")
        if trCount then
          NovaAPI.SetTMPText(trCount:GetComponent("TMP_Text"), tostring(pCur.nCurNum or 0))
        end
      end
    end
  elseif nType == 3 and trDemonFold then
    trDemonFold.gameObject:SetActive(true)
    local cfg = ConfigTable.GetData("SoldierBossTemplate", id)
    if cfg and cfg.Icon then
      local trIcon = trDemonFold:Find("iconMask/img_icon") or trDemonFold:Find("imgDemonKing")
      if trIcon then
        self:SetPngSprite(trIcon:GetComponent("Image"), cfg.Icon)
      end
    end
  end
  local ratio = 0
  if maxDamage and 0 < maxDamage then
    ratio = damageData.nDamage / maxDamage
  end
  imgNumLine.sizeDelta = Vector2(20, 76 * ratio)
  NovaAPI.SetTMPText(txDamageCount, damageData.nDamage)
end

function SoldierResultReportCtrl:OnBtnClick_SkillItem(btn)
  if self.nBossTemplateId ~= 0 then
    local mapData = {
      nSkillId = self.nBossTemplateId,
      bSoldier = true
    }
    EventManager.Hit(EventId.OpenPanel, PanelId.SkillTips, btn.transform, mapData)
  end
end

function SoldierResultReportCtrl:OnBtnClick_Confirm()
end

return SoldierResultReportCtrl
