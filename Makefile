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
