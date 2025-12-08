export def build [] {
  $'<style>(open style.css)</style><div class="color-scheme-wrapper">'
  | append (
   open iframe.md
    | split row "\n---\n"
    | enumerate
    | each {||$'<pg id="p($in.index)">($in.item|comrak --gfm)<a href="#p(($in.index) + 1)">></a></pg>'}
  )
  | to text
  | save -f index.html
} 
