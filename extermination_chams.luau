-- this shit ain't perfect it broken asf it targets false entitys
local workspace = game:GetService("Workspace")
local entity_path = workspace.Characters
local active_list = {}

local old_cloneref = cloneref; cloneref = function(service)
    return old_cloneref and old_cloneref(service) or service
end

function clean_chams(instance)
    local highlight = active_list[instance]
    if highlight then
        highlight.Adornee = nil
        highlight:Destroy()
        active_list[instance] = nil
    end
end

function create_chams(instance)
    if not instance:GetAttribute("IsInfectedAI") then return end

    clean_chams(instance)
    local obj = Instance.new("Highlight")
    obj.Name = "\0"
    obj.Parent = gethui() or cloneref(game:GetService("CoreGui"))
    obj.Adornee = instance
    obj.OutlineTransparency = 0
    obj.FillTransparency = 1

    active_list[instance] = obj
    return obj
end

for _, child in entity_path:GetChildren() do
    create_chams(child)
end

entity_path.ChildAdded:Connect(function(instance)
    create_chams(instance)
end)

entity_path.ChildRemoved:Connect(function(instance)
    clean_chams(instance)
end)
