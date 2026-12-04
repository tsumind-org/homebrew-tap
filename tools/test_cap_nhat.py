"""Kiem tools/cap-nhat.py khong can mang: chi kiem bo loc phien ban/ma bam chong chen ma vao cask.

  python3 -I tools/test_cap_nhat.py
"""
import importlib.util
from pathlib import Path

spec = importlib.util.spec_from_file_location("cap_nhat", Path(__file__).with_name("cap-nhat.py"))
cap_nhat = importlib.util.module_from_spec(spec)
spec.loader.exec_module(cap_nhat)

HOP_LE = ["26.12.0101", "2.4.1-vn.1", "1.0"]
TU_CHOI = ['1"; system("x")', "1.0\n", "", "#{`id`}", "a1", "1 0", "1" * 65]

for v in HOP_LE:
    assert cap_nhat.PHIEN_BAN.fullmatch(v), f"phai nhan: {v!r}"
for v in TU_CHOI:
    assert not cap_nhat.PHIEN_BAN.fullmatch(v), f"phai tu choi: {v!r}"
assert cap_nhat.MA_BAM.fullmatch("0" * 64)
assert not cap_nhat.MA_BAM.fullmatch("0" * 63 + "G")
assert not cap_nhat.MA_BAM.fullmatch("0" * 65)
print("test_cap_nhat: dat")
