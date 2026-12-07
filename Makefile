.PHONY: build up down logs migrate superuser shell push

DOCKER_ID = manthandhote
IMAGE_NAME = nxttrendz-backend
VERSION = v1

push:
    docker tag $(IMAGE_NAME) $(DOCKER_ID)/$(IMAGE_NAME):$(VERSION)
    docker tag $(IMAGE_NAME) $(DOCKER_ID)/$(IMAGE_NAME):latest
    docker push $(DOCKER_ID)/$(IMAGE_NAME):$(VERSION)
    docker push $(DOCKER_ID)/$(IMAGE_NAME):latest
up:
	docker compose up -d --build
setup:
	docker compose up -d --build
	docker compose exec backend python manage.py migrate
build:
	docker compose build
down:
	docker compose down
logs:
	docker compose logs 
shell:
	docker compose exec backend bash
