hugo_ver := "v1.168.0"

default: serve-dev

install-hugo TAGS="extended":
  CGO_ENABLED=1 go install -tags {{TAGS}} github.com/gohugoio/hugo@latest

install-hugo-deploy:
  install-hugo "extended,deploy"

serve-dev:
  hugo serve --buildDrafts --disableFastRender
