local _, ns = ...

-- The one-time camp quests, in chain order. Rep and favor from wow-professions.com (December
-- 2026), quest IDs from QuestieDB ([1] Alliance, [2] Horde):
--   Shipping Label: the first crate you fill (or writ you start) gives a label; deliver it.
--   You're Hired!: fill and hand in 3 more crates.
--   Special Deliveries: fulfil 3 Craftsman's Writs.
-- The first two take a new character to Friendly, the third to Honored.
ns.CampQuests = {
  { key = "label", name = "Shipping Label", ids = { 98247, 98248 }, rep = 2000, favor = 50, crates = 1 },
  { key = "hired", name = "You're Hired!", ids = { 100360, 100361 }, rep = 3000, favor = 25, crates = 3 },
  { key = "deliveries", name = "Special Deliveries", ids = { 100362, 100363 }, rep = 4000, favor = 30, writs = 3 },
}
-- the Shipping Label item: Alliance, Horde
ns.LabelItems = { 280179, 280180 }

local function Flagged(id)
  local ok, done = pcall(C_QuestLog.IsQuestFlaggedCompleted, id)
  return ok and done == true
end

local function Count(id)
  if not (C_Item and C_Item.GetItemCount) then return 0 end
  local ok, n = pcall(C_Item.GetItemCount, id, true)
  return (ok and type(n) == "number") and n or 0
end

-- Each quest's state, by index and by key: { q, done, on (in your log), got, left (crates or
-- writs still to do), have (label quest: the label is in your bags) }. Empty when the client
-- can't tell, so nothing is planned for them.
function ns.CampQuestState()
  local out = {}
  if not (C_QuestLog and C_QuestLog.IsQuestFlaggedCompleted) then return out end
  for i, q in ipairs(ns.CampQuests) do
    local s = { q = q, done = Flagged(q.ids[1]) or Flagged(q.ids[2]) }
    if not s.done then
      local need, got = q.crates or q.writs, 0
      for _, id in ipairs(q.ids) do
        local ok, on = pcall(C_QuestLog.IsOnQuest, id)
        if ok and on == true then
          s.on = true
          -- the live objective, when the quest is in your log
          local ok2, objs = pcall(C_QuestLog.GetQuestObjectives, id)
          local o = ok2 and type(objs) == "table" and objs[1]
          if type(o) == "table" and type(o.numFulfilled) == "number" and q.key ~= "label" then
            got = o.numFulfilled
            if type(o.numRequired) == "number" and o.numRequired > 0 then need = o.numRequired end
          end
        end
      end
      if q.key == "label" then
        s.have = Count(ns.LabelItems[1]) + Count(ns.LabelItems[2]) > 0
        if s.have then got = need end
      end
      s.got, s.left = got, math.max(0, need - got)
    end
    out[i], out[q.key] = s, s
  end
  return out
end

-- Opens a quest in the quest log, with the map: the first of `ids` that's in your log (a camp
-- quest has one per faction). OneMoreQuest's log when it's loaded (its public API), else the
-- game's. Returns false, with a chat line, when none is in your log.
local omq
function ns.OpenQuest(ids, name)
  local id
  for _, q in ipairs(ids) do
    local ok, on = pcall(C_QuestLog.IsOnQuest, q)
    if ok and on == true then id = q break end
  end
  if not id then
    ns.Print((name or "That quest") .. " isn't in your quest log.")
    return false
  end
  if omq == nil then
    omq = OneMoreQuestAPI and OneMoreQuestAPI.GetInterface and OneMoreQuestAPI.GetInterface(1, "CrateCost") or false
  end
  if omq and omq.OpenQuest then
    local ok, opened = pcall(omq.OpenQuest, id)
    if ok and opened then return true end
  end
  if QuestMapFrame_OpenToQuestDetails then
    if InCombatLockdown() and not (WorldMapFrame and WorldMapFrame:IsShown()) then
      ns.Print("the game doesn't let an addon open the map in combat. Click again after the fight.")
      return false
    end
    return pcall(QuestMapFrame_OpenToQuestDetails, id) == true
  end
  return false
end
