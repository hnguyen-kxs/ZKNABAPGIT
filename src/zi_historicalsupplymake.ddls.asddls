@AbapCatalog.viewEnhancementCategory: [#PROJECTION_LIST, #UNION]
@AccessControl.authorizationCheck: #CHECK
@EndUserText.label: 'Historical Supply Make - Composite'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
@VDM.viewType: #COMPOSITE
define view entity ZI_HistoricalSupplyMake
  with parameters
    p_days : int2
  as select from    I_ManufacturingOrder     as _Order
    inner join      I_ManufacturingOrderItem as _Item      on _Order.ManufacturingOrder = _Item.ManufacturingOrder
    left outer join I_ProductValuationBasic  as _Valuation on  _Order.BillOfOperationsMaterial = _Valuation.Product
                                                           and _Order.ProductionPlant          = _Valuation.ValuationArea
{
  key _Order.ManufacturingOrder                                as ManufacturingOrder,
  key _Order.ManufacturingOrderItem                            as ManufacturingOrderItem,
  key _Valuation.ValuationArea                                 as ValuationArea,
  key _Valuation.ValuationType                                 as ValuationType,
      _Order.ManufacturingOrderType                            as ManufacturingOrderType,
       @Semantics.quantity.unitOfMeasure: 'ProductionUnit'
      _Order.MfgOrderPlannedTotalQty                           as MfgOrderPlannedTotalQty,
      _Order.ManufacturingOrderCategory                        as ManufacturingOrderCategory,
      _Order.Currency                                          as Currency,
      _Order.ProductionPlant                                   as ProductionPlant,
      _Order.PlanningPlant                                     as PlanningPlant,
      cast(_Order.BillOfOperationsMaterial as abap.char(40))   as BillofOperationsMaterial,
      _Order.BillOfOperationsVariant                           as BillofOperationsVariant,
      _Order.BillOfOperationsType                              as BillOfOperationsType,
      _Order.BillOfOperationsGroup                             as BillOfOperationsGroup, 
      _Order.MfgOrderActualStartDate                           as MfgOrderActualStartDate,
      _Item.MfgOrderItemActualDeliveryDate                     as MfgOrderItemActualDeliveryDate,  
      _Order.MfgOrderPlannedStartDate                          as MfgOrderPlannedStartDate,
      _Order.MfgOrderPlannedEndDate                            as MfgOrderPlannedEndDate, 
      _Order.MfgOrderScheduledStartDate                        as MfgOrderScheduledStartDate,
      _Order.MfgOrderScheduledEndDate                          as MfgOrderScheduledEndDate, 
      _Order.ProductionUnit                                    as ProductionUnit,
      _Order.ObjectInternalID                                  as ObjectInternalID,
       @Semantics.quantity.unitOfMeasure: 'ProductionUnit'
      _Order.MfgOrderConfirmedYieldQty                         as MfgOrderConfirmedYieldQty,
      _Order.Reservation                                       as Reservation,
      cast(_Item.Material as abap.char(40))                    as Product,
      _Item.SalesOrder                                         as SalesOrder,
      _Item.SalesOrderItem                                     as SalesOrderItem,
      _Item.MaterialGoodsReceiptDuration                       as MaterialGoodsReceiptDuration,
       @Semantics.quantity.unitOfMeasure: 'ProductionUnit'
      _Item.MfgOrderItemPlannedTotalQty                        as MfgOrderItemPlannedTotalQty,
      @Semantics.quantity.unitOfMeasure: 'ProductionUnit'
      _Item.MfgOrderItemGoodsReceiptQty                        as MfgOrderItemGoodsReceiptQty,
       @Semantics.amount.currencyCode: 'Currency'
      _Valuation.StandardPrice                                 as StandardPrice,
      _Valuation.PriceUnitQty                                  as PriceUnitQty
      
}
where
      _Item.MfgOrderItemActualDeliveryDate >=( dats_add_days(  $session.system_date, -$parameters.p_days, 'FAIL' ) )

