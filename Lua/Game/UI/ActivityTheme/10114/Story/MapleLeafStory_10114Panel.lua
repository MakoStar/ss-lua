local BasePanel = require("GameCore.UI.BasePanel")
local MapleLeafStory_10114Panel = class("MapleLeafStory_10114Panel", BasePanel)
MapleLeafStory_10114Panel._tbDefine = {
  {
    sPrefabPath = "ActivityStoryReview/10114/MapleleafStoryPanel.prefab",
    sCtrlName = "Game.UI.ActivityTheme.10114.Story.MapleLeafStory_10114Ctrl"
  },
  {
    sPrefabPath = "ActivityStoryReview/ActivityStoryReceivePanel.prefab",
    sCtrlName = "Game.UI.ActivityStoryReview.ActivityStoryReceiveCtrl"
  }
}

function MapleLeafStory_10114Panel:Awake()
  if self._tbParam[2] ~= true then
    self._tbDefine = {
      self._tbDefine[1]
    }
  end
end

return MapleLeafStory_10114Panel
