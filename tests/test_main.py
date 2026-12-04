import sys

import py_demo
from py_demo import main


def test_metadata():
    assert py_demo.__name__ == "py_demo"
    assert py_demo.__summary__ == "Minimal Python Project"


def test_main_reads_data_file():
    from py_demo import main

    assert main.main({})["data_from_file"] == "This is some text"


def test_main():
    expected_version = f"{sys.version_info.major}.{sys.version_info.minor}"
    assert main.main({"foo": "bar"}) == {
        "cli_opts": {"foo": "bar"},
        "python_version": expected_version,
        "data_from_file": "This is some text",
    }
