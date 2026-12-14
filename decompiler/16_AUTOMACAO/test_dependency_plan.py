import unittest
from dependency_plan import resolve

class DependencyResolution(unittest.TestCase):
    def test_unique_and_external(self):
        names={"a.dll":["a.dll"],"b.dll":["b.dll"],"c.dll":["x/c.dll","y/c.dll"]}
        self.assertEqual(resolve("A.DLL",names,{"a.dll"})["resolution"],"selected")
        self.assertEqual(resolve("B.DLL",names,{"a.dll"})["resolution"],"local_not_selected")
        self.assertEqual(resolve("C.DLL",names,set())["resolution"],"ambiguous")
        self.assertEqual(resolve("D.DLL",names,set())["resolution"],"external_unresolved")
