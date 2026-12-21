local capabilities = require("blink.cmp").get_lsp_capabilities()

vim.lsp.config("jdtls", {
    capabilities = capabilities,
})
vim.lsp.enable("jdtls")

vim.lsp.config("kotlin_language_server", {
    capabilities = capabilities,
})
vim.lsp.enable("kotlin_language_server")
