# الدرس 4: Odoo 20 على جهازك بأمر واحد مع Docker

- الفيديو: https://youtu.be/DBSpjBSb5r8
- صفحة الدرس: https://havari.me/courses/odoo-cicd-github-actions/12/

فولدر `my-odoo-app` فيه:
- `docker-compose.local.yml`: اتنين services، `odoo:20.0` و`postgres:16`، والبورت 8069، والـ volumes `odoo_data` و`db_data`.
- `start.sh` و`stop.sh` و`check.sh`: تشغيل وإيقاف وفحص بأمر واحد.
- `odoo_addons/my_module`: الموديول اللي بنسطّبه من Apps.

الحاجة الوحيدة اللي محتاجها هي Docker (على Windows والـ Mac اسمه Docker Desktop، وعلى Linux اسمه Docker Engine). الأوامر دي بتنزّل الـ repo في الـ home وبتنسخ `my-odoo-app` جنبه. ولو نزّلت الـ ZIP من زرار Code، الفولدر بيتفك باسم `odoo-cicd-github-actions-main`، فاكتب الاسم ده بدل `odoo-cicd-github-actions`.

```bash
cd ~
git clone https://github.com/pro-777/odoo-cicd-github-actions.git
cp -R odoo-cicd-github-actions/lessons/04-first-container/my-odoo-app ~/
cd ~/my-odoo-app
./start.sh
```

افتح http://localhost:8069، واعمل قاعدة بيانات، وفعّل الـ developer mode، وسطّب My Module.
- `./stop.sh` بيوقف الـ containers، والبيانات بتفضل في الـ volumes.
- `docker compose -f docker-compose.local.yml down -v` بيمسح الـ volumes، يعني بيمسح البيانات كلها.

---

# Lesson 4: Odoo 20 on Your Machine with One Docker Command

- Video: https://youtu.be/DBSpjBSb5r8
- Lesson page: https://havari.me/en/courses/odoo-cicd-github-actions/12/

The `my-odoo-app` folder has:
- `docker-compose.local.yml`: two services, `odoo:20.0` and `postgres:16`, port 8069, and the `odoo_data` and `db_data` volumes.
- `start.sh`, `stop.sh` and `check.sh`: start, stop and check with one command.
- `odoo_addons/my_module`: the module we install from Apps.

The only thing you need is Docker (Docker Desktop on Windows and Mac, Docker Engine on Linux). These commands get the repo into your home folder and copy `my-odoo-app` next to it. If you downloaded the ZIP from the Code button, the folder unpacks as `odoo-cicd-github-actions-main`, so use that name instead of `odoo-cicd-github-actions`.

```bash
cd ~
git clone https://github.com/pro-777/odoo-cicd-github-actions.git
cp -R odoo-cicd-github-actions/lessons/04-first-container/my-odoo-app ~/
cd ~/my-odoo-app
./start.sh
```

Open http://localhost:8069, create a database, turn on developer mode and install My Module.
- `./stop.sh` stops the containers, and the data stays in the volumes.
- `docker compose -f docker-compose.local.yml down -v` deletes the volumes, which means all the data.
