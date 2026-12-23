"""Offline walkthrough with fictional menu items. No network, credentials or images."""
from pathlib import Path
import json


def cheapest(menu):
    valid = [row for row in menu if type(row.get("price")) is int and row["price"] > 0 and row.get("name")]
    if not valid:
        return "가격을 확인할 수 없습니다. 메뉴판을 다시 확인해 주세요."
    item = min(valid, key=lambda row: row["price"])
    return f'확인된 메뉴 중 {item["name"]}이 가장 저렴합니다. {item["price"]:,}원입니다.'


if __name__ == "__main__":
    menu = json.loads(Path(__file__).with_name("menu.json").read_text(encoding="utf8"))
    assert cheapest([]).startswith("가격을 확인")
    assert cheapest(menu).endswith("3,000원입니다.")
    print(cheapest(menu))
