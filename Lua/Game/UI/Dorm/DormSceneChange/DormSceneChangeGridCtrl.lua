local DormRoomGridCtrl = class("DormRoomGridCtrl", BaseCtrl)
DormRoomGridCtrl._mapNodeConfig = {
  Select = {},
  imgRoomPic = {sComponentName = "Image"},
  txtTitleDesc = {sComponentName = "TMP_Text"},
  imgRoomPicLock = {sComponentName = "Image"},
  txtRoomLock = {sComponentName = "TMP_Text"},
  btnUnUse = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Go"
  },
  txtBtnUnUse = {
    sComponentName = "TMP_Text",
    sLanguageId = "Dorm_SceneChange_Btn_Inuse"
  },
  btnUse = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Go"
  },
  txtBtnUse = {
    sComponentName = "TMP_Text",
    sLanguageId = "Dorm_SceneChange_Btn_Use"
  }
}
DormRoomGridCtrl._mapEventConfig = {}
DormRoomGridCtrl._mapRedDotConfig = {}

function DormRoomGridCtrl:Awake()
  self.nRoomId = 0
end

function DormRoomGridCtrl:FadeIn()
end

function DormRoomGridCtrl:FadeOut()
end

function DormRoomGridCtrl:OnEnable()
end

function DormRoomGridCtrl:OnDisable()
end

function DormRoomGridCtrl:OnDestroy()
end

function DormRoomGridCtrl:OnRelease()
end

function DormRoomGridCtrl:Refresh(nSceneId, bCur, bLock, nRoom)
  self.nSceneId = nSceneId
  self.bCur = bCur
  self.bLock = bLock
  self.nRoom = nRoom
  local mapSceneCfgData = ConfigTable.GetData("DormRoomScene", nSceneId)
  if mapSceneCfgData ~= nil then
    self:SetPngSprite(self._mapNode.imgRoomPic, mapSceneCfgData.IconRes)
    self:SetPngSprite(self._mapNode.imgRoomPicLock, mapSceneCfgData.IconRes)
    NovaAPI.SetTMPText(self._mapNode.txtTitleDesc, mapSceneCfgData.Desc)
    NovaAPI.SetTMPText(self._mapNode.txtRoomLock, mapSceneCfgData.GetWayDesc)
  end
  self._mapNode.Select:SetActive(self.bCur and not bLock)
  self._mapNode.imgRoomPicLock.gameObject:SetActive(bLock)
  self._mapNode.btnUnUse.gameObject:SetActive(self.bCur and not bLock)
  self._mapNode.btnUse.gameObject:SetActive(not self.bCur and not bLock)
end

function DormRoomGridCtrl:PlayAnim()
end

function DormRoomGridCtrl:OnUnlockAnimEnd()
end

function DormRoomGridCtrl:OnBtnClick_Go(btn)
  if self.bCur then
    return
  end
  EventManager.Hit("ChangeDormTheme", self.nSceneId, self.nRoom)
end

return DormRoomGridCtrl
