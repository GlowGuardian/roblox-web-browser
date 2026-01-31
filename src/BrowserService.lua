local HttpService = game:GetService("HttpService")
local BrowserConfig = require(game:GetService("ReplicatedStorage"):WaitForChild("BrowserConfig"))

local BrowserService = {}

local function normalizeUrl(url)
    if not url or url == "" then
        return nil
    end

    local trimmed = string.match(url, "^%s*(.-)%s*$")
    if not string.find(trimmed, "^https?://") then
        trimmed = "https://" .. trimmed
    end

    return trimmed
end

local function getDomain(url)
    local domain = string.match(url, "^https?://([^/]+)")
    return domain
end

local function isAllowed(url)
    local domain = getDomain(url)
    if not domain then
        return false
    end

    for _, allowed in ipairs(BrowserConfig.AllowedDomains) do
        if string.find(domain, allowed, 1, true) then
            return true
        end
    end

    return false
end

local function cleanupText(text)
    local cleaned = text
    for _, pattern in ipairs(BrowserConfig.CleanupPatterns) do
        cleaned = string.gsub(cleaned, pattern, " ")
    end

    cleaned = string.gsub(cleaned, "%s+", " ")
    cleaned = string.match(cleaned, "^%s*(.-)%s*$")

    if #cleaned > BrowserConfig.MaxCharacters then
        cleaned = string.sub(cleaned, 1, BrowserConfig.MaxCharacters) .. "..."
    end

    return cleaned
end

function BrowserService.Fetch(url)
    local normalized = normalizeUrl(url)
    if not normalized then
        return false, "Please enter a URL."
    end

    if not isAllowed(normalized) then
        return false, "This domain is not allowlisted."
    end

    local success, response = pcall(function()
        return HttpService:GetAsync(normalized)
    end)

    if not success then
        return false, "Failed to fetch URL: " .. tostring(response)
    end

    local payload = {
        text = cleanupText(response),
    }

    if BrowserConfig.ReturnRawHtml then
        payload.html = response
    end

    return true, payload
end

return BrowserService
