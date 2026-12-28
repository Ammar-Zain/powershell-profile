# Disable the automatic profile update, which would overwrite local edits
# (such as the removed vim alias). Running Update-Profile manually still works.
$updateInterval_Override = [int]::MaxValue

# Open files in Notepad++: npp hello.txt
Set-Alias -Name 'npp' -Value 'C:\Program Files\Notepad++\notepad++.exe'

# Open files in Vim: vi hello.txt
Set-Alias -Name 'vi' -Value 'vim'
