HttpService = game:GetService("HttpService")
httprequest = (syn and syn.request) or (http and http.request) or http_request or (fluxus and fluxus.request) or request
local req = httprequest({Url = string.format("https://google.com)})
local body = HttpService:JSONDecode(req.Body)
function toClipboard(String)
	local clipBoard = setclipboard or toclipboard or set_clipboard or (Clipboard and Clipboard.set)
	if clipBoard then
		clipBoard(String)
		notify('Clipboard','Copied to clipboard')
	else
		notify('Clipboard',"Your exploit doesn't have the ability to use the clipboard")
	end
end
      
local function copyToClipboard(text)
    if setclipboard then
        setclipboard(text)
        return true
    end
    if toclipboard then
        toclipboard(text)
        return true
    end
    if syn and syn.write_clipboard then
        syn.write_clipboard(text)
        return true
    end
    if clipboard and clipboard.set then
        clipboard.set(text)
        return true
    end
    return false
end
