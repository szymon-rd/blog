-- Turn Markdown footnotes ([^1]) into LaTeX.css sidenotes.
-- Wide screens: notes sit in the right margin. Narrow screens: tap the number.

local n = 0

function Note(note)
  n = n + 1
  local id = 'sn-' .. n
  local open = '<label for="' .. id .. '" class="sidenote-toggle sidenote-number"></label>'
    .. '<input type="checkbox" id="' .. id .. '" class="sidenote-toggle">'
    .. '<span class="sidenote">'
  local inlines = pandoc.utils.blocks_to_inlines(note.content, { pandoc.LineBreak() })
  local out = { pandoc.RawInline('html', open) }
  for _, el in ipairs(inlines) do table.insert(out, el) end
  table.insert(out, pandoc.RawInline('html', '</span>'))
  return out
end
