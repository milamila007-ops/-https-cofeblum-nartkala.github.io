#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
Cofeblum — кофейня в городе Нарткала (Кабардино-Балкария)
С возможностью открыть сайт прямо из программы
"""

import time
import sys
import webbrowser
from urllib.request import urlopen
from urllib.error import URLError

# ========== НАСТРОЙКИ (меняйте под себя) ==========
CITY = "Нарткала"
REGION = "Кабардино-Балкария"
COFFEE_SHOP = "Cofeblum"

# 👇 ЗДЕСЬ ВАША РЕАЛЬНАЯ ССЫЛКА НА САЙТ КОФЕЙНИ
# "https://cofeblum-nartkala.github.io
WEBSITE_URL = "https://cofeblum-nartkala.tilda.ws"  # ← пример, замените!

# Запасной вариант: соцсети
INSTAGRAM_URL = "https://instagram.com/cofeblum_nartkala"  # ← тоже пример


# ===================================================

def slow_print(text: str, delay: float = 0.04):
    """Эффект печатной машинки"""
    for char in text:
        sys.stdout.write(char)
        sys.stdout.flush()
        time.sleep(delay)
    print()


def check_website(url: str) -> bool:
    """Проверяет, доступен ли сайт (не упал ли)"""
    try:
        with urlopen(url, timeout=5):
            return True
    except (URLError, Exception):
        return False


def open_website(url: str):
    """Открывает сайт в браузере с проверкой"""
    print(f"\n🌐 Проверяем сайт {COFFEE_SHOP}...")

    if check_website(url):
        print(f"✅ Сайт доступен! Открываю {url}")
        time.sleep(1)
        webbrowser.open(url)
        return True
    else:
        print(f"❌ Сайт {url} временно недоступен.")
        return False


def main():
    # Шапка
    print("\n" + "=" * 55)
    print(f"   ☕ Добро пожаловать в {COFFEE_SHOP} | {CITY}")
    print("=" * 55 + "\n")

    # Рассказ о кофейне
    story = [
        f"🏠 {COFFEE_SHOP} находится в центре {CITY}, ул. Кабардинская, 15",
        "☕ Собственная обжарка зёрен из Эфиопии и Колумбии",
        "🧁 К кофе — хычины, пахлава и домашние пирожные",
        "📚 Wi-Fi, розетки, можно работать с ноутбуком",
        "👨‍🍳 Бариста — победители чемпионата КБР по кофе",
        f"⭐ Рейтинг: 4.9 на картах (отзывы хвалят раф с клубникой)"
    ]

    for line in story:
        slow_print(f"  • {line}")
        time.sleep(0.8)

    # Меню
    print("\n" + "-" * 55)
    print("📋 Меню (цены в рублях):")
    print("-" * 55)

    menu = {
        "1": ("Эспрессо", 120, "двойная порция, 40 мл"),
        "2": ("Капучино", 180, "итальянская подача, 200 мл"),
        "3": ("Латте", 190, "сиропы: карамель, орех, кокос"),
        "4": ("Раф клубничный", 220, "фирменный хит сезона"),
        "5": ("Фильтр V60", 160, "зерно Кения, цитрусовая кислинка")
    }

    for key, (name, price, desc) in menu.items():
        print(f"  {key}. {name:16} — {price:3} ₽  ({desc})")

    # Приём заказа
    print("\n" + "-" * 55)
    choice = input("👉 Ваш выбор (1-5) или 'сайт' для перехода на сайт: ").strip()

    if choice.lower() == 'сайт':
        print("\n🌍 Открываю официальный сайт кофейни...")
        time.sleep(1)
        open_website(WEBSITE_URL)

        # Если сайт не открылся — предложить инстаграм
        print("\n📱 Или подписывайтесь на Instagram:", INSTAGRAM_URL)
        insta_choice = input("Открыть Instagram? (да/нет): ").strip().lower()
        if insta_choice in ['да', 'yes', 'д']:
            webbrowser.open(INSTAGRAM_URL)

    elif choice in menu:
        name, price, desc = menu[choice]
        print(f"\n✅ Заказ принят: {name}")
        print(f"📝 Бариста: «{desc}»")
        print(f"💵 К оплате: {price} ₽")
        print("\n🎵 Ваш кофе готовится под джаз. Спасибо!")

        # После заказа — предложить сайт
        print("\n✨ Хотите перейти на сайт {COFFEE_SHOP} и посмотреть акции?")
        site_choice = input("Открыть сайт? (да/нет): ").strip().lower()
        if site_choice in ['да', 'yes', 'д']:
            open_website(WEBSITE_URL)

    else:
        print("\n❌ Такого пункта нет. Зато у нас есть:")
        print(f"   • Сайт: {WEBSITE_URL}")
        print(f"   • Instagram: {INSTAGRAM_URL}")

    # Финальное сообщение
    print("\n" + "=" * 55)
    print(f"   Спасибо, что заглянули в {COFFEE_SHOP}!")
    print(f"   Ждём вас по адресу: {CITY}, ул. Кабардинская, 15")
    print("=" * 55 + "\n")


if __name__ == "__main__":
    main()
