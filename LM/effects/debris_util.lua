dofile("effects/device_explode_util.lua")

SoundEvent = "effects/cannon_explode"
function CreateEffects(name, count)
	local EFF =
	{
		DeviceExplodeSprite()
	}
	for i = 1,count,1 do
		table.insert(EFF, Debris(path .. "/effects/media/debris/"..name.."/"..name.."-debris"..tostring(i)))
	end
	return EFF
end