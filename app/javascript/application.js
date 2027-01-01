// Configure your import map in config/importmap.rb. Read more: https://github.com/rails/importmap-rails
import { startComposers } from "composer"

startComposers()

// The marketing kit's copy buttons run on studio-engine's own controllers. No other
// page here uses one, so no other page loads them.
if (document.querySelector("[data-marketing-kit]")) import("studio/stimulus")
