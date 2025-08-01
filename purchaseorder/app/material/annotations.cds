using MainService as service from '../../srv/services';
annotate service.Material with @(
    UI.LineItem : [
        {
            $Type : 'UI.DataField',
            Value : MaterialNumber,
            Label : '{i18n>MaterialNumber}',
        },
        {
            $Type : 'UI.DataField',
            Value : MaterialDescription,
            Label : '{i18n>MaterialDescription}',
        },
        {
            $Type : 'UI.DataFieldForAction',
            Action : 'MainService.CreateMaterial',
            Label : 'CreateMaterial',
        },
    ],
    UI.SelectionPresentationVariant #table : {
        $Type : 'UI.SelectionPresentationVariantType',
        PresentationVariant : {
            $Type : 'UI.PresentationVariantType',
            Visualizations : [
                '@UI.LineItem',
            ],
        },
        SelectionVariant : {
            $Type : 'UI.SelectionVariantType',
            SelectOptions : [
                {
                    $Type : 'UI.SelectOptionType',
                    PropertyName : Language,
                    Ranges : [
                        {
                            Sign : #I,
                            Option : #EQ,
                            Low : 'EN',
                        },
                    ],
                },
            ],
        },
    },
    UI.Facets : [
        {
            $Type : 'UI.ReferenceFacet',
            Label : '{i18n>General}',
            ID : 'i18nGeneral',
            Target : '@UI.FieldGroup#i18nGeneral',
        },
    ],
    UI.FieldGroup #i18nGeneral : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Value : MaterialNumber,
                Label : '{i18n>MaterialNumber}',
            },
            {
                $Type : 'UI.DataField',
                Value : MaterialDescription,
                Label : '{i18n>MaterialDescription}',
            },
            {
                $Type : 'UI.DataField',
                Value : Language,
                Label : '{i18n>Language}',
            },
        ],
    },
    UI.SelectionFields : [
        Language,
    ],
);

annotate service.Material with {
    Language @Common.Label : '{i18n>Language}'
};

