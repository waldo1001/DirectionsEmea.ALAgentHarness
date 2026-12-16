tableextension 50101 "DIR Customer" extends Customer
{
    fields
    {
        field(50100; "Preferred Carrier"; Code[20]) // missing configured prefix
        {
            Caption = 'Preferred Carrier';
            DataClassification = CustomerContent;
            TableRelation = "DIR Carrier";
        }
        field(50101; "Preferred Carrier PTE"; Text[100]) // suffix instead of configured prefix
        {
            Caption = 'Carrier Note';
            DataClassification = CustomerContent;
        }
    }

    procedure CheckPreferredCarrierPTE() // suffix instead of configured prefix
    begin
    end;
}
