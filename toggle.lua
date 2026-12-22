-- Two kinds of toggle:
--   every heading, open unless you write `# Heading {.closed}`
--   a `::: details` block, shut, whose first line is what you click

local function html(text) return pandoc.RawBlock("html", text) end

local function toggle(div)
  local tag
  if div.classes:includes("details") then
    tag = '<details class="details">'
  elseif div.classes:includes("section") then
    local open = div.classes:includes("closed") and "" or " open"
    tag = '<details id="' .. div.identifier .. '"' .. open .. ">"
  else
    return
  end
  local label = div.content:remove(1)
  if label.t == "Para" then label = pandoc.Plain(label.content) end
  return { html(tag .. "<summary>"), label, html("</summary>") } .. div.content .. { html("</details>") }
end

function Pandoc(doc)
  doc.blocks = pandoc.utils.make_sections(false, nil, doc.blocks):walk { Div = toggle }
  return doc
end
