# ============================================
# ПРОЕКТ: Мой проект
# Makefile для автоматизации задач разработки
# ============================================

PYTHON = uv run
APP_MODULE = src/app:app
PORT = 8000
HOST = 0.0.0.0

.PHONY: help run dev install test lint format clean

.DEFAULT_GOAL := help

# Автоматическая генерация справки из комментариев
# Комментарии для help должны начинаться с ##
help:
	@echo "Доступные команды:"
	@echo ""
	@awk 'BEGIN {FS = ":.*?## "} /^[a-zA-Z_-]+:.*?## / {printf "  \033[36m%-15s\033[0m %s\n", $$1, $$2}' $(MAKEFILE_LIST) | sort
	@echo ""

run: ## Запустить приложение в production режиме
	@echo "Запуск приложения..."
	$(PYTHON) granian --interface asgi --host $(HOST) --port $(PORT) $(APP_MODULE)

dev: ## Запустить приложение в режиме разработки (с авто-перезагрузкой)
	@echo "Запуск в режиме разработки..."
	$(PYTHON) granian --interface asgi --host $(HOST) --port $(PORT) --reload $(APP_MODULE)

install: ## Установить зависимости
	@echo "Установка зависимостей..."
	uv sync

test: ## Запустить тесты
	@echo "Запуск тестов..."
	$(PYTHON) pytest

lint: ## Проверить код линтерами
	@echo "Проверка кода..."
	$(PYTHON) ruff check .
	$(PYTHON) black --check .

format: ## Отформатировать код
	@echo "Форматирование кода..."
	$(PYTHON) ruff check --fix .
	$(PYTHON) black .

clean: ## Очистить временные файлы и кэш Python
	@echo "Очистка временных файлов..."
	find . -type d -name "__pycache__" -exec rm -rf {} +
	find . -type f -name "*.pyc" -delete
	find . -type f -name "*.pyo" -delete
	find . -type f -name ".coverage" -delete
	find . -type d -name "*.egg-info" -exec rm -rf {} +
	find . -type d -name ".pytest_cache" -exec rm -rf {} +
	find . -type d -name ".ruff_cache" -exec rm -rf {} +
	find . -type d -name ".mypy_cache" -exec rm -rf {} +
	rm -rf build/ dist/ .eggs/

migrations: ## Создать новые миграции базы данных
	@echo "Создание миграций..."
	$(PYTHON) alembic revision --autogenerate -m "$(m)"

migrate: ## Применить все миграции базы данных
	@echo "Применение миграций..."
	$(PYTHON) alembic upgrade head

shell: ## Открыть интерактивную Python оболочку с контекстом приложения
	@echo "Запуск интерактивной оболочки..."
	$(PYTHON) python -i -c "from src.app import app; print('Приложение загружено:', app)"
