-- Removes <!-- HTML comments --> written in .qmd files from the rendered site,
-- so TODO notes stay in the source and are not published.
local function is_comment(el)
  return el.format:match("html") and el.text:match("^%s*<!%-%-") and el.text:match("%-%->%s*$")
end

function RawBlock(el)
  if is_comment(el) then return {} end
end

function RawInline(el)
  if is_comment(el) then return {} end
end
