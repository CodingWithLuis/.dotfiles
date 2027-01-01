local markdown_config = {
    template = "eisvogel",
    syntax_highlighting = "tango",
    number_sections = true,
    pdf_engine = "xelatex",
}

vim.api.nvim_create_user_command("MarkdownCompile", function(opts)
    local file = vim.fn.expand("%:p")

    if file == "" or vim.fn.filereadable(file) ~= 1 then
        vim.notify("No valid Markdown file selected", vim.log.levels.ERROR)
        return
    end

    local format = opts.fargs[1] or "pdf"
    local output = vim.fn.expand("%:p:r") .. "." .. format

    local command = {
        "pandoc",
        file,
        "-o", output,
    }

    -- Default template
    if markdown_config.template ~= "" then
        table.insert(command, "--template=" .. markdown_config.template)
    end

    -- Default syntax highlighting
    if markdown_config.syntax_highlighting ~= "" then
        table.insert(command, "--syntax-highlighting=" .. markdown_config.syntax_highlighting)
    end

    -- Default section numbering
    if markdown_config.number_sections then
        table.insert(command, "--number-sections")
    end

    -- Default PDF engine
    if format == "pdf" then
        table.insert(command, "--pdf-engine=" .. markdown_config.pdf_engine)
    end

    -- User overrides (last arguments take precedence)
    for i = 2, #opts.fargs do
        table.insert(command, opts.fargs[i])
    end

    vim.notify("Compiling " .. vim.fn.fnamemodify(file, ":t") .. "...")

    vim.fn.jobstart(command, {
        on_exit = function(_, code)
            vim.schedule(function()
                if code == 0 then
                    vim.notify("Generated: " .. output, vim.log.levels.INFO)
                else
                    vim.notify("Pandoc compilation failed", vim.log.levels.ERROR)
                end
            end)
        end,
    })
end, {
    nargs = "*",
    complete = function()
        return { "pdf", "docx", "html", "epub" }
    end,
})
