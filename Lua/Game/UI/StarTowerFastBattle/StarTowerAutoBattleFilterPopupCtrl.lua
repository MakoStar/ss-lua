local Ctrl = class("StarTowerAutoBattleFilterPopupCtrl", BaseCtrl)
local GamepadUIManager = require("GameCore.Module.GamepadUIManager")
Ctrl._mapNodeConfig = {
  sv = {
    sComponentName = "LoopScrollView"
  },
  blur = {
    sNodeName = "t_fullscreen_blur_blue"
  },
  btnBlur = {
    sNodeName = "snapshot",
    sComponentName = "Button",
    callback = "Cancel"
  },
  window = {
    sNodeName = "---Detail---",
    sComponentName = "Animator"
  },
  txtWindowTitle = {
    sComponentName = "TMP_Text",
    sLanguageId = "StarTower_Note_Select_Title"
  },
  btnClose = {sComponentName = "UIButton", callback = "Cancel"},
  btnReset = {sComponentName = "UIButton", callback = "Cancel"},
  labReset = {
    sComponentName = "TMP_Text",
    sLanguageId = "MainLine_Select_Btn_Cancel"
  },
  btnConfirm = {sComponentName = "UIButton", callback = "Confirm"},
  labConfirm = {sComponentName = "TMP_Text", sLanguageId = "Confirm"}
}

function Ctrl:OnEnable()
  local param = self:GetPanelParam()[1]
  self.mapExcluded = param.mapExcluded
  self.onConfirm = param.onConfirm
  self.nSelectedId = nil
  self.tbNotes = {}
  self.mapItems = {}
  for nId in pairs(AllEnum.Star_Note) do
    if ConfigTable.GetData("SubNoteSkill", nId) then
      table.insert(self.tbNotes, nId)
      if nId == param.nCurrentId and not self.mapExcluded[nId] then
        self.nSelectedId = nId
      end
    end
  end
  table.sort(self.tbNotes, function(a, b)
    return AllEnum.Star_Note[a].nSort < AllEnum.Star_Note[b].nSort
  end)
  local nodes = self._mapNode
  nodes.blur:SetActive(true)
  nodes.window:Play("t_window_04_t_in")
  nodes.btnConfirm.interactable = true
  GamepadUIManager.EnableGamepadUI("StarTowerAutoBattleFilterPopupCtrl", {}, nil, true, false, self._panel._nIndex)
  nodes.sv.gameObject:SetActive(#self.tbNotes > 0)
  if #self.tbNotes > 0 then
    self.itemPrefab = self:LoadAsset("UI/StarTowerFastBattle/StarTowerAutoBattleFilterSubItem.prefab")
    local height = 52.4 + math.ceil(#self.tbNotes / 4) * 99 + 20
    nodes.sv:InitEx({height}, self, self.RefreshGrid, nil, true)
  end
end

function Ctrl:RefreshGrid(goGrid)
  local id = goGrid:GetInstanceID()
  if self.mapItems[id] then
    return
  end
  local section = goGrid.transform:Find("FilterItem")
  local grid = section:Find("Grid")
  NovaAPI.SetTMPText(section:Find("lab_title"):GetComponent("TMP_Text"), ConfigTable.GetUIText("Filter_Note"))
  section:Find("img_line").gameObject:SetActive(false)
  local items = {}
  self.mapItems[id] = items
  for _, nId in ipairs(self.tbNotes) do
    local go = instantiate(self.itemPrefab, grid)
    local item = self:BindCtrlByNode(go, "Game.UI.StarTowerFastBattle.StarTowerAutoBattleFilterSubItemCtrl")
    item:SetNote(self, nId)
    item:RefreshSelection()
    table.insert(items, item)
  end
end

function Ctrl:SelectNote(nId)
  if not self.onConfirm or self.mapExcluded[nId] or self.nSelectedId == nId then
    return
  end
  self.nSelectedId = nId
  for _, items in pairs(self.mapItems) do
    for _, item in ipairs(items) do
      item:RefreshSelection()
    end
  end
end

function Ctrl:Confirm()
  local id, callback = self.nSelectedId, self.onConfirm
  if not id then
    return self:Cancel()
  end
  if not callback or self.mapExcluded[id] then
    return
  end
  self:Cancel()
  callback(id)
end

function Ctrl:Cancel()
  if not self.onConfirm then
    return
  end
  self.onConfirm = nil
  EventManager.Hit(EventId.ClosePanel, PanelId.StarTowerAutoBattleFilterPopup)
end

function Ctrl:OnDisable()
  self.onConfirm = nil
  GamepadUIManager.DisableGamepadUI("StarTowerAutoBattleFilterPopupCtrl")
end

return Ctrl
