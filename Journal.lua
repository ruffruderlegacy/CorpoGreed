-- CorpoGreed tooltip prices: adds the AH price to every item tooltip - the native
-- dungeon / encounter journal (Shift-J) loot, bags, chat links and the AH itself.
-- Price comes from ns.Price: your own tracked data first, then TSM / Auctionator.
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
  if not price or price <= 0 then return end
  tt:AddDoubleLine(L["|cff3987e5Corpo|rGreed"], ns.Money(price), 1, 1, 1, 1, 1, 1)
end

if TooltipDataProcessor and TooltipDataProcessor.AddTooltipPostCall and Enum and Enum.TooltipDataType then
  TooltipDataProcessor.AddTooltipPostCall(Enum.TooltipDataType.Item, AddPrice)
end
