@AbapCatalog.viewEnhancementCategory: [#PROJECTION_LIST, #UNION]
@AccessControl.authorizationCheck: #CHECK
@EndUserText.label: 'Historical Supply Make - Consumption'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
@VDM.viewType: #CONSUMPTION
define view entity ZC_KX_HistoricalSupplyMake
  with parameters
    p_days : int2
  as select from ZI_HistoricalSupplyMake( p_days: $parameters.p_days  )
{
  key  ManufacturingOrder,
  key  ManufacturingOrderItem,
       ManufacturingOrderType,
       @Semantics.quantity.unitOfMeasure: 'ProductionUnit'
       MfgOrderPlannedTotalQty,
       ManufacturingOrderCategory,       
       Currency,
       ProductionPlant,
       PlanningPlant,
       BillofOperationsMaterial, 
       BillofOperationsVariant,  
       BillOfOperationsType,
       BillOfOperationsGroup,
       MfgOrderActualStartDate,
       MfgOrderActualEndDate,
       MfgOrderPlannedStartDate,
       MfgOrderPlannedEndDate,
       MfgOrderScheduledStartDate,
       MfgOrderScheduledEndDate,
       ProductionUnit,
       ObjectInternalID,
       @Semantics.quantity.unitOfMeasure: 'ProductionUnit'
       MfgOrderConfirmedYieldQty,
       Reservation,
       SalesOrder,
       SalesOrderItem,   
       MaterialGoodsReceiptDuration,
       @Semantics.quantity.unitOfMeasure: 'ProductionUnit'
       MfgOrderItemPlannedTotalQty, // menge
       @Semantics.quantity.unitOfMeasure: 'ProductionUnit'
       MfgOrderItemGoodsReceiptQty,               
       @Semantics.amount.currencyCode: 'Currency'
       StandardPrice,
       PriceUnitQty
}
