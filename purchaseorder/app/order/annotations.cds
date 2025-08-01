using MainService as service from '../../srv/services';
annotate service.Order with @(
    UI.LineItem : [
        {
            $Type : 'UI.DataField',
            Value : OrderNumber,
            Label : '{i18n>OrderNumber}',
        },
        {
            $Type : 'UI.DataField',
            Value : DocumentType,
            Label : '{i18n>DocumentType}',
        },
        {
            $Type : 'UI.DataField',
            Value : CreatedDate,
            Label : '{i18n>CreatedDate}',
        },
        {
            $Type : 'UI.DataField',
            Value : Sent,
            Label : '{i18n>Sent}',
        },
        {
            $Type : 'UI.DataFieldForAction',
            Action : 'MainService.SendtoSAPGUI',
            Label : '{i18n>SendToSapGui}',
        },
    ],
    UI.SelectionFields : [
        OrderNumber,
        CreatedDate,
        Sent,
    ],
    UI.HeaderInfo : {
        TypeImageUrl : 'sap-icon://customer-order-entry',
        TypeName : '',
        TypeNamePlural : '',
    },
    UI.Facets : [
        {
            $Type : 'UI.ReferenceFacet',
            Label : '{i18n>General}',
            ID : 'i18nGeneral',
            Target : '@UI.FieldGroup#i18nGeneral',
        },
        {
            $Type : 'UI.ReferenceFacet',
            Label : '{i18n>OrderItems}',
            ID : 'i18nOrderItems',
            Target : 'OrderItem/@UI.LineItem#i18nOrderItems',
        },
    ],
    UI.FieldGroup #i18nGeneral : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Value : OrderNumber,
                Label : '{i18n>OrderNumber}',
            },
            {
                $Type : 'UI.DataField',
                Value : DocumentType,
                Label : '{i18n>DocumentType}',
            },
            {
                $Type : 'UI.DataField',
                Value : CompanyCode,
                Label : '{i18n>CompanyCode}',
            },
            {
                $Type : 'UI.DataField',
                Value : Supplier_Supplier,
                Label : '{i18n>Supplier}',
            },
            {
                $Type : 'UI.DataField',
                Value : PurchasingOrganization,
                Label : '{i18n>PurchasingOrganization}',
            },
            {
                $Type : 'UI.DataField',
                Value : PurchasingGroup,
                Label : '{i18n>PurchasingGroup}',
            },
            {
                $Type : 'UI.DataField',
                Value : CreatedDate,
                Label : '{i18n>CreatedDate}',
            },
            {
                $Type : 'UI.DataField',
                Value : CreatedBy,
                Label : '{i18n>CreatedBy}',
            },
        ],
    },
);

annotate service.Order with {
    OrderNumber @Common.Label : 'OrderNumber'
};

annotate service.Order with {
    CreatedDate @Common.Label : 'CreatedDate'
};

annotate service.Order with {
    Sent @Common.Label : 'Sent'
};

annotate service.OrderItem with @(
    UI.LineItem #i18nOrderItems : [
        {
            $Type : 'UI.DataField',
            Value : OrderItemNumber,
            Label : '{i18n>OrderItemNumber}',
        },
        {
            $Type : 'UI.DataField',
            Value : MaterialNumber_MaterialNumber,
            Label : '{i18n>MaterialNumber}',
        },
        {
            $Type : 'UI.DataField',
            Value : MaterialNumber_Language,
            Label : '{i18n>MaterialNumberLanguage}',
        },
        {
            $Type : 'UI.DataField',
            Value : MaterialDescription,
            Label : '{i18n>MaterialDescription}',
        },
        {
            $Type : 'UI.DataField',
            Value : Quantity,
            Label : '{i18n>Quantity}',
        },
        {
            $Type : 'UI.DataField',
            Value : Unit,
            Label : '{i18n>Unit}',
        },
        {
            $Type : 'UI.DataField',
            Value : NetPrice,
            Label : '{i18n>Netprice}',
        },
        {
            $Type : 'UI.DataField',
            Value : Plant,
            Label : '{i18n>Plant}',
        },
    ]
);

annotate service.Order with {
    Supplier @(
        Common.ValueList : {
            $Type : 'Common.ValueListType',
            CollectionPath : 'Vendor',
            Parameters : [
                {
                    $Type : 'Common.ValueListParameterInOut',
                    LocalDataProperty : Supplier_Supplier,
                    ValueListProperty : 'Supplier',
                },
            ],
            Label : 'Supplier',
        },
        Common.ValueListWithFixedValues : true,
)};

annotate service.Vendor with {
    Supplier @Common.Text : SupplierDescription
};

