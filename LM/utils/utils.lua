function GetSide(teamId)
	local side = teamId % MAX_SIDES
	return side
end

function Vec3NormalFrom3Points(vec1, vec2, vec3, length)
	local vector21 = vec2 - vec1
	local vector31 = vec3 - vec1
	local sign = - vector21.y * vector31.x + vector21.x * vector31.y >= 0 and 1 or -1
	local multiplier = sign * length / Vec3Length(vector21)
	return Vec3((vec1.x + vec2.x) / 2, (vec1.y + vec2.y) / 2, 0) + Vec3(- vector21.y * multiplier, vector21.x * multiplier, vector21.z)
end

function Vec3IsBetween(vec1, vec2, vec3)
	local x31 = (vec3.x - vec1.x)
	local x32 = (vec3.x - vec2.x)
	local y31 = (vec3.y - vec1.y)
	local y32 = (vec3.y - vec2.y)
	if (x31 == 0) ~= (x32 == 0) or (y31 == 0) ~= (y32 == 0)
	then
		return false
	else
		return x31 * x32 <= 0 and y31 * y32 <= 0
	end
end

function GetPointAlongLine(vec1, vec2, dist)
    local len = Vec3Length(vec1 - vec2)
    if len == 0 then
        return vec1
    end
    return Vec3(vec1.x + (vec2.x - vec1.x) / len * dist, vec1.y + (vec2.y - vec1.y) / len * dist, 0)
end

--SetCursorColour(0, 0.8, 0.2, 1)