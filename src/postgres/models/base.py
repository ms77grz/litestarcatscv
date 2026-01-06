from advanced_alchemy.base import UUIDAuditBase


class Base(UUIDAuditBase):
    """Общий базовый класс для всех моделей."""

    __abstract__ = True
