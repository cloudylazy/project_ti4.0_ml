# Диагностика космического аппарата

**project_ti4.0_ml**  
Project for analysing data anomalies in cosmic ship's sensors using ml algorythms

Откройте `start.cmd` двойным щелчком в Windows. В браузере появится JupyterLab с выполненным `satellite.ipynb`. Чтобы пересчитать результаты, выберите **Kernel → Restart Kernel and Run All Cells**. Пока работает JupyterLab, оставьте окно терминала открытым. Для остановки нажмите Ctrl+C в терминале и подтвердите выход.

## Установка на другом компьютере

Скопируйте ноутбук, исходный CSV с исходным именем, `start.cmd`, `pyproject.toml` и `uv.lock` в одну папку. Локальное окружение переносить не нужно. Если uv ещё не установлен, выполните `python -m pip install uv`. Из папки проекта запустите

```powershell
uv sync --locked
uv run --locked python -m jupyterlab satellite.ipynb
```

Для первой установки нужен интернет. Для расчётов достаточно CPU. При открытии в VS Code выберите ядро из `.venv`.

## Содержание

Разделы 1–6 включают исследование данных, подготовку, логистическую регрессию, K-Means, MLP и разбор восьми измерений. Далее идут дополнительные задания A (DBSCAN, §7), C (PCA, §8) и E (1D-CNN, §9). В §10 приведены выводы для исходного CSV. При замене данных текстовые выводы нужно пересмотреть.

Для проверки из командной строки выполните `uv run --locked python -m nbconvert --to notebook --execute --inplace --ExecutePreprocessor.timeout=180 satellite.ipynb`. Команда обновляет сохранённые результаты.
