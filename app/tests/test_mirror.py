import json
from main import transform_word


def test_example_transform():
    input_word = 'fOoBar25'
    expected = '52RAbOoF'
    assert transform_word(input_word) == expected