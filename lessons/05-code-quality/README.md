# الدرس 5: نضّف الكود قبل الـ commit مع Black وPylint

- الفيديو: https://youtu.be/RQlhKGcPmy0
- صفحة الدرس: https://havari.me/courses/odoo-cicd-github-actions/13/

فولدر `my-odoo-app` فيه ملفات الدرس 4، وعليها:
- `.pre-commit-config.yaml`: الفحوصات اللي بتشتغل مع كل commit (المسافات، وملفات YAML، وBlack، وPylint).
- `pyproject.toml`: قرارات الفريق (طول السطر 100 حرف، وتحذيرات Pylint اللي ما تنفعش مع Odoo).
- `requirements-dev.txt`: أدوات التطوير، و`start.sh` بيسطّبها جوه `.venv`.
- نسخة متحدّثة من `start.sh` و`check.sh`.

محتاج Docker وgit وPython 3.10 أو أحدث. انسخ الملفات فوق `my-odoo-app` بتاعك:

```bash
cp -R odoo-cicd-github-actions/lessons/05-code-quality/my-odoo-app/. my-odoo-app/
cd my-odoo-app
git init -b 20.0
./start.sh
```

---

# Lesson 5: Clean Code Before Every Commit: Black and Pylint

- Video: https://youtu.be/RQlhKGcPmy0
- Lesson page: https://havari.me/en/courses/odoo-cicd-github-actions/13/

The `my-odoo-app` folder has the lesson 4 files, plus:
- `.pre-commit-config.yaml`: the checks that run on every commit (spaces, YAML files, Black and Pylint).
- `pyproject.toml`: the team's decisions (100-character lines, and the Pylint warnings that do not fit Odoo).
- `requirements-dev.txt`: the development tools, installed by `start.sh` in `.venv`.
- Updated `start.sh` and `check.sh`.

You need Docker, git and Python 3.10 or newer. Copy the files over your `my-odoo-app`:

```bash
cp -R odoo-cicd-github-actions/lessons/05-code-quality/my-odoo-app/. my-odoo-app/
cd my-odoo-app
git init -b 20.0
./start.sh
```
