# الدرس 6: أول workflow: GitHub Actions بيفحص كل push

- الفيديو: https://youtu.be/REE7jmTgw9E
- صفحة الدرس: https://havari.me/courses/odoo-cicd-github-actions/14/

فولدر `my-odoo-app` فيه ملفات الدرس 5، وعليها فولدر واحد جديد:
- `.github/workflows/ci.yml`: الـ workflow اللي GitHub Actions بيشغّله مع كل push على `main` أو `20.0`. بيجهّز Python، ويسطّب pre-commit وBlack وPylint، ويشغّل نفس فحوصات جهازك. كل أمر فحص آخره `|| true`، يعني الفحص بينصح وما بيمنعش لحد دلوقتي.

محتاج حساب على GitHub ومفتاح SSH متسجّل عليه (`ssh -T git@github.com` لازم يقولك Hi واسم حسابك). لو عامل clone للـ repo قبل كده اعمل `git pull` جواه. وبعدين من الـ home انسخ فولدر `.github` بس جوه `my-odoo-app` بتاعك:

```bash
cd ~
cp -R odoo-cicd-github-actions/lessons/06-first-workflow/my-odoo-app/.github my-odoo-app/
ls my-odoo-app/.github/workflows
```

لو نزّلت الـ ZIP، الفولدر بيتفك باسم `odoo-cicd-github-actions-main`، فاكتب الاسم ده في أول الأمر بدل `odoo-cicd-github-actions`.

قبل الـ push، اعمل repo فاضي على GitHub اسمه `odoo-app` (New repository، ومن غير README ولا .gitignore ولا license). وبعدين جوه `my-odoo-app`:

```bash
cd my-odoo-app
git add .github
git commit -m "ci: first workflow"
git remote add origin git@github.com:<your-account>/odoo-app.git
git push -u origin 20.0
```

---

# Lesson 6: First Workflow: GitHub Actions Checks Every Push

- Video: https://youtu.be/REE7jmTgw9E
- Lesson page: https://havari.me/en/courses/odoo-cicd-github-actions/14/

The `my-odoo-app` folder has the lesson 5 files, plus one new folder:
- `.github/workflows/ci.yml`: the workflow GitHub Actions runs on every push to `main` or `20.0`. It sets up Python, installs pre-commit, Black and Pylint, and runs the same checks as your machine. Every check command ends with `|| true`, so for now the check advises and does not block.

You need a GitHub account with an SSH key added to it (`ssh -T git@github.com` must answer Hi and your account name). If you cloned the repo before, run `git pull` inside it. Then, from your home folder, copy only the `.github` folder into your `my-odoo-app`:

```bash
cd ~
cp -R odoo-cicd-github-actions/lessons/06-first-workflow/my-odoo-app/.github my-odoo-app/
ls my-odoo-app/.github/workflows
```

If you downloaded the ZIP, it unzips as `odoo-cicd-github-actions-main`, so use that name at the start of the command instead of `odoo-cicd-github-actions`.

Before the push, create an empty repo on GitHub named `odoo-app` (New repository, with no README, .gitignore or license). Then, inside `my-odoo-app`:

```bash
cd my-odoo-app
git add .github
git commit -m "ci: first workflow"
git remote add origin git@github.com:<your-account>/odoo-app.git
git push -u origin 20.0
```
