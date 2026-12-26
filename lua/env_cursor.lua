local quiet = arg[1] == "-q"
local path = quiet and arg[2] or arg[1]
if not path or not io.open(path, "r") then
  if not quiet then io.stderr:write("missing env template\n") end
  os.exit(1)
end
if vim and vim.wo then
  vim.wo.cursorline = not vim.wo.cursorline
end
if not quiet then io.stderr:write("toggled " .. path .. "\n") end