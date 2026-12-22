local SoldierRecommendDetailCtrl = class("SoldierRecommendDetailCtrl", BaseCtrl)
local sBossSkillIconRoot = "UI/Soldier/SpriteAtlas/Common/"
local iconPath = "Icon/SoldierBuffCard/"
local iconPath2 = "Icon/SoldierOtherIcon/"
SoldierRecommendDetailCtrl._mapNodeConfig = {
  Topbar = {
    sNodeName = "TopBarPanel",
    sCtrlName = "Game.UI.TopBarEx.TopBarCtrl"
  },
  btnHome = {},
  img_Use = {},
  txt_Use = {
    sComponentName = "TMP_Text",
    sLanguageId = "Soldier_Recommend_Use"
  },
  MainChar = {
    sNodeName = "goMain",
    nCount = 3,
    sCtrlName = "Game.UI.Soldier.Recommend.SoldierRecommendCharItemCtrl"
  },
  sv_backChar = {
    sComponentName = "LoopScrollView"
  },
  txt_title = {sComponentName = "TMP_Text"},
  txt_buildTitle = {
    sComponentName = "TMP_Text",
    sLanguageId = "Soldier_Recommend_BuildTitle"
  },
  txt_skillTitle = {
    sComponentName = "TMP_Text",
    sLanguageId = "Soldier_RecommendDetail_Tips"
  },
  txt_desc = {sComponentName = "TMP_Text"},
  txt_UseBuff = {
    sComponentName = "TMP_Text",
    sLanguageId = "Soldier_Handbook_StrategyCard"
  },
  txt_StoryItem = {
    sComponentName = "TMP_Text",
    sLanguageId = "ItemStype_2"
  },
  partnerCtrl = {
    sNodeName = "PartnerRoot",
    sCtrlName = "Game.UI.Soldier.Recommend.SpliderRecommendPartnerCtrl"
  },
  strategyCardPrefab = {},
  buffList = {
    sNodeName = "BuffListRoot"
  },
  btn_Apply = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Apply"
  },
  txt_Apply = {
    sComponentName = "TMP_Text",
    sLanguageId = "Soldier_Recommend_Apply"
  },
  btn_Cancel = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Cancel"
  },
  txt_Cancel = {
    sComponentName = "TMP_Text",
    sLanguageId = "Soldier_Recommend_Cancel"
  },
  charDetialRoot = {sComponentName = "Transform"},
  parnterDetialRoot = {sComponentName = "Transform"},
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
  txtCharName = {sComponentName = "TMP_Text"},
  imgCharHead = {sComponentName = "Image"},
  imgSkill = {sComponentName = "Image"},
  txtSkillPassive = {
    sComponentName = "TMP_Text",
    sLanguageId = "Soldier_BossSkill_Passive"
  },
  txtSkillInitiative = {
    sComponentName = "TMP_Text",
    sLanguageId = "Soldier_BossSkill_Active"
  },
  imgSkillInitiative = {sComponentName = "Image"},
  imgSkillPassive = {sComponentName = "Image"},
  btn_Delete = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Delete"
  },
  btn_BossSkill = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_SkillDetail"
  }
}
SoldierRecommendDetailCtrl._mapEventConfig = {}
SoldierRecommendDetailCtrl._mapRedDotConfig = {}

function SoldierRecommendDetailCtrl:Awake()
  self.tbBackCharData = {}
  self.mapBackCharCtrl = {}
  self.tbReportItemGrids = {}
  local param = self:GetPanelParam()
  if type(param) == "table" then
    self.mapRecommendData = param[1]
    self.bInSoldier = param[2]
  end
  if self.mapRecommendData == nil then
    return
  end
  self.nRecommendId = self.mapRecommendData.nRecommendId
  self:RefreshBossTemplate()
  self:RefreshUI()
  self:SetApplyStatus()
end

function SoldierRecommendDetailCtrl:OnEnable()
  local function wait()
    coroutine.yield(CS.UnityEngine.WaitForEndOfFrame())
    
    self._mapNode.btnHome.gameObject:SetActive(not self.bInSoldier)
  end
  
  cs_coroutine.start(wait)
end

function SoldierRecommendDetailCtrl:OnDisable()
  for _, objCharCard in pairs(self.mapBackCharCtrl) do
    self:UnbindCtrlByNode(objCharCard)
  end
  self.mapBackCharCtrl = {}
end

function SoldierRecommendDetailCtrl:RefreshUI()
  self._mapNode.btn_Delete.gameObject:SetActive(not self.mapRecommendData.bSystemRecommend)
  NovaAPI.SetTMPText(self._mapNode.txt_title, self.mapRecommendData.sTitle)
  NovaAPI.SetTMPText(self._mapNode.txt_desc, self.mapRecommendData.sDesc)
  local tbCharList = self.mapRecommendData.charList or {}
  for nIndex = 1, #self._mapNode.MainChar do
    local objCard = self._mapNode.MainChar[nIndex]
    self:RefreshCharCard(objCard, tbCharList[nIndex], objCard.gameObject.transform:Find("rtItem"), nIndex)
  end
  self:RefreshBackCharList(tbCharList)
  local mapReport = self.mapRecommendData.mapReport
  self:RefreshReportItems(mapReport and mapReport.Items)
  self._mapNode.txt_UseBuff.transform.parent:Find("grid").gameObject:SetActive(false)
  self._mapNode.strategyCardPrefab:SetActive(false)
  local tr = self._mapNode.buffList.transform
  for i = tr.childCount, 1, -1 do
    GameObject.Destroy(tr:GetChild(i - 1).gameObject)
  end
  for _, buffId in ipairs(self.mapRecommendData.tbStrategyCardId or {}) do
    local buffConfig = ConfigTable.GetData("SoldierStrategyCard", buffId)
    if buffConfig then
      local go_buff = instantiate(self._mapNode.strategyCardPrefab, tr)
      go_buff.transform:SetParent(tr)
      go_buff.transform.localScale = Vector3.one
      local img_icon = go_buff.transform:Find("SmallBuff/AnimRoot/imgIcon"):GetComponent("Image")
      local img_bg = go_buff.transform:Find("SmallBuff/AnimRoot/imgBg"):GetComponent("Image")
      local btn_detail = go_buff:GetComponent("UIButton")
      btn_detail.onClick:RemoveAllListeners()
      btn_detail.onClick:AddListener(function()
        EventManager.Hit(EventId.OpenPanel, PanelId.SoldierCardTips, buffId)
      end)
      self:SetPngSprite(img_icon, iconPath .. buffConfig.Icon)
      if buffConfig.Rarity ~= 0 then
        self:SetPngSprite(img_bg, iconPath2 .. AllEnum.SoldierStrategyCardRarityIcon[buffConfig.Rarity] .. AllEnum.SoldierChessIconSurfix.S)
      end
      go_buff:SetActive(true)
    end
  end
  self._mapNode.partnerCtrl:RefreshPartner(tbCharList, self.mapRecommendData.tbExtraPartner or {})
  self._mapNode.partnerCtrl:SetPartnerDetailRoot(self._mapNode.parnterDetialRoot)
end

function SoldierRecommendDetailCtrl:RefreshReportItems(tbItems)
  local trRoot = self._mapNode.txt_StoryItem.transform.parent
  local trTemplate = trRoot:Find("grid")
  local trList = trRoot:Find("Viewport/ItemListRoot")
  trTemplate.gameObject:SetActive(false)
  local nShown = 0
  for _, item in ipairs(tbItems or {}) do
    local cfg = 0 < (item.Tid or 0) and 0 < (item.Qty or 0) and ConfigTable.GetData("SoldierSpecialItem", item.Tid)
    if cfg then
      nShown = nShown + 1
      local grid = self.tbReportItemGrids[nShown]
      if not grid then
        local go = instantiate(trTemplate.gameObject, trList)
        local trItem = go.transform:Find("AnimRoot/ItemPrefab")
        grid = {
          go = go,
          ctrl = self:BindCtrlByNode(trItem.gameObject, "Game.UI.Soldier.Template.SoldierItemGridCtrl")
        }
        self.tbReportItemGrids[nShown] = grid
      end
      grid.go:SetActive(true)
      grid.ctrl:SetSpecialItem(item.Tid, item.Qty, function()
        EventManager.Hit(EventId.OpenPanel, PanelId.SoldierPropsTipsPanel, grid.ctrl.gameObject.transform, item.Tid, item.Qty)
      end)
      grid.ctrl._mapNode.img_icon.enabled = cfg.Icon ~= nil and cfg.Icon ~= ""
    end
  end
  for i = nShown + 1, #self.tbReportItemGrids do
    self.tbReportItemGrids[i].go:SetActive(false)
  end
  trRoot.gameObject:SetActive(0 < nShown)
end

function SoldierRecommendDetailCtrl:RefreshBackCharList(tbCharList)
  self.tbBackCharData = {}
  for nIndex = #self._mapNode.MainChar + 1, math.min(#tbCharList, 13) do
    local mapCharData = tbCharList[nIndex]
    if mapCharData.nId ~= nil and mapCharData.nId ~= 0 then
      table.insert(self.tbBackCharData, mapCharData)
    end
  end
  local bHasBackChar = #self.tbBackCharData > 0
  self._mapNode.sv_backChar.gameObject:SetActive(bHasBackChar)
  if bHasBackChar then
    self._mapNode.sv_backChar:Init(#self.tbBackCharData, self, self.OnBackCharRefreshGrid)
  end
  for _, objCharCard in pairs(self.mapBackCharCtrl) do
    if not bHasBackChar or not objCharCard.gameObject.activeSelf then
      self:RefreshCharCard(objCharCard, nil, objCharCard.gameObject.transform:Find("rtItem"))
    end
  end
end

function SoldierRecommendDetailCtrl:OnBackCharRefreshGrid(goGrid, nGridIndex)
  local nIndex = nGridIndex + 1
  local nInstanceId = goGrid:GetInstanceID()
  local objCharCard = self.mapBackCharCtrl[nInstanceId]
  if objCharCard == nil then
    objCharCard = self:BindCtrlByNode(goGrid, "Game.UI.Soldier.Recommend.SoldierRecommendCharItemCtrl")
    self.mapBackCharCtrl[nInstanceId] = objCharCard
  end
  self:RefreshCharCard(objCharCard, self.tbBackCharData[nIndex], goGrid.transform:Find("rtItem"))
end

function SoldierRecommendDetailCtrl:RefreshCharCard(objCharCard, mapCharData, trEquipRoot, nPosition)
  objCharCard:SetRecommendData(mapCharData, nPosition, trEquipRoot, self.bInSoldier)
  if mapCharData == nil or mapCharData.nId == nil or mapCharData.nId == 0 then
    objCharCard:SetClickCallback(nil, nil)
    return
  end
  objCharCard:SetClickCallback(self, function()
    local mapChessData = {
      nId = mapCharData.nId,
      nStar = mapCharData.nStar,
      nPositionType = mapCharData.nPositionType
    }
    local trRoot = self._mapNode.charDetialRoot
    local trEquip = trRoot:Find("equipRoot")
    EventManager.Hit(EventId.OpenPanel, PanelId.SoldierCharCardTips, trRoot, mapChessData)
    EventManager.Hit("OnSetTipsPosition", trRoot:GetChild(0).position, trRoot:GetChild(1).position, trRoot:GetChild(2).position, trEquip ~= nil and trEquip.position or nil)
    EventManager.Hit("SoldierCharTips_ShowBg")
  end)
end

function SoldierRecommendDetailCtrl:RefreshBossTemplate()
  local mapCfg = ConfigTable.GetData("SoldierBossTemplate", self.mapRecommendData.nBossTemplateId or 0)
  if mapCfg ~= nil then
    local sIntGrade = AllEnum.SoldierPersonalityLevelIconByEnum[mapCfg.Personality_Intuition]
    self:SetPngSprite(self._mapNode.imgPersonalityPercent[1], sIntGrade)
    local sAnalyzeGrade = AllEnum.SoldierPersonalityLevelIconByEnum[mapCfg.Personality_Analysis]
    self:SetPngSprite(self._mapNode.imgPersonalityPercent[2], sAnalyzeGrade)
    local sChaosGrade = AllEnum.SoldierPersonalityLevelIconByEnum[mapCfg.Personality_Chaos]
    self:SetPngSprite(self._mapNode.imgPersonalityPercent[3], sChaosGrade)
    self:SetPngSprite(self._mapNode.imgCharHead, mapCfg.SoldierPlayerHead)
    NovaAPI.SetTMPText(self._mapNode.txtCharName, mapCfg.Name or "")
    self:SetPngSprite(self._mapNode.imgSkill, mapCfg.SoldierRoleSkillIcon)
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
  end
end

function SoldierRecommendDetailCtrl:SetApplyStatus()
  local bApply = false
  local recommendData = PlayerData.SoldierData:GetRecommendData(self.bInSoldier)
  if recommendData ~= nil and recommendData.nRecommendId == self.mapRecommendData.nRecommendId then
    bApply = true
  end
  self._mapNode.btn_Apply.gameObject:SetActive(not bApply)
  self._mapNode.btn_Cancel.gameObject:SetActive(bApply)
  self._mapNode.img_Use.gameObject:SetActive(bApply)
end

function SoldierRecommendDetailCtrl:OnBtnClick_Apply()
  PlayerData.SoldierData:SetRecommendData(self.mapRecommendData.nRecommendId, self.bInSoldier)
  self:SetApplyStatus()
end

function SoldierRecommendDetailCtrl:OnBtnClick_Cancel()
  PlayerData.SoldierData:SetRecommendData(0, self.bInSoldier)
  self:SetApplyStatus()
end

function SoldierRecommendDetailCtrl:OnBtnClick_RcmdSquare()
end

function SoldierRecommendDetailCtrl:OnBtnClick_Delete()
  if self.mapRecommendData == nil or self.mapRecommendData.bSystemRecommend then
    return
  end
  PlayerData.SoldierData:SendUnfavoriteRecommend(self.mapRecommendData.nRecommendId, function()
    PlayerData.SoldierData:RequestRecommendList(function()
      EventManager.Hit(EventId.ClosePanel, PanelId.SoldierRecommendDetailPanel)
      EventManager.Hit("RefreshSoldierRecommendList")
    end)
  end)
end

function SoldierRecommendDetailCtrl:OnBtnClick_SkillDetail()
  if self.mapRecommendData.nBossTemplateId ~= 0 then
    local mapData = {
      nSkillId = self.mapRecommendData.nBossTemplateId,
      bSoldier = true
    }
    EventManager.Hit(EventId.OpenPanel, PanelId.SkillTips, self._mapNode.btn_BossSkill.transform, mapData)
  end
end

return SoldierRecommendDetailCtrl
