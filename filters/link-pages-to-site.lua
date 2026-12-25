-- PDF handouts: point links to other pages and files at the published site.
--
-- Quarto turns `calendar.qmd` into `calendar.html` on the website only.
-- In a PDF the link stays `calendar.qmd`, a file the site does not publish.
-- A link to a file, such as `setup/requirements.txt`, leads nowhere either,
-- because students get the PDF without the file.
-- So this filter rewrites each relative link
-- as the full address of its page or file under `handout-site-url`,
-- which _quarto.yml sets to the website's address.
-- Other links (https:, mailto:, and #anchors on the same page) stay as written.
--
-- Listed for the `pdf` format only, in _quarto.yml,
-- before rule-table-rows.lua, which turns tables into raw LaTeX.

local site_url = nil

-- Join a directory and a relative path, resolving "." and "..".
local function join(dir, target)
  local parts = {}
  for part in (dir .. '/' .. target):gmatch('[^/]+') do
    if part == '..' then
      table.remove(parts)
    elseif part ~= '.' then
      table.insert(parts, part)
    end
  end
  return table.concat(parts, '/')
end

-- The directory of the page being rendered, relative to the project root.
local function page_dir()
  local root = quarto.project.directory
  local input = quarto.doc.input_file
  return pandoc.path.directory(pandoc.path.make_relative(input, root))
end

local function read_site_url(meta)
  local url = meta['handout-site-url']
  if url then
    site_url = pandoc.utils.stringify(url):gsub('/*$', '') .. '/'
  end
end

local function link_to_site(el)
  local target = el.target
  if target:match('^%a[%w+.-]*:') or target:match('^//') then
    return nil
  end
  local path, suffix = target:match('^([^?#]+)(.*)$')
  if not path then
    return nil
  end
  if not site_url then
    error('link-pages-to-site.lua: handout-site-url is not set, for ' .. el.target)
  end
  -- A path that starts with "/" is relative to the project root.
  local dir = path:match('^/') and '' or page_dir()
  local page = join(dir, path):gsub('%.qmd$', '.html')
  el.target = site_url .. page .. suffix
  return el
end

return {
  { Meta = read_site_url },
  { Link = link_to_site },
}
