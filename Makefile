up:
	docker-compose up

new:
	go run github.com/gohugoio/hugo@v0.172.4 new "posts/$(shell date +%F)-$(shell echo $(POST) | sed "s/ /-/g").md"

build:
	docker-compose build
