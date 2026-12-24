.PHONY: lint build test

setup:
	docker compose build
	docker compose run --rm -e MIX_ENV=test app mix deps.get
	docker compose run --rm -e MIX_ENV=test app mix deps.compile

test:
	docker compose run --rm -e MIX_ENV=test app mix test $(FILE) $(FILTER) --trace

console:
	docker compose run --rm -e MIX_ENV=test app iex -S mix
