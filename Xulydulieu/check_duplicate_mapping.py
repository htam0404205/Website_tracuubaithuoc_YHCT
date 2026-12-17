from argparse import ArgumentParser
from pathlib import Path

import pandas as pd

DATA = Path(__file__).resolve().parents[1] / "csdl_yhct"
parser = ArgumentParser(description="Xuất các liên kết bài thuốc – vị thuốc bị trùng.")
parser.add_argument("mapping", nargs="?", type=Path, default=DATA / "mapping.csv")
file = parser.parse_args().mapping
output = DATA / "qd3080" / "processed" / "mapping_duplicate_check.csv"

df=pd.read_csv(file,dtype=str).fillna("")

dup=df[
    df.duplicated(
        subset=[
            "MaBaiThuocDungChung",
            "MaDungChungViThuoc"
        ],
        keep=False
    )
]

print("="*70)
print("DUPLICATE DETAIL")
print("="*70)

print(
    dup[
        [
        "MaBaiThuocDungChung",
        "ThanhPhan_NguyenVan",
        "MaDungChungViThuoc",
        "TrangThaiMapping"
        ]
    ].to_string(index=False)
)

output.parent.mkdir(parents=True, exist_ok=True)
dup.to_csv(
    output,
    index=False,
    encoding="utf-8-sig"
)
