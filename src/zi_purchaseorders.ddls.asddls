@AbapCatalog.viewEnhancementCategory: [#PROJECTION_LIST, #UNION ]
@AbapCatalog.extensibility.extensible: true
@AccessControl.authorizationCheck: #CHECK
@EndUserText.label: 'Purchase Order'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
@VDM.viewType: #COMPOSITE
define view entity ZI_PurchaseOrders
  as select from    I_PurOrdScheduleLineAPI01 as _PurOrdLine
    inner join      I_PurchaseOrderItemAPI01  as _PurOrdItem on  _PurOrdLine.PurchaseOrder     = _PurOrdItem.PurchaseOrder
                                                             and _PurOrdLine.PurchaseOrderItem = _PurOrdItem.PurchaseOrderItem
    inner join      I_PurchaseOrderAPI01      as _PurOrd     on _PurOrdLine.PurchaseOrder = _PurOrd.PurchaseOrder
    left outer join I_Supplier                as _Supplier   on _PurOrd.Supplier = _Supplier.Supplier
{
  key _PurOrdLine.PurchaseOrder                   as PurchaseOrder,
  key _PurOrdLine.PurchaseOrderItem               as PurchaseOrderItem,
  key _PurOrdLine.PurchaseOrderScheduleLine       as PurchaseOrderScheduleLine,
      _PurOrdLine.ScheduleLineDeliveryDate        as ScheduleLineDeliveryDate,
      _PurOrdLine.SchedLineStscDeliveryDate       as SchedLineStscDeliveryDate,
      @Semantics.quantity.unitOfMeasure: 'PurchaseOrderQuantityUnit'
      _PurOrdLine.ScheduleLineOrderQuantity       as ScheduleLineOrderQuantity,
      @Semantics.quantity.unitOfMeasure: 'PurchaseOrderQuantityUnit'
      _PurOrdLine.RoughGoodsReceiptQty            as RoughGoodsReceiptQty,
      _PurOrdLine.PurchaseOrderQuantityUnit       as PurchaseOrderQuantityUnit,
      @Semantics.quantity.unitOfMeasure: 'PurchaseOrderQuantityUnit'
      _PurOrdLine.MRPRelevantQuantity             as MRPRelevantQuantity,
      @Semantics.quantity.unitOfMeasure: 'PurchaseOrderQuantityUnit'
      _PurOrdLine.StockTransferDeliveredQuantity  as StockTransferDeliveredQuantity,
      @Semantics.quantity.unitOfMeasure: 'PurchaseOrderQuantityUnit'
      _PurOrdLine.ScheduleLineIssuedQuantity      as ScheduleLineIssuedQuantity,
      _PurOrdLine.ProductAvailabilityDate         as ProductAvailabilityDate,

      cast(_PurOrdItem.Material as abap.char(40)) as Material,
      _PurOrdItem.Plant                           as Plant,
      _PurOrdItem.OrderItemQtyToBaseQtyNmrtr      as OrderItemQtyToBaseQtyNmrtr,
      _PurOrdItem.OrderItemQtyToBaseQtyDnmntr     as OrderItemQtyToBaseQtyDnmntr,
      _PurOrdItem.NetPriceQuantity                as NetPriceQuantity,
      _PurOrdItem.PlannedDeliveryDurationInDays   as PlannedDeliveryDurationInDays,
      _PurOrdItem.GoodsReceiptDurationInDays      as GoodsReceiptDurationInDays,
      _PurOrdItem. DocumentCurrency               as DocumentCurrency,
      @Semantics.amount.currencyCode: 'DocumentCurrency'
      _PurOrdItem.NetPriceAmount                  as NetPriceAmount,
      _PurOrdLine.Reservation                     as Reservation,

      _PurOrd.PurchaseOrderType                   as PurchaseOrderType,
      _PurOrd.SupplyingPlant                      as SupplyingPlant,
      _PurOrd.Supplier                            as Supplier,
      case
      when _Supplier.IsBusinessPurposeCompleted = 'X'                   
      then ''
      else _Supplier.SupplierName
      end                                         as SupplierName
}
where
      _PurOrd.PurchasingDocumentDeletionCode     =  ''
  and _PurOrdItem.PurchaseOrderCategory          <> 'A'
  and _PurOrdItem.PurchasingDocumentDeletionCode =  ''
  and _PurOrdItem.IsCompletelyDelivered          =  ''
  and _PurOrdItem.IsFinallyInvoiced              =  ''
  and _PurOrdItem.Material                       <> ''
  and _PurOrdItem.OrderQuantity                  >  0
  and _PurOrdLine.ScheduleLineOrderQuantity      >  0
