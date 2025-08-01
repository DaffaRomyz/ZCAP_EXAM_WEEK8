using {db.schema} from '../db/schemas';

service MainService {

            @odata.draft.enabled
    entity Order     as projection on schema.Order
        actions {
            @(
                cds.odata.bindingparameter.name: '_it',
                Common.SideEffects             : {TargetProperties: ['_it/Sent']}
            )
            action SendtoSAPGUI();
        };

    @Common : { SideEffects  : {
        $Type : 'Common.SideEffectsType',
        SourceProperties : [
            MaterialNumber_MaterialNumber
        ],
        TargetProperties : [
            'MaterialDescription',
        ],
    }, }
    entity OrderItem as projection on schema.OrderItem;

    entity Material  as projection on schema.Material
        actions {
            @(
                cds.odata.bindingparameter.name: '_it',
                Common.SideEffects             : {TargetProperties: ['_it/*']}
            )
            action CreateMaterial(Material: String(40) @mandatory, MaterialDescription: String  @Common.Label: 'Material Description'  @UI.MultiLineText  );
    
        };

    entity Vendor    as projection on schema.Vendor
        actions {
            @(
                cds.odata.bindingparameter.name: '_it',
                Common.SideEffects             : {TargetProperties: ['_it/*']}
            )
            action CreateVendor(Supplier: String(10) @mandatory, SupplierDescription: String  @Common.Label: 'Supplier Description'  @UI.MultiLineText  );
    
        };

        
}
