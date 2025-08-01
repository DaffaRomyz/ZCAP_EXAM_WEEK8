using MainService as service from '../../srv/services';
annotate service.OrderItem with @(
    UI.LineItem : [
        {
            $Type : 'UI.DataField',
            Value : OrderNumber_OrderNumber,
            Label : '{i18n>OrderNumber}',
        },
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
    ],
    UI.SelectionFields : [
        OrderNumber_OrderNumber,
    ],
    UI.Facets : [
        {
            $Type : 'UI.ReferenceFacet',
            Label : '{i18n>General}',
            ID : 'i18nGeneral',
            Target : '@UI.FieldGroup#i18nGeneral',
        },
        {
            $Type : 'UI.ReferenceFacet',
            Label : '{i18n>Material}',
            ID : 'i18nMaterial',
            Target : '@UI.FieldGroup#i18nMaterial',
        },
    ],
    UI.FieldGroup #i18nGeneral : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Value : OrderNumber_OrderNumber,
            },
            {
                $Type : 'UI.DataField',
                Value : OrderItemNumber,
                Label : '{i18n>OrderItemNumber}',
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
        ],
    },
    UI.FieldGroup #i18nMaterial : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Value : MaterialNumber_MaterialNumber,
                Label : '{i18n>MaterialNumber}',
            },
            {
                $Type : 'UI.DataField',
                Value : MaterialDescription,
                Label : '{i18n>MaterialDescription}',
            },
        ],
    },
    UI.UpdateHidden : true,
    UI.DeleteHidden : true,
);

annotate service.OrderItem with {
    OrderNumber @Common.Label : '{i18n>OrderNumber}'
};

