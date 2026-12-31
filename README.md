the simplest crystal + kemal website there is.

for future use!

```
cp -r crystal my-site
cd my-site
rm -rf .git
cp .env.example .env
shards install
shards run
```

then open http://127.0.0.1:3000

- pages: add a file in `src/views/` and a route in `src/site.cr`
- css, images and js: `public/`
- port and site name: `.env`
- `/health` says ok when it's running

restart it after changing a page, they're built into the program. css doesn't need a restart.

to build the real thing: `shards build --release`
