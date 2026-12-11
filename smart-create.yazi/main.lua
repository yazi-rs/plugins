--- @since 26.9.1

local hovered_dir = ya.sync(function()
	local h = cx.active.current.hovered
	return h and h.cha.is_dir and h.name or nil
end)

return {
	entry = function()
		local dir = hovered_dir()
		if not dir then
			ya.emit("create", {})
			return
		end

		local name, event = ya.input { title = "Create in " .. dir .. ":", pos = { "top-center", y = 3, w = 40 } }
		if event == 1 and name ~= "" then
			ya.emit("create", { dir .. "/" .. name })
		end
	end,
}
