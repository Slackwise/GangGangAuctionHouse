local ADDON_NAME, ns = ...

local AH_OPEN_SOUND_KIT = SOUNDKIT.AUCTION_WINDOW_OPEN
local CUSTOM_SOUND = "Interface\\AddOns\\GangGangAuctionHouse\\gang-gang.mp3"

local frame = CreateFrame("Frame")
frame:RegisterEvent("AUCTION_HOUSE_SHOW")

frame:SetScript("OnEvent", function(self, event)
    if event == "AUCTION_HOUSE_SHOW" then
        PlaySoundFile(CUSTOM_SOUND, "SFX")
    end
end)

-- Mute the default Auction House opening sound
if AH_OPEN_SOUND_KIT then
    MuteSoundFile(567482) -- AuctionWindowOpen.ogg file ID
end