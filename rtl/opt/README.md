# Optimized design

Empty until the baseline freeze. Then:

```bash
git tag baseline-v1 && git push --tags
cp rtl/baseline/*.v rtl/opt/
sed 's#rtl/baseline/#rtl/opt/#' rtl/baseline/files.f > rtl/opt/files.f
git add rtl/opt && git commit -m "Start optimized design from baseline-v1"
```

Rules:
- Keep the module name, port list and instance names of `Project_Top` identical to the baseline.
- Try each optimization on its own `opt/<idea>` branch; merge only changes that pass the full regression (`make sim DESIGN=opt`) and actually improve area or power.
- Log every change in `docs/opt_log.md`.
