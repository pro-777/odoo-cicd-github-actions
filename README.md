# كورس Odoo CI/CD باستخدام GitHub Actions

ملفات كورس **Odoo CI/CD** لـ **مصطفى الهواري**. في الكورس بتبني بإيدك pipeline كامل لمشروع Odoo: من جهازك، لـ GitHub وDocker Hub، لسيرفر فيه stage وproduction، مع backup قبل كل نشر ورجوع لنسخة قديمة في دقيقة.

- الكورس على الموقع: https://havari.me/courses/odoo-cicd-github-actions/
- مسرد المصطلحات: https://havari.me/courses/odoo-cicd-github-actions/glossary/
- القناة على YouTube: https://www.youtube.com/@elhavary

**English below.**

## إزاي تستخدم الـ repo ده

كل درس ليه ملفات بيبقى ليه فولدر في `lessons/`. هات الـ repo مرة واحدة:

```bash
git clone https://github.com/pro-777/odoo-cicd-github-actions.git
```

أو من زرار **Code ← Download ZIP**. وبعدين انسخ فولدر الدرس للمكان اللي الدرس بيقول عليه. مثلًا في الدرس 4:

```bash
cp -R odoo-cicd-github-actions/lessons/04-first-container/my-odoo-app ~/
```

## الدروس

| # | الدرس | الفيديو | الملفات |
|---|---|---|---|
| 1 | [يوم كارثي في Odoo: ليه محتاج CI/CD؟](https://havari.me/courses/odoo-cicd-github-actions/9/) | [YouTube](https://youtu.be/aGscL_nRSSk) | — |
| 2 | [الصورة الكبيرة لـ CI/CD في Odoo](https://havari.me/courses/odoo-cicd-github-actions/10/) | [YouTube](https://youtu.be/UdOHloXCuKg) | — |
| 3 | [المهمة: مشروع CI/CD كامل لشركة Odoo](https://havari.me/courses/odoo-cicd-github-actions/11/) | [YouTube](https://youtu.be/5aTHr5xHfP4) | — |
| 4 | [Odoo 20 على جهازك بأمر واحد مع Docker](https://havari.me/courses/odoo-cicd-github-actions/12/) | [YouTube](https://youtu.be/DBSpjBSb5r8) | [`lessons/04-first-container`](lessons/04-first-container/) |
| 5 | [نضّف الكود قبل الـ commit مع Black وPylint](https://havari.me/courses/odoo-cicd-github-actions/13/) | [YouTube](https://youtu.be/RQlhKGcPmy0) | [`lessons/05-code-quality`](lessons/05-code-quality/) |
| 6 | [أول workflow: GitHub Actions بيفحص كل push](https://havari.me/courses/odoo-cicd-github-actions/14/) | [YouTube](https://youtu.be/REE7jmTgw9E) | [`lessons/06-first-workflow`](lessons/06-first-workflow/) |
| 7 | [الـ Dockerfile: المشروع قطعة واحدة](https://havari.me/courses/odoo-cicd-github-actions/15/) | [YouTube](https://youtu.be/TYMuzBWGp44) | [`lessons/07-docker-image`](lessons/07-docker-image/) |

الدروس الجاية بتنزل واحد ورا التاني، وكل درس بيزوّد الفولدر بتاعه هنا.

## OdooSky

الكورس متاح بدعم من [OdooSky](https://odoosky.cloud)، منصة الـ DevOps automation لـ Odoo من تطوير فريقنا. لو جاي من الكورس ده، ليك فترة تجربة وسيرفر تجربة على حسابنا: https://havari.me/odoosky/

الكورس كامل بيتطبّق من غير المنصة.

## الرخصة

ملفات الـ repo ده تحت رخصة MIT: استخدمها وعدّل عليها في شغلك ومشاريعك، وسيب سطر الحقوق زي ما هو. النص الكامل في [LICENSE](LICENSE).

---

# Odoo CI/CD with GitHub Actions (course files)

Files for **Mostafa Elhavary**'s **Odoo CI/CD** course. The videos are in Egyptian Arabic with English, Spanish and Portuguese subtitles; everything on screen is in English. In the course you build a full pipeline for an Odoo project with your own hands: from your machine, to GitHub and Docker Hub, to a server with stage and production, with a backup before every deployment and a one-minute rollback.

- The course: https://havari.me/en/courses/odoo-cicd-github-actions/
- Glossary: https://havari.me/en/courses/odoo-cicd-github-actions/glossary/
- YouTube: https://www.youtube.com/@elhavary

## How to use this repo

Every lesson that has files gets a folder in `lessons/`. Get the repo once:

```bash
git clone https://github.com/pro-777/odoo-cicd-github-actions.git
```

or use **Code → Download ZIP**. Then copy the lesson folder to where the lesson tells you. For lesson 4:

```bash
cp -R odoo-cicd-github-actions/lessons/04-first-container/my-odoo-app ~/
```

## Lessons

| # | Lesson | Video | Files |
|---|---|---|---|
| 1 | [A Disastrous Day in Odoo: Why You Need CI/CD](https://havari.me/en/courses/odoo-cicd-github-actions/9/) | [YouTube](https://youtu.be/aGscL_nRSSk) | — |
| 2 | [The Big Picture of CI/CD in Odoo](https://havari.me/en/courses/odoo-cicd-github-actions/10/) | [YouTube](https://youtu.be/UdOHloXCuKg) | — |
| 3 | [The Mission: a Full CI/CD Project for an Odoo Company](https://havari.me/en/courses/odoo-cicd-github-actions/11/) | [YouTube](https://youtu.be/5aTHr5xHfP4) | — |
| 4 | [Odoo 20 on Your Machine with One Docker Command](https://havari.me/en/courses/odoo-cicd-github-actions/12/) | [YouTube](https://youtu.be/DBSpjBSb5r8) | [`lessons/04-first-container`](lessons/04-first-container/) |
| 5 | [Clean Code Before Every Commit: Black and Pylint](https://havari.me/en/courses/odoo-cicd-github-actions/13/) | [YouTube](https://youtu.be/RQlhKGcPmy0) | [`lessons/05-code-quality`](lessons/05-code-quality/) |
| 6 | [First Workflow: GitHub Actions Checks Every Push](https://havari.me/en/courses/odoo-cicd-github-actions/14/) | [YouTube](https://youtu.be/REE7jmTgw9E) | [`lessons/06-first-workflow`](lessons/06-first-workflow/) |
| 7 | [The Dockerfile: The Project as One Piece](https://havari.me/en/courses/odoo-cicd-github-actions/15/) | [YouTube](https://youtu.be/TYMuzBWGp44) | [`lessons/07-docker-image`](lessons/07-docker-image/) |

New lessons come out one after another, and each one adds its folder here.

## OdooSky

This course is made available with support from [OdooSky](https://odoosky.cloud), the DevOps automation platform for Odoo by our team. If you come from this course, you get a trial period and a trial server, on us: https://havari.me/en/odoosky/

The whole course works without the platform.

## License

The files in this repo are under the MIT License: use and change them in your own work and projects, and keep the copyright line. The full text is in [LICENSE](LICENSE).
