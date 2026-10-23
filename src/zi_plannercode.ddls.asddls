@AbapCatalog.viewEnhancementCategory: [#PROJECTION_LIST, #UNION]
@AccessControl.authorizationCheck: #MANDATORY
@EndUserText.label: 'Planner Code'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType: {serviceQuality: #A, sizeCategory: #S, dataClass: #CUSTOMIZING}
@VDM.viewType: #COMPOSITE

define view entity ZI_PLANNERCODE
  as select from I_MRPController
{
  key Plant,
  key MRPController,
      MRPControllerName
}
