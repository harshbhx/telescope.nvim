local make_entry = require "telescope.make_entry"

describe("make_entry", function()
  describe("gen_from_lsp_symbols", function()
    local function make(text)
      local entry_maker = make_entry.gen_from_lsp_symbols { path_display = { "hidden" } }
      return entry_maker { filename = "/tmp/a.lua", lnum = 1, col = 1, text = text }
    end

    it("splits the symbol kind and name", function()
      local entry = make "[Variable] foo"
      assert.are.same("Variable", entry.symbol_type)
      assert.are.same("foo", entry.symbol_name)
    end)

    it("drops an icon prepended to the symbol kind", function()
      local entry = make "[󰀫 Variable] foo"
      assert.are.same("Variable", entry.symbol_type)
      assert.are.same("foo", entry.symbol_name)
      assert.are.same("foo Variable", entry.ordinal)
    end)
  end)
end)
