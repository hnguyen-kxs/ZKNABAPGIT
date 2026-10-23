@AbapCatalog.viewEnhancementCategory: [#PROJECTION_LIST, #UNION]
@AccessControl.authorizationCheck: #MANDATORY
@EndUserText.label: 'Planner Code - Consumption'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType: {serviceQuality: #A, sizeCategory: #S, dataClass: #CUSTOMIZING}
@VDM.viewType: #CONSUMPTION

define view entity ZC_KX_PlannerCode
  as select from ZI_PLANNERCODE
{
  key Plant,
  key MRPController,
      MRPControllerName
}
