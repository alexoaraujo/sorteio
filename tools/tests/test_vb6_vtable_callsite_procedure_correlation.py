import unittest
from tools.vb6_vtable_callsite_procedure_correlation import correlate, parse_procedures

class ProcedureCorrelationTests(unittest.TestCase):
    def setUp(self):
        self.listing = """Object: FormA
Private Sub First_Click() Address: 00400000
Public Sub Helper() Address: 00400100
Object: FormB
Private Sub Last_Click() Address: 00400200
"""
        self.inventory = {"target_offset":"0x2B8","candidate_calls":[
            {"call_va":"00400010","receiver_register":"eax","vtable_byte_offset":"0x2B8"},
            {"call_va":"004001FF","receiver_register":"ecx","vtable_byte_offset":"0x2B8"},
            {"call_va":"00400210","receiver_register":"edx","vtable_byte_offset":"0x2B8"},
            {"call_va":"003FFFFF","receiver_register":"eax","vtable_byte_offset":"0x2B8"}]}

    def test_assigns_half_open_listing_intervals_and_object_scope(self):
        r=correlate(self.listing,self.inventory)
        rows=r["callsites"]
        self.assertEqual(rows[0]["procedure_name"],"Sub First_Click()")
        self.assertEqual(rows[0]["object_name"],"FormA")
        self.assertEqual(rows[1]["procedure_name"],"Sub Helper()")
        self.assertEqual(rows[2]["procedure_name"],"Sub Last_Click()")
        self.assertEqual(rows[2]["correlation_status"],"ASSIGNED_BY_LISTING_ENTRY_INTERVAL")
        self.assertEqual(rows[3]["correlation_status"],"NO_PRECEDING_LISTING_PROCEDURE")

    def test_duplicate_entry_is_not_assigned(self):
        listing="Object: X\nPrivate Sub A() Address: 00400000\nPublic Sub B() Address: 00400000\n"
        inv={"candidate_calls":[{"call_va":"00400001"}]}
        self.assertEqual(correlate(listing,inv)["callsites"][0]["correlation_status"],
                         "AMBIGUOUS_DUPLICATE_PROCEDURE_ENTRY")

if __name__ == "__main__":
    unittest.main()
