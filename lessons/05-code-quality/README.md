# الدرس 5: نضّف الكود قبل الـ commit مع Black وPylint

- الفيديو: https://youtu.be/RQlhKGcPmy0
- صفحة الدرس: https://havari.me/courses/odoo-cicd-github-actions/13/

فولدر `my-odoo-app` فيه ملفات الدرس 4، وعليها:
- `.pre-commit-config.yaml`: الفحوصات اللي بتشتغل مع كل commit (المسافات، وملفات YAML، وBlack، وPylint).
- `pyproject.toml`: قرارات الفريق (طول السطر 100 حرف، وتحذيرات Pylint اللي ما تنفعش مع Odoo).
- `requirements-dev.txt`: أدوات التطوير، و`start.sh` بيسطّبها جوه `.venv` لما يلاقي الملف ده.

محتاج Docker وgit وPython 3.10 أو أحدث. من الـ home، انسخ الملفات فوق `my-odoo-app` بتاعك، واعمل أول commit:

```bash
cd ~
cp -R odoo-cicd-github-actions/lessons/05-code-quality/my-odoo-app/. my-odoo-app/
cd my-odoo-app
git init -b 20.0
./start.sh
git add .
git commit -m "first commit"
```

---

# Lesson 5: Clean Code Before Every Commit: Black and Pylint

- Video: https://youtu.be/RQlhKGcPmy0
- Lesson page: https://havari.me/en/courses/odoo-cicd-github-actions/13/

The `my-odoo-app` folder has the lesson 4 files, plus:
- `.pre-commit-config.yaml`: the checks that run on every commit (spaces, YAML files, Black and Pylint).
- `pyproject.toml`: the team's decisions (100-character lines, and the Pylint warnings that do not fit Odoo).
- `requirements-dev.txt`: the development tools; `start.sh` installs them in `.venv` when it finds this file.

You need Docker, git and Python 3.10 or newer. From your home folder, copy the files over your `my-odoo-app` and make the first commit:

```bash
cd ~
cp -R odoo-cicd-github-actions/lessons/05-code-quality/my-odoo-app/. my-odoo-app/
cd my-odoo-app
git init -b 20.0
./start.sh
git add .
git commit -m "first commit"
```
