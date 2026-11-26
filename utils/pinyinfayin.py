#!/Users/swang/myenv/bin/python
from pypinyin import pinyin, lazy_pinyin, Style
import argparse
parser = argparse.ArgumentParser()
parser.add_argument('-t', '--text', metavar='str', type=str, nargs='?', const='', default='', help='chinese text string to find pinyin for')
args = parser.parse_args()
text = args.text

if __name__ == "__main__":
    if text == '': text = "范蠡"

    # 1. Default: tone marks (zhōng)
    res1 = pinyin(text)
    print("pinyin default:%s for %s"%(res1, text))
    # [['fàn'], ['lǐ']]

    # 2. Enable heteronym (show all possible readings)
    res2 = pinyin(text, heteronym=True)
    print("pinyin heteronym:%s for %s"%(res2, text))

    # 3. lazy_pinyin, no tone
    res3 = lazy_pinyin(text)
    print("lazy_pinyin no tone:%s for %s"%(res3, text))
    # ['fan', 'li']

    # 4. Tone number after vowel: TONE3 → fan4 li3
    res4 = lazy_pinyin(text, style=Style.TONE3)
    print("lazy_pinyin TONE3:%s for %s"%(res4, text))

    # 5. First letter only
    res5 = pinyin(text, style=Style.FIRST_LETTER)
    print("first letters:%s for %s"%(res5, text))

    # Join to one string
    joined = " ".join(lazy_pinyin(text, style=Style.TONE))
    print("joined:", joined)
