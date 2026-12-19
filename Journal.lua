-- CorpoGreed tooltip prices: AH price + disenchant value on every item tooltip - the
-- dungeon journal loot, bags, chat links and the AH itself.
-- AH price comes from ns.Price: your own tracked data first, then TSM / Auctionator.
local ADDON, ns = ...
local L = ns.L

local function AddPrice(tt, data)
  if not ns.db or ns.db.settings.tooltipPrice == false then return end
  local id = data and data.id
  if not id and tt.GetItem then
    local _, link = tt:GetItem()
    if link then id = GetItemInfoInstant(link) end
  end
  if type(id) ~= "number" then return end
  local price = ns.Price(id)
  local de = ns.DisenchantValue and ns.DisenchantValue(id)
  if (not price or price <= 0) and not de then return end
  local tag = L["|cff3987e5Corpo|rGreed"]
  if price and price > 0 then tt:AddDoubleLine(tag .. L[" AH"], ns.Money(price), 1, 1, 1, 1, 1, 1) end
  if de then tt:AddDoubleLine(tag .. L[" Disenchant"], ns.Money(de), 1, 1, 1, 1, 1, 1) end
end

if TooltipDataProcessor and TooltipDataProcessor.AddTooltipPostCall and Enum and Enum.TooltipDataType then
  TooltipDataProcessor.AddTooltipPostCall(Enum.TooltipDataType.Item, AddPrice)
end
