namespace db.schema;

entity Order {

    @readonly
    @mandatory
    key OrderNumber            : String(10);

        @mandatory
        DocumentType           : String(4);

        @mandatory
        CompanyCode            : Integer;

        @mandatory
        Supplier               : Association to one Vendor;

        @mandatory
        PurchasingOrganization : String(4);

        @mandatory
        PurchasingGroup        : String(3);

        @mandatory
        @readonly
        CreatedDate            : Date;

        @mandatory
        @readonly
        CreatedBy              : String;
        OrderItem              : Composition of many OrderItem
                                     on OrderItem.OrderNumber = $self;

        @mandatory
        @readonly
        Sent                   : Boolean;
}

entity OrderItem {
    key OrderNumber         : Association to one Order;
    key OrderItemNumber     : Integer;
        MaterialNumber      : Association to one Material;
        MaterialDescription : String;
        Quantity            : Double;
        Unit                : String(2);
        NetPrice            : Double;
        Plant               : String(4);
}

entity Material {
    key MaterialNumber      : String(40);
    key Language            : String(2);
        MaterialDescription : String
}

entity Vendor {
    key Supplier            : String(10);
        SupplierDescription : String;
        CountryRegion       : String(3);
}
