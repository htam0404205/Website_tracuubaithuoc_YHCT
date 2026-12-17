from argparse import ArgumentParser
from pathlib import Path

import pandas as pd

DATA = Path(__file__).resolve().parents[1] / "csdl_yhct"
parser = ArgumentParser(description="Thống kê chất lượng bảng liên kết bài thuốc – vị thuốc.")
parser.add_argument("mapping", nargs="?", type=Path, default=DATA / "mapping.csv")
file = parser.parse_args().mapping

df = pd.read_csv(file, dtype=str).fillna("")

print("="*70)
print("FINAL VALIDATION MAPPING")
print("="*70)

print("So dong:", len(df))

print("\nTrangThaiMapping:")
print(df["TrangThaiMapping"].value_counts())

print("\nMa vi thuoc rong:")
print(
    (df["MaDungChungViThuoc"]=="").sum()
)

print("\nThanh phan rong:")
print(
    (df["ThanhPhan_NguyenVan"]=="").sum()
)

print("\nDuplicate mapping:")
print(
    df.duplicated(
        subset=[
            "MaBaiThuocDungChung",
            "MaDungChungViThuoc"
        ]
    ).sum()
)

print("="*70)
