local _, pml = ...
local Breeds = pml.breeds

function Breeds:RetrieveTypeName(petType)
  return pml.defaults.PET_TYPES[petType] or pml:GetLocalizedString("UNKNOWN")
end

function Breeds:GetBattleBreed(owner, index, speciesID, petType, maxHealth, power, speed)
  -- GetBreedID_Battle reads a tooltip cache that may still contain the previous battle.
  local api = _G.BPBID_Internal

  if type(api) ~= "table" or type(api.CalculateBreedID) ~= "function" then
    return "???"
  end

  local quality = C_PetBattles.GetBreedQuality(owner, index)
  local level = C_PetBattles.GetLevel(owner, index)

  if not quality or not level then
    return "???"
  end

  local flying = petType == 3 and (owner == 2 or C_PetBattles.GetHealth(owner, index) > maxHealth / 2)
  local ok, id = pcall(api.CalculateBreedID, speciesID, quality + 1, level, maxHealth, power, speed, false, flying)

  return ok and pml.defaults.BREED_NAMES[tonumber(id)] or "???"
end
