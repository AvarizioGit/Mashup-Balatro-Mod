-- Loads every .lua file in one of the mod's folders: numbered files first (in number order), then the rest alphabetically.
-- Files listed in skip_files are ignored.
function Mashup.load_folder(dir, skip_files)
    local files = NFS.getDirectoryItems(SMODS.current_mod.path .. dir)
    table.sort(files, function(a, b)
        local na = tonumber(a:match("^(%d+)_"))
        local nb = tonumber(b:match("^(%d+)_"))
        if na and nb then return na < nb end
        if na then return true end
        if nb then return false end
        return a < b
    end)
    for _, filename in ipairs(files) do
        if filename:sub(-4) == ".lua" and not (skip_files and skip_files[filename]) then
            assert(SMODS.load_file(dir .. "/" .. filename))()
        end
    end
end
