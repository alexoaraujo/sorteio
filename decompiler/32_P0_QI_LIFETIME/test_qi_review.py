import unittest
from qi_review import backward
class Tests(unittest.TestCase):
    def test_reverse_cycle(self):
        self.assertEqual(backward({3:{2},2:{1,3}},3),({1,2,3},False))
    def test_reverse_budget(self):
        self.assertEqual(backward({3:{2},2:{1}},3,2),({2,3},True))
    def test_no_predecessor(self):
        self.assertEqual(backward({},7),({7},False))
if __name__=="__main__":unittest.main()
