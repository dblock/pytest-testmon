# Failed Tests First Demo

A small shop library with eight tests. It shows `--testmon-noselect` running the tests that failed last time first, before and after this change.

![Failed tests run first](demo.gif)

The recording ([MP4](demo.mp4)) runs the suite once, then breaks the discount, so two tests fail. Then it changes the tax code, which affects other tests. Testmon from `main` runs the tax tests first and the failed discount tests late. With this change the failed tests run first, and a run that stops at the first failure stops after one test instead of six.

## Setup

From the root of this checkout, install this branch and upstream `main` side by side:

```sh
cd demos/failed-first
uv venv -p 3.11 .venv && uv pip install -p .venv -e ../..
uv venv -p 3.11 .venv-before && uv pip install -p .venv-before "pytest-testmon @ git+https://github.com/tarpas/pytest-testmon@main"
```

## 1. Record a Baseline

```sh
.venv/bin/pytest --testmon -q
```

## 2. Break the Discount

```sh
sed -i '' 's|subtotal // 10|subtotal // 5|' shop/discount.py
.venv/bin/pytest --testmon-noselect -q
```

Two discount tests fail, and testmon remembers it.

## 3. Change Unrelated Code

```sh
sed -i '' 's|return subtotal \* 8 // 100|rate = 8\n    return subtotal * rate // 100|' shop/tax.py
cp .testmondata .testmondata.saved
```

## 4. Compare the Order

Each run records its results, so restore the saved data between them.

```sh
.venv-before/bin/pytest --testmon-noselect -v
cp .testmondata.saved .testmondata
.venv/bin/pytest --testmon-noselect -v
```

Before, the tests of the changed tax code run first and the two failed tests run late. After, the failed tests run first, then the tests of the changed code.

## 5. Fail Fast

Stop at the first failure with `-x`, as a fast CI job does. Restore the saved data before each run.

```sh
cp .testmondata.saved .testmondata
.venv-before/bin/pytest --testmon-noselect -x
cp .testmondata.saved .testmondata
.venv/bin/pytest --testmon-noselect -x
```

Before, five passing tests run before the failure shows up. After, the first test that runs is the one that failed last time, so the run stops after one test.

## Recording

Run `vhs demo.tape` in this folder, with the setup above done and a clean checkout.
