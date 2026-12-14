function Div(el)
  if el.identifier == "refs" then
    local html = pandoc.write(
      pandoc.Pandoc({el}),
      "html"
    )

    html = html:gsub(
      "Maya G%. T%. Ogonah",
      "<strong>Maya G. T. Ogonah</strong>"
    )

    return pandoc.RawBlock("html", html)
  end
end
