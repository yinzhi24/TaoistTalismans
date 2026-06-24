---@diagnostic disable: undefined-global
TaoistTalismans = TaoistTalismans or {}
TT = TaoistTalismans

-- Compatibility no-ops from earlier split files.
function TT.register_talisman_enhancements() return nil end
function TT.register_talisman_spectrals() return nil end

return TT
