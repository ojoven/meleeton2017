# Mêléeton 2017

The website of **Mêléeton 2017**, the hackathon that brought [The Mêlée](https://themelee.org) back after two years. It took place on 22 and 23 April 2017 in a rural house in Saubrigues (France), one hour from Donostia / San Sebastián.

**Live archive: https://meleeton2017.themelee.org**

![The Mêléeton 2017 website](docs/screenshot.jpg)

## The event

- 25 designers, developers and communicators working together for a weekend. The event sold out.
- Theme: *Give love back to the professional communities*. The projects were tools to make work easier for professionals in our sectors and to help them build collaboration networks. The format was open (websites, mobile apps, games, campaigns, videos…), and the projects followed the open source philosophy.
- Programme: four development sprints, three retrospectives, talks and pizzas, a beer tasting and the Mêlée Night. Also ping-pong, video games, board games, a trampoline, a zip line and a book club.
- The house: 450 m², in the countryside, 1 km from the village, less than two hours from Bilbao and Pamplona.

The site is in Spanish. Read how the weekend went in [Fran's write-up on Medium](https://medium.com/elcomite/meleeton-2017-411f52c1d944). The next edition is in [ojoven/meleeton2019](https://github.com/ojoven/meleeton2019).

## Technology

A static one-page site, built on the [Start Bootstrap Creative](https://startbootstrap.com/) template (MIT licence, see `LICENSE`):

- Bootstrap 3, jQuery, ScrollReveal, Magnific Popup and Font Awesome
- Styles in LESS
- A small PHP backend for the reservation form (no longer used)

```
index.html          the page
.htaccess           browser cache rules (mod_expires)
css/style.css       compiled styles
less/               style sources
js/app.min.js       all scripts in one file: the vendor libraries + js/src/app.js
js/src/             script sources
img/                photos, logos and the social media cards
vendor/             Bootstrap, Font Awesome, jQuery, Magnific Popup, ScrollReveal
video/              video of the weekend (24 s) and its poster image
app/                reservation backend (not published)
quarantine/         files from an earlier version of the page (not published)
docs/               screenshot for this README (not published)
deploy.sh           publishes the site
```

The compiled files (`css/style.css` and `js/app.min.js`) are in the repository. You do not need to build anything to view or publish the site.

To change the styles or the scripts, edit `less/` or `js/src/` and rebuild with Grunt (`Gruntfile.js`). `gulpfile.js` comes from the original template and is not used.

### Reservation form

Until December 2026, the page had a form (first for places, then for the waiting list). It sent the name, the email address and the number of places to `app/reservation.php`. That script sends the request by email with Amazon SES, using the AWS SDK for PHP 3 (installed with Composer in `app/vendor/`).

`app/reservation.php` reads `app/config.php`, which defines `$amazon['key']`, `$amazon['secret']` and `$email`. This file holds credentials, so it is not in the repository.

## View locally

```sh
python3 -m http.server 8000
```

Open http://localhost:8000. Serve the folder over HTTP: the favicon uses an absolute path (`/img/favicon.png`).

## Publish

```sh
./deploy.sh
```

The script sends only the static files that the page uses (`index.html`, `.htaccess`, `css/`, `img/`, `js/app.min.js`, `vendor/` and `video/`) with `rsync --delete`.

- Server: `secondary` (51.38.49.66), the same server as the other themelee.org subdomains. The script uses the SSH host alias `secondary`.
- Folder: `/var/www/html/Meleeton2017`
- Apache: `/etc/apache2/sites-available/Meleeton2017.conf`
- DNS: themelee.org is at DonDominio. A wildcard A record, `*.themelee.org`, points to `51.38.49.66`.
- HTTPS: a Let's Encrypt certificate, made with `sudo certbot --apache -d meleeton2017.themelee.org`. Certbot also added the redirect from HTTP to HTTPS (`Meleeton2017-le-ssl.conf`) and renews the certificate automatically.

To publish somewhere else, set `DEPLOY_TARGET`, for example `DEPLOY_TARGET=user@host:/var/www/meleeton/ ./deploy.sh`.

## Archive notes

The event is over. In December 2026, the booking parts of the page were replaced:

- The header (*SOLD OUT!*, the waiting list button, its form and its note) now has a *Mira cómo fue* button. It scrolls to the new *Así fue* section, which shows the video of the weekend (`video/meleeton2017.mp4`).
- The closing call to action (*Apúntame a la lista de espera*) also goes to the video, without the text about the places.

The reservation backend (`app/`) is not published. It needs AWS credentials, and its 2017 dependencies are not maintained. The rest of the page is as it was in April 2017.
