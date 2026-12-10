# Records demo.gif and demo.mp4. Run `vhs demo.tape` in this folder, on a clean checkout, after the setup in README.md.
Output "demo.gif"
Output "demo.mp4"

Set Shell "bash"
Set FontSize 20
Set Width 1440
Set Height 1020
Set Margin 30
Set MarginFill "#1e1e2e"
Set Padding 20
Set TypingSpeed 35ms
Set Theme "Catppuccin Mocha"

Hide
Type "export PS1='$ ' && rm -f .testmondata* && git checkout -- shop"
Enter
Type `before() { .venv-before/bin/pytest -p no:cacheprovider --color=yes -v --testmon-noselect "$@" 2>&1 | grep -E 'PASSED|FAILED|stopping|[0-9] (passed|failed)'; }`
Enter
Type `after() { .venv/bin/pytest -p no:cacheprovider --color=yes -v --testmon-noselect "$@" 2>&1 | grep -E 'PASSED|FAILED|stopping|[0-9] (passed|failed)'; }`
Enter
Type "clear"
Enter
Sleep 500ms
Show

Type "# A full passing run records which code each test runs."
Enter
Type ".venv/bin/pytest --testmon -q 2>&1 | tail -1"
Enter
Sleep 2s

Hide
Type "clear"
Enter
Sleep 500ms
Show

Type "# Break the discount: 20% instead of 10%."
Enter
Type "sed -i '' 's|subtotal // 10|subtotal // 5|' shop/discount.py"
Enter
Type "git diff --color -U0 shop | tail -2"
Enter
Type ".venv/bin/pytest --testmon-noselect -q 2>&1 | tail -1"
Enter
Sleep 3s

Hide
Type "clear"
Enter
Sleep 500ms
Show

Type "# Then change the tax code, which has nothing to do with the failure."
Enter
Type `sed -i '' 's|return subtotal \* 8 // 100|rate = 8\n    return subtotal * rate // 100|' shop/tax.py`
Enter
Type "git diff --color -U0 shop/tax.py | tail -3"
Enter
Sleep 1s
Hide
Type "cp .testmondata .testmondata.saved"
Enter
Show
Type "# Before: testmon from main runs the changed tax tests first. The failed tests wait."
Enter
Type "before"
Enter
Sleep 6s

Hide
Type "cp .testmondata.saved .testmondata && clear"
Enter
Sleep 500ms
Show

Type "# After: the tests that failed last time run first."
Enter
Type "after"
Enter
Sleep 8s

Hide
Type "cp .testmondata.saved .testmondata && clear"
Enter
Sleep 500ms
Show

Type "# Why it matters: stop at the first failure with -x, as a fast CI job does."
Enter
Type "# Before:"
Enter
Type "before -x"
Enter
Sleep 5s

Hide
Type "cp .testmondata.saved .testmondata"
Enter
Show
Type "# After:"
Enter
Type "after -x"
Enter
Sleep 8s

Hide
Type "git checkout -- shop && rm -f .testmondata*"
Enter
Sleep 1s
