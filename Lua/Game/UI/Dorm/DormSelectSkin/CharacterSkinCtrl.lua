local CharacterSkinCtrl = class("CharacterSkinCtrl", BaseCtrl)
CharacterSkinCtrl._mapNodeConfig = {
  sv = {
    sComponentName = "LoopScrollView"
  },
  trSv = {sNodeName = "sv", sComponentName = "Transform"},
  txtSkinName = {sComponentName = "TMP_Text"},
  btnHomeMainSkin = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Home"
  },
  btnBackMainSkin = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Back"
  },
  btnChange = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Confirm"
  },
  txtBtnChange = {
    sComponentName = "TMP_Text",
    sLanguageId = "Dorm_SelectSkin_Confirm"
  },
  txtSkinHas = {sComponentName = "TMP_Text"},
  imgEquipped = {},
  txtSkinEquipped = {
    sComponentName = "TMP_Text",
    sLanguageId = "Dorm_SelectSkin_CurSkin"
  },
  goAccessChannel = {},
  txtChannel = {
    sNodeName = "goAccessChannel",
    sComponentName = "TMP_Text"
  }
}
CharacterSkinCtrl._mapEventConfig = {}
CharacterSkinCtrl._mapRedDotConfig = {}

function CharacterSkinCtrl:Awake()
  self.tbGridCtrl = {}
  self.nSelectIndex = 0
  self.gameObject:SetActive(false)
  self.FBossId = ConfigTable.GetConfigNumber("DormWomenMoWangId")
  self.MBossId = ConfigTable.GetConfigNumber("DormMenMoWangId")
end

function CharacterSkinCtrl:FadeIn()
end

function CharacterSkinCtrl:FadeOut()
end

function CharacterSkinCtrl:OnEnable()
  self._mapNode.txtSkinHas.gameObject:SetActive(false)
end

function CharacterSkinCtrl:OnDisable()
end

function CharacterSkinCtrl:OnDestroy()
end

function CharacterSkinCtrl:OnRelease()
end

function CharacterSkinCtrl:OpenPanel(nCharId)
  self.nCharId = nCharId
  if self.nCharId == 0 then
    local bIsMale = PlayerData.Base:GetPlayerSex() == true
    if bIsMale then
      self.nCharId = self.MBossId
    else
      self.nCharId = self.FBossId
    end
  end
  self.gameObject:SetActive(true)
  self:RefreshPanel()
  self.animtor = self.gameObject:GetComponent("Animator")
  self.animtor:Play("rtSkin_in")
end

function CharacterSkinCtrl:ClosePanel()
  self.animtor:Play("SkinRoot_out")
  self:AddTimer(1, 0.25, function()
    self.gameObject:SetActive(false)
    for insId, objCtrl in pairs(self.tbGridCtrl) do
      self:UnbindCtrlByNode(objCtrl)
      self.tbGridCtrl[insId] = nil
    end
    self.tbGridCtrl = {}
  end, true, true, true)
end

function CharacterSkinCtrl:RefreshSelectSkinInfo()
  local mapData = self.tbShwoSkin[self.nSelectIndex]
  if mapData == nil then
    return
  end
  local nCurSkin = PlayerData.PlayerDormData:GetDormCharSkin(self.nCharId)
  local bUnlock = PlayerData.PlayerDormData:GetSkinUnlock(mapData.Id)
  local bCur = nCurSkin == mapData.Id
  self._mapNode.btnChange.gameObject:SetActive(bUnlock and not bCur)
  self._mapNode.imgEquipped:SetActive(bCur)
  self._mapNode.goAccessChannel:SetActive(not bUnlock)
  NovaAPI.SetTMPText(self._mapNode.txtSkinName, mapData.Name)
  if not bUnlock then
    NovaAPI.SetTMPText(self._mapNode.txtChannel, mapData.Source)
  end
end

function CharacterSkinCtrl:RefreshPanel()
  self.tbShwoSkin = {}
  local nCurSkin = PlayerData.PlayerDormData:GetDormCharSkin(self.nCharId)
  
  local function foreachCharSkin(mapData)
    local bHas = PlayerData.PlayerDormData:GetSkinUnlock(mapData.Id)
    local bIsShow = bHas or mapData.IsShow
    if mapData.UnlockChar == self.nCharId and bIsShow then
      table.insert(self.tbShwoSkin, mapData)
    end
  end
  
  ForEachTableLine(DataTable.DormRoleSkin, foreachCharSkin)
  
  local function sort(a, b)
    return a.Id < b.Id
  end
  
  table.sort(self.tbShwoSkin, sort)
  for nIdx, mapCfg in ipairs(self.tbShwoSkin) do
    if mapCfg.Id == nCurSkin then
      self.nSelectIndex = nIdx
      break
    end
  end
  self._mapNode.sv:Init(#self.tbShwoSkin, self, self.OnGridRefresh, self.OnGridBtnClick)
  self:RefreshSelectSkinInfo()
  
  local function wait()
    coroutine.yield(CS.UnityEngine.WaitForEndOfFrame())
    self._mapNode.sv:SetScrollGridPos(self.nSelectIndex - 1, 0.1, 0)
  end
  
  cs_coroutine.start(wait)
end

function CharacterSkinCtrl:OnGridRefresh(goGrid, gridIndex)
  local nIndex = gridIndex + 1
  local nInstanceId = goGrid:GetInstanceID()
  local nCurSkin = PlayerData.PlayerDormData:GetDormCharSkin(self.nCharId)
  if not self.tbGridCtrl[nInstanceId] then
    self.tbGridCtrl[nInstanceId] = self:BindCtrlByNode(goGrid, "Game.UI.Dorm.DormSelectSkin.DormSkinGridCtrl")
  end
  local bCur = nCurSkin == self.tbShwoSkin[nIndex].Id
  local bUnlock = PlayerData.PlayerDormData:GetSkinUnlock(self.tbShwoSkin[nIndex].Id)
  self.tbGridCtrl[nInstanceId]:SetSkinData(self.tbShwoSkin[nIndex], bCur, bUnlock)
  if self.nSelectIndex == nIndex then
    self.tbGridCtrl[nInstanceId]:SetSelect(true)
  else
    self.tbGridCtrl[nInstanceId]:SetSelect(false)
  end
end

function CharacterSkinCtrl:OnGridBtnClick(goGrid, gridIndex)
  local nIndex = gridIndex + 1
  local nInstanceId = goGrid:GetInstanceID()
  local goSelect = self._mapNode.trSv:Find("Viewport/Content/" .. self.nSelectIndex - 1)
  if goSelect then
    self.tbGridCtrl[goSelect.gameObject:GetInstanceID()]:SetSelect(false)
  end
  self.tbGridCtrl[nInstanceId]:SetSelect(true)
  self._mapNode.sv:SetScrollGridPos(nIndex - 1, 0.1, 0)
  self.nSelectIndex = nIndex
  self:RefreshSelectSkinInfo()
  NovaAPI.DispatchEventWithData("DORM_LUA_PREVIEW_SKIN", nil, {
    self.nCharId,
    self.tbShwoSkin[self.nSelectIndex].Id
  })
end

function CharacterSkinCtrl:OnBtnClick_Confirm()
  local function callback()
    self._mapNode.sv:ForceRefresh()
    
    self:RefreshSelectSkinInfo()
    EventManager.Hit(EventId.OpenMessageBox, ConfigTable.GetUIText("Dorm_SelectSkin_SuccessTips"))
  end
  
  PlayerData.PlayerDormData:SetCharSkin(self.nCharId, self.tbShwoSkin[self.nSelectIndex].Id, callback)
end

function CharacterSkinCtrl:OnBtnClick_Back()
  EventManager.Hit("Dorm_ColseCharSkinSelect", self.nCharId, 0, false)
end

function CharacterSkinCtrl:OnBtnClick_Home()
  local function TransitionCallback()
    EventManager.Hit("Dorm_ColseCharSkinSelect", self.nCharId, 0, false)
    
    EventManager.Hit(EventId.UIHomeConfirm, self._panel._nPanelId)
  end
  
  EventManager.Hit(EventId.SetTransition, 6, TransitionCallback, AllEnum.MainViewCorner.Dorm)
end

return CharacterSkinCtrl
