# الدرس 7: الـ Dockerfile: المشروع قطعة واحدة

- الفيديو: https://youtu.be/TYMuzBWGp44
- صفحة الدرس: https://havari.me/courses/odoo-cicd-github-actions/15/

فولدر `my-odoo-app` فيه ملفات الدرس 6، وعليها تلات حاجات جديدة:
- `docker/Dockerfile`: وصفة الـ image بتاعتنا. بتبدأ من `odoo:20.0`، وفيها `HEALTHCHECK` بيسأل Odoo على `/web/health` كل 30 ثانية، وبتغيّر الـ `addons_path` لـ `/opt/odoo_addons`، وآخر سطر فيها `COPY` بينسخ الموديولات لجوه الـ image.
- `.dockerignore`: الحاجات اللي ما بتتبعتش لـ Docker وقت الـ build، زي `.git` و`.venv` و`__pycache__`.
- `docker-compose.local.yml`: متعدّل. بدل `image: odoo:20.0` بقى `build:`، يعني بيبني الـ image من `docker/Dockerfile`. والـ mount بقى على `/opt/odoo_addons`.

ابدأ من `~/my-odoo-app` عند آخر commit في الدرس 6. لو عامل clone للـ repo قبل كده اعمل `git pull` جواه. وبعدين من الـ home انسخ التلات حاجات دول جوه `my-odoo-app` بتاعك (ملف الـ compose الجديد بيتكتب مكان القديم):

```bash
cd ~
cp -R odoo-cicd-github-actions/lessons/07-docker-image/my-odoo-app/docker my-odoo-app/
cp odoo-cicd-github-actions/lessons/07-docker-image/my-odoo-app/.dockerignore my-odoo-app/
cp odoo-cicd-github-actions/lessons/07-docker-image/my-odoo-app/docker-compose.local.yml my-odoo-app/
```

لو نزّلت الـ ZIP، الفولدر بيتفك باسم `odoo-cicd-github-actions-main`، فاكتب الاسم ده في أول كل أمر بدل `odoo-cicd-github-actions`.

بعدين جوه `my-odoo-app` وقّف الـ stack القديم، وابني الـ image وشغّل:

```bash
cd my-odoo-app
./stop.sh
docker compose -f docker-compose.local.yml up --build -d
docker compose -f docker-compose.local.yml ps
```

بعد شوية عمود STATUS في سطر `odoo-local` هيقول `(healthy)`. افتح `localhost:8069` وادخل بـ admin / admin، وMy Module لسه Installed.

وفي الآخر احفظ الشغل في git:

```bash
git add docker .dockerignore docker-compose.local.yml
git commit -m "feat: custom image"
git push
```

---

# Lesson 7: The Dockerfile: Your Project as One Piece

- Video: https://youtu.be/TYMuzBWGp44
- Lesson page: https://havari.me/en/courses/odoo-cicd-github-actions/15/

The `my-odoo-app` folder has the lesson 6 files, plus three new things:
- `docker/Dockerfile`: the recipe for our image. It starts from `odoo:20.0`, has a `HEALTHCHECK` that asks Odoo on `/web/health` every 30 seconds, changes `addons_path` to `/opt/odoo_addons`, and its last line, `COPY`, copies the modules into the image.
- `.dockerignore`: what is not sent to Docker during the build, such as `.git`, `.venv` and `__pycache__`.
- `docker-compose.local.yml`: changed. Instead of `image: odoo:20.0` it now has `build:`, so it builds the image from `docker/Dockerfile`. The mount now points to `/opt/odoo_addons`.

Start from `~/my-odoo-app` at your last lesson 6 commit. If you cloned the repo before, run `git pull` inside it. Then, from your home folder, copy these three into your `my-odoo-app` (the new compose file replaces the old one):

```bash
cd ~
cp -R odoo-cicd-github-actions/lessons/07-docker-image/my-odoo-app/docker my-odoo-app/
cp odoo-cicd-github-actions/lessons/07-docker-image/my-odoo-app/.dockerignore my-odoo-app/
cp odoo-cicd-github-actions/lessons/07-docker-image/my-odoo-app/docker-compose.local.yml my-odoo-app/
```

If you downloaded the ZIP, it unzips as `odoo-cicd-github-actions-main`, so use that name at the start of each command instead of `odoo-cicd-github-actions`.

Then, inside `my-odoo-app`, stop the old stack, build the image and start it:

```bash
cd my-odoo-app
./stop.sh
docker compose -f docker-compose.local.yml up --build -d
docker compose -f docker-compose.local.yml ps
```

After a short while the STATUS column on the `odoo-local` line says `(healthy)`. Open `localhost:8069`, log in with admin / admin, and My Module is still Installed.

Finally, save the work in git:

```bash
git add docker .dockerignore docker-compose.local.yml
git commit -m "feat: custom image"
git push
```
