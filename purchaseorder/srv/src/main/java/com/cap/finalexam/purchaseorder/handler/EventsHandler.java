package com.cap.finalexam.purchaseorder.handler;

import java.time.LocalDate;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;

import com.sap.cds.ql.Insert;
import com.sap.cds.ql.Select;
import com.sap.cds.ql.Update;
import com.sap.cds.ql.cqn.CqnInsert;
import com.sap.cds.ql.cqn.CqnSelect;
import com.sap.cds.ql.cqn.CqnUpdate;
import com.sap.cds.services.ServiceException;
import com.sap.cds.services.cds.CdsDeleteEventContext;
import com.sap.cds.services.cds.CqnService;
import com.sap.cds.services.draft.DraftNewEventContext;
import com.sap.cds.services.handler.EventHandler;
import com.sap.cds.services.handler.annotations.After;
import com.sap.cds.services.handler.annotations.Before;
import com.sap.cds.services.handler.annotations.On;
import com.sap.cds.services.handler.annotations.ServiceName;
import com.sap.cds.services.persistence.PersistenceService;

// import cds.gen.mainservice.CreateMaterialContext;
import cds.gen.mainservice.Material;
import cds.gen.mainservice.MaterialCreateMaterialContext;
import cds.gen.mainservice.Material_;
import cds.gen.mainservice.Order;
import cds.gen.mainservice.OrderSendtoSAPGUIContext;
import cds.gen.mainservice.Order_;
import cds.gen.mainservice.Vendor;
import cds.gen.mainservice.VendorCreateVendorContext;
import cds.gen.mainservice.Vendor_;

@Component
@ServiceName("MainService")
public class EventsHandler implements EventHandler {
    
    @Autowired
    private PersistenceService db;

    @Before
    public void beforeNewDraftOrder(DraftNewEventContext context, Order order) {
        CqnSelect selectSql = Select.from(Order_.CDS_NAME).columns(c -> c.get("OrderNumber")).orderBy(o -> o.get("OrderNumber").desc());
        Optional<Order> lastOrder = db.run(selectSql).first(Order.class);
        if (lastOrder.isPresent()) {
            String id_last = lastOrder.get().getOrderNumber();
            Long id_int = Long.parseLong(id_last);
            String id = String.valueOf(id_int + 1) ;
            order.setOrderNumber(id);
        } else {
            order.setOrderNumber("4500000001");
        }

        order.setCreatedDate(LocalDate.now());
        order.setCreatedBy("49223");
        order.setDocumentType("NB");
    };

    @Before(event = CqnService.EVENT_DELETE, entity = Material_.CDS_NAME)
    public void afterDeleteMaterial(CdsDeleteEventContext context) {
    }

    @On(event = OrderSendtoSAPGUIContext.CDS_NAME, entity = Order_.CDS_NAME)
    public void SendtoSAPGUI(OrderSendtoSAPGUIContext context) {
        Order order = db.run(context.getCqn()).single(Order.class);

        order.setSent(true);

        CqnUpdate updateSql = Update.entity(Order_.CDS_NAME).entry(order);
        db.run(updateSql);

        context.getMessages().success("Order Sent Success");
        context.setCompleted();
    }




    @Before(event = MaterialCreateMaterialContext.CDS_NAME, entity =  Material_.CDS_NAME)
    public void beforeCreateMaterial(MaterialCreateMaterialContext context) {
        CqnSelect selectSql = Select.from(Material_.CDS_NAME).where(w -> w.get("MaterialNumber").eq(context.getMaterial()));
        Optional<Material> material = db.run(selectSql).first(Material.class);    
        if (material.isPresent()) {
            throw new ServiceException("Error : Material Number Already Exist");
        }
    }

    @On(event = MaterialCreateMaterialContext.CDS_NAME, entity =  Material_.CDS_NAME)
    public void CreateMaterial(MaterialCreateMaterialContext context) {
        Material material = Material.create();

        material.setMaterialNumber(context.getMaterial());
        material.setLanguage("EN");
        material.setMaterialDescription(context.getMaterialDescription());

        CqnInsert insertSql = Insert.into(Material_.CDS_NAME).entry(material);
        db.run(insertSql);

        context.getMessages().success("Material Created");
        context.setCompleted();
    }

    @Before(event =  VendorCreateVendorContext.CDS_NAME, entity = Vendor_.CDS_NAME)
    public void beforeCreateVendor(VendorCreateVendorContext context) {
        CqnSelect selectSql = Select.from(Vendor_.CDS_NAME).where(w -> w.get("Supplier").eq(context.getSupplier()));
        Optional<Vendor> vendor = db.run(selectSql).first(Vendor.class);    
        if (vendor.isPresent()) {
            throw new ServiceException("Error : Vendor Number Already Exist");
        }
    }

    @On(event =  VendorCreateVendorContext.CDS_NAME, entity = Vendor_.CDS_NAME)
    public void CreateVendor(VendorCreateVendorContext context) {
        Vendor vendor = Vendor.create();

        vendor.setSupplier(context.getSupplier());
        vendor.setSupplierDescription(context.getSupplierDescription());
        vendor.setCountryRegion("ID");

        CqnInsert insertSql = Insert.into(Vendor_.CDS_NAME).entry(vendor);
        db.run(insertSql);

        context.getMessages().success("Vendor Created");
        context.setCompleted();
    }
}
