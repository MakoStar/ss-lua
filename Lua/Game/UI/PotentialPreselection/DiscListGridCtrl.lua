local DiscListGridCtrl = class("DiscListGridCtrl", BaseCtrl)
DiscListGridCtrl._mapNodeConfig = {
  rtMain = {
    sCtrlName = "Game.UI.PotentialPreselection.DiscListGridMainCtrl"
  },
  rtSub = {
    sCtrlName = "Game.UI.PotentialPreselection.DiscListGridSubCtrl"
  },
  btnDetail = {
    nCount = 2,
    sComponentName = "UIButton",
    callback = "OnBtnClick_Detail"
  }
}
DiscListGridCtrl._mapEventConfig = {}
DiscListGridCtrl._mapRedDotConfig = {}

function DiscListGridCtrl:OnGridRefresh(mapDisc, mapNoteNeed, mapNoteCur, nType, nMainIdx, nSubIdx)
  self.mapDisc = mapDisc
  local bMain = nType == 1
  self._mapNode.rtMain.gameObject:SetActive(bMain)
  self._mapNode.rtSub.gameObject:SetActive(not bMain)
  if bMain then
    self._mapNode.rtMain:Refresh(mapDisc, mapNoteCur, nMainIdx, 0 < nSubIdx)
  else
    self._mapNode.rtSub:Refresh(mapDisc, mapNoteNeed, nSubIdx, 0 < nMainIdx)
  end
end

function DiscListGridCtrl:SetSelect(nMainIdx, nSubIdx)
  self._mapNode.rtMain:SetSelect(nMainIdx, nSubIdx)
  self._mapNode.rtSub:SetSelect(nMainIdx, nSubIdx)
end

function DiscListGridCtrl:IsOwned()
  return self.mapDisc ~= nil and PlayerData.Disc:GetDiscById(self.mapDisc.nId) ~= nil
end

function DiscListGridCtrl:Awake()
end

function DiscListGridCtrl:OnEnable()
end

function DiscListGridCtrl:OnDisable()
end

function DiscListGridCtrl:OnDestroy()
end

function DiscListGridCtrl:OnBtnClick_Detail()
  if self.mapDisc ~= nil then
    EventManager.Hit("PreselectionDiscDetail", self.mapDisc.nId)
  end
end

return DiscListGridCtrl
