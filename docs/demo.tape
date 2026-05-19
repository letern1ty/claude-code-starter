# VHS tape — generates an animated demo GIF for the README.
#
# 1. Install VHS:   brew install vhs
# 2. Generate:      vhs docs/demo.tape
# 3. Reference it in README.md:   ![demo](docs/demo.gif)
#
# VHS: https://github.com/charmbracelet/vhs

Output docs/demo.gif

Set FontSize 18
Set Width 1100
Set Height 640
Set Theme "Dracula"
Set Padding 24
Set TypingSpeed 60ms

Type "# Claude Code Starter Kit — set up a machine in one command"
Enter
Sleep 1500ms

Type "# 1. Preview — no changes made"
Enter
Type "./scripts/install.sh --dry-run"
Enter
Sleep 3s

Type "# 2. Apply — backs up your existing config first"
Enter
Type "./scripts/install.sh"
Enter
Sleep 3s

Type "# Done. Restart Claude Code and you're set."
Enter
Sleep 2500ms
