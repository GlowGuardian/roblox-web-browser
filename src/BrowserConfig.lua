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

return BrowserConfig
