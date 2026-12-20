-- SolixHub Rivals Premium | multi-mirror loader
-- Miroir 1: GitHub raw (principal)
-- Miroir 2: Catbox (fichier unique minifie)
-- Miroir 3: Pastefy (4 chunks)
local GITHUB_RAW = "https://raw.githubusercontent.com/Xiyaa974/solixhub-rivals/main/SolixHub_Rivals_Premium_Cracked.min.lua"

local function fetch(url)
    local ok, res = pcall(function()
        return game:HttpGet(url)
    end)
    if ok and type(res) == "string" and #res > 0 then
        return res
    end
    return nil
end

local function tryLoad(code)
    if type(code) ~= "string" or #code < 1000000 then
        return nil
    end
    local ok, fn = pcall(loadstring, code, "SolixHub_Rivals_Premium_Cracked")
    if ok and type(fn) == "function" then
        return fn
    end
    return nil
end

local sources = {
    { kind = "single", urls = { GITHUB_RAW } },
    { kind = "single", urls = { "https://files.catbox.moe/ne42kh.lua" } },
    {
        kind = "chunks",
        urls = {
            "https://pastefy.app/QHU8rmYX/raw",
            "https://pastefy.app/KPiPHjfS/raw",
            "https://pastefy.app/piSQ1lXN/raw",
            "https://pastefy.app/wzHAnvuN/raw",
        },
    },
}

for _, source in ipairs(sources) do
    local code
    if source.kind == "single" then
        code = fetch(source.urls[1])
    else
        local parts = {}
        local complete = true
        for i, url in ipairs(source.urls) do
            local chunk = fetch(url)
            if not chunk then
                complete = false
                break
            end
            parts[i] = chunk
        end
        if complete then
            code = table.concat(parts)
        end
    end

    local fn = tryLoad(code)
    if fn then
        fn()
        return
    end
end

error("[SolixHub] aucun miroir disponible")
