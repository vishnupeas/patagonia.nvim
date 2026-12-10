-- :colorscheme patagonia (follows 'background': dawn when light, dusk when dark).
-- Reloading palette and highlights picks up edits to them without restarting Neovim.
package.loaded["patagonia.palette"] = nil
package.loaded["patagonia.highlights"] = nil
require("patagonia").load()
