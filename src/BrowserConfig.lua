local BrowserConfig = {}

-- Update this allowlist with domains you want to permit.
BrowserConfig.AllowedDomains = {
    "example.com",
    "developer.roblox.com",
    "roblox.com",
}

-- Max size of text returned to the client.
BrowserConfig.MaxCharacters = 8000

-- Simple patterns to strip common HTML tags for readability.
BrowserConfig.CleanupPatterns = {
    "<script[^>]*>.-</script>",
    "<style[^>]*>.-</style>",
    "<[^>]+>",
}

-- When true, the server will return raw HTML in addition to cleaned text.
BrowserConfig.ReturnRawHtml = true

return BrowserConfig
