local client = vim.lsp.start_client({
	name = "gurulsp",
	cmd = { "/home/guruorgoru/projects/lsp_server/main" },
	filetypes = { "markdown" },
})

if not client then
	vim.notify("Hey, wheres the client?")
	return
end

print("LSP client started:", client)

vim.api.nvim_create_autocmd("FileType", {
   pattern = "markdown",
   callback = function ()
     print("Attaching LSP client to markdown buffer")
     vim.lsp.buf_attach_client(0, client)
   end
})

if vim.bo.filetype == "markdown" then
  print("Attaching LSP client to current markdown buffer")
  vim.lsp.buf_attach_client(0, client)
end
