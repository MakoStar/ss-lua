local GingerbreadHandbookCtrl = class("GingerbreadHandbookCtrl", BaseCtrl)
local assetPath = "UI_Activity/_{0}/SpriteAtlas/"
GingerbreadHandbookCtrl._mapNodeConfig = {
  animator = {sNodeName = "t_window", sComponentName = "Animator"},
  txtWindowTitle = {
    sComponentName = "TMP_Text",
    sLanguageId = "GingerbreadHandbook_Title"
  },
  btnClose = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Close"
  },
  btnClose1 = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Close"
  },
  sv = {
    sNodeName = "srDiscList",
    sComponentName = "LoopScrollView"
  },
  goDetails = {},
  det_ImageIcon = {sComponentName = "Image"},
  det_ImageUnlock = {},
  txtTitle = {sComponentName = "TMP_Text"},
  txtNum = {sComponentName = "TMP_Text"},
  txtTitle2 = {
    sComponentName = "TMP_Text",
    sLanguageId = "GingerbreadHandbook_Title2"
  },
  ImageDetails = {},
  txtDetails = {sComponentName = "TMP_Text"},
  ImgEmpty = {},
  txtEmpty = {
    sComponentName = "TMP_Text",
    sLanguageId = "GingerbreadHandbook_Empty"
  }
}
GingerbreadHandbookCtrl._mapEventConfig = {}
GingerbreadHandbookCtrl._mapRedDotConfig = {}

function GingerbreadHandbookCtrl:Awake()
  local param = self:GetPanelParam()
  if type(param) == "table" then
    self.nActId = param[1]
  end
  if self.nActId == nil then
    return
  end
  self:InitData()
end

function GingerbreadHandbookCtrl:OnEnable()
  self._mapNode.animator:Play("t_window_04_t_in")
  EventManager.Hit(EventId.TemporaryBlockInput, 0.25)
end

function GingerbreadHandbookCtrl:OnDisable()
end

function GingerbreadHandbookCtrl:OnDestroy()
end

function GingerbreadHandbookCtrl:InitData()
  self.nSelectIndex = 1
  local cfg = ConfigTable.GetData("GingerbreadControl", self.nActId)
  if cfg == nil then
    return
  end
  self.tbCookieList = cfg.CookieList
  self.actData = PlayerData.Activity:GetActivityDataById(self.nActId)
  table.sort(self.tbCookieList, function(a, b)
    return a < b
  end)
  self.tbGrid = {}
  self._mapNode.sv:Init(#self.tbCookieList, self, self.OnGridRefresh, self.OnGridBtnClick)
  self:UpdateDetail()
end

function GingerbreadHandbookCtrl:UpdateDetail()
  local nId = self.tbCookieList[self.nSelectIndex]
  local cfg = ConfigTable.GetData("GingerbreadType", nId)
  if cfg == nil then
    return
  end
  local nCount = self.actData:GetCookieCount(nId)
  self._mapNode.det_ImageIcon.gameObject:SetActive(0 < nCount)
  local sPath = orderedFormat(assetPath, self.nActId)
  self:SetPngSprite(self._mapNode.det_ImageIcon, sPath .. cfg.Icon)
  self._mapNode.det_ImageUnlock.gameObject:SetActive(nCount == 0)
  if nCount == 0 then
    NovaAPI.SetTMPText(self._mapNode.txtTitle, ConfigTable.GetUIText("Gingerbread_Locked"))
  else
    NovaAPI.SetTMPText(self._mapNode.txtTitle, cfg.Name)
  end
  NovaAPI.SetTMPText(self._mapNode.txtNum, orderedFormat(ConfigTable.GetUIText("GingerbreadHandbook_Get"), nCount))
  self._mapNode.ImageDetails.gameObject:SetActive(0 < nCount)
  self._mapNode.ImgEmpty.gameObject:SetActive(nCount == 0)
  NovaAPI.SetTMPText(self._mapNode.txtDetails, cfg.Desc)
end

function GingerbreadHandbookCtrl:OnGridRefresh(goGrid, gridIndex)
  local nIndex = gridIndex + 1
  local cookieId = self.tbCookieList[nIndex]
  local cfg = ConfigTable.GetData("GingerbreadType", cookieId)
  if cfg == nil then
    return
  end
  local img_icon = goGrid.transform:Find("AnimRoot/ImageIcon"):GetComponent("Image")
  local img_unlock = goGrid.transform:Find("AnimRoot/ImageUnlock"):GetComponent("Image")
  local img_select = goGrid.transform:Find("AnimRoot/ImageSel"):GetComponent("Image")
  local nCount = self.actData:GetCookieCount(cookieId)
  img_icon.gameObject:SetActive(0 < nCount)
  img_unlock.gameObject:SetActive(nCount == 0)
  img_select.gameObject:SetActive(nIndex == self.nSelectIndex)
  local sPath = orderedFormat(assetPath, self.nActId)
  self:SetPngSprite(img_icon, sPath .. cfg.Icon)
  self.tbGrid[nIndex] = goGrid
end

function GingerbreadHandbookCtrl:OnGridBtnClick(goGrid, gridIndex)
  local oldSelect = self.tbGrid[self.nSelectIndex].transform:Find("AnimRoot/ImageSel")
  oldSelect.gameObject:SetActive(false)
  self.nSelectIndex = gridIndex + 1
  local newSelect = self.tbGrid[self.nSelectIndex].transform:Find("AnimRoot/ImageSel")
  newSelect.gameObject:SetActive(true)
  self:UpdateDetail()
end

function GingerbreadHandbookCtrl:OnBtnClick_Close()
  self._mapNode.animator:Play("t_window_04_t_out")
  EventManager.Hit(EventId.BlockInput, true)
  self:AddTimer(1, 0.25, function()
    EventManager.Hit(EventId.BlockInput, false)
    EventManager.Hit(EventId.ClosePanel, PanelId.GingerbreadHandbookPanel_400021)
  end, true, true, true)
end

function GingerbreadHandbookCtrl:OnBtnClick_AAA()
end

function GingerbreadHandbookCtrl:OnEvent_AAA()
end

return GingerbreadHandbookCtrl
