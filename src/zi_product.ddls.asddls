@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Product'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZI_PRODUCT
  as select from I_Product
  //composition of target_data_source_name as _association_name
{
  key Product,
      case
      when YY1_Numberofpairs_PRD = ''
        then cast( 1 as abap.dec(15,2) )
      else cast( YY1_Numberofpairs_PRD as abap.dec(15,2) )
      end as Pairs
      //  _association_name // Make association public
}
