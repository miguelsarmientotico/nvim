-- Movimientos entre ventanas
vim.keymap.set('', '<C-h>', '<C-w>h', {
  noremap = true,
  silent = true,
  desc = "Movement Window left"
}) -- Movimiento izquierda
vim.keymap.set('', '<C-j>', '<C-w>j', {
  noremap = true,
  silent = true,
  desc = "Movement Window Down",
}) -- Movimiento abajo
vim.keymap.set('', '<C-k>', '<C-w>k', {
  noremap = true,
  silent = true,
  desc = "Movement Window Up",
}) -- Movimiento arriba
vim.keymap.set('', '<C-l>', '<C-w>l', {
  noremap = true,
  silent = true,
  desc = "Movement Window right",
}) -- Movimiento derecha

-- Division de ventanas
vim.keymap.set('', '<C-s>', ':vsplit!<cr>', {
  noremap = true,
  silent = true,
  desc = "Divition"
}) -- Division Ventana
vim.keymap.set('', '<C-S-s>', ':split!<cr>', {
  noremap = true,
  silent = true,
  desc = "Divition"
}) -- Division Ventana

-- Movimiento entre tabs
--vim.keymap.set('', '<leader>tn', ':tabnew<cr>', {
  --noremap = true,
  --silent = true,
  --desc = "New Tab"
--}) -- Nuevo tab
--vim.keymap.set('', '<leader>tc', ':tabclose<cr>', {
  --noremap = true,
  --silent = true,
  --desc = "Remove Tab"
--}) -- Remover tab
--vim.keymap.set('', '<leader>tl', ':tabnext<cr>', {
  --noremap = true,
  --silent = true,
  --desc = "Movement Tab left"
--}) -- Movimiento izquierda
--vim.keymap.set('', '<leader>th', ':tabprevious<cr>', {
  --noremap = true,
  --silent = true,
  --desc = "Movement Tab right",
--}) -- Movimiento derecha

--  Cierra el buffer actual
vim.keymap.set('n', '<leader>bd', ':bd!<cr>', {desc = "Close current buffer" })

--  Refresh el buffer actual
vim.keymap.set('', '<leader>br', ':source %<cr>', { desc = "Source the current file" })

vim.keymap.set('v', '>', '>gv', { desc = "after tab in re-select the same"})
vim.keymap.set('v', '<', '<gv', { desc = "after tab out re-select the same"})

vim.keymap.set('n', 'n', 'nzzzv', { desc = "Goes to the next result on the seach and put the cursor in the middle"})
vim.keymap.set('n', 'N', 'Nzzzv', { desc = "Goes to the prev result on the seach and put the cursor in the middle"})
