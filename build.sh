#!/bin/sh
# Build the site into public/.  Usage: ./build.sh
set -eu
cd "$(dirname "$0")"

out=public
rm -rf "$out"
mkdir -p "$out/posts"
cp -R static "$out/static"

# Anything in posts/ that is not Markdown (images, PDFs) is copied as-is.
(cd posts && find . -type f ! -name '*.md' -exec sh -c 'mkdir -p "../$1/posts/$(dirname "$2")" && cp "$2" "../$1/posts/$2"' _ "$out" {} \;)

common="--metadata-file=site.yaml --template=templates/page.html --lua-filter=filters/sidenotes.lua --shift-heading-level-by=1 --highlight-style=monochrome"

list=$(mktemp)
trap 'rm -f "$list"' EXIT

for md in posts/*.md; do
  [ -e "$md" ] || continue
  slug=$(basename "$md" .md)

  # One line per post: date <TAB> draft-flag <TAB> title (as HTML)
  meta=$(pandoc "$md" --metadata-file=site.yaml --template=templates/meta.txt -t html --mathjax --wrap=none)
  date=$(printf '%s' "$meta" | cut -f1)
  draft=$(printf '%s' "$meta" | cut -f2)
  title=$(printf '%s' "$meta" | cut -f3-)

  if [ -n "$draft" ]; then echo "skip   $md (draft)"; continue; fi

  pandoc "$md" $common --toc --mathjax=https://cdn.jsdelivr.net/npm/mathjax@3.2.2/es5/tex-chtml-full.js -M root=../ -o "$out/posts/$slug.html"
  printf '%s\t<li><time>%s</time> <a href="posts/%s.html">%s</a></li>\n' "$date" "$date" "$slug" "$title" >> "$list"
  echo "built  $md"
done

# Index: index.md (optional intro text) followed by the posts, newest first.
{
  [ -f index.md ] && cat index.md && echo
  echo '<ul class="posts">'
  sort -r "$list" | cut -f2-
  echo '</ul>'
} | pandoc -f markdown $common -M index=true -M pagetitle=index -M numbersections=false -o "$out/index.html"
echo "built  index.html"
