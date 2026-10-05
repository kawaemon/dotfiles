-- Polyfill for vim.system() (added in nvim 0.10) on top of vim.fn.jobstart,
-- for nvim versions that don't have it. Only the subset used by kgit.lua is
-- implemented: async call, `text = true`, and the on_exit(res) callback
-- shape ({ code, stdout, stderr }). No SystemObj (:wait/:kill) is returned.

if vim.system then
    return
end

vim.system = function(cmd, opts, on_exit)
    opts = opts or {}

    local stdout_chunks = {}
    local stderr_chunks = {}

    vim.fn.jobstart(cmd, {
        cwd = opts.cwd,
        stdout_buffered = true,
        stderr_buffered = true,
        on_stdout = function(_, data)
            if data then
                stdout_chunks = data
            end
        end,
        on_stderr = function(_, data)
            if data then
                stderr_chunks = data
            end
        end,
        on_exit = function(_, code)
            if on_exit then
                on_exit({
                    code = code,
                    signal = 0,
                    stdout = table.concat(stdout_chunks, "\n"),
                    stderr = table.concat(stderr_chunks, "\n"),
                })
            end
        end,
    })
end
