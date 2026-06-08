@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Sale Register Zone wise'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZI_SALE_ZONE
  as select from    ZI_SALES_REG_ITEM    as bill
    inner join      I_Product            as _Prod     on bill.Material = _Prod.Product
    left outer join I_ProductGroupText_2 as _Prodtext on  _Prod.ProductGroup = _Prodtext.ProductGroup
                                                      and _Prodtext.Language = 'E'

{
  key bill.RegionName            as States,
      bill.BillingDate,
      _Prodtext.ProductGroupName as Brand,
      case
      when _Prodtext.ProductGroupName = 'Debongo' then 'Debongo'
      else
      'VKC Pride' end            as Brands,
      bill.BillingQuantityUnit,
      @Semantics.quantity.unitOfMeasure: 'BillingQuantityUnit'
      bill.InvoiceQty            as InvoiceQty,
      @Semantics.quantity.unitOfMeasure: 'BillingQuantityUnit'
      case
      when
       _Prod.YY1_Numberofpairs_PRD <> '' then
       cast( _Prod.YY1_Numberofpairs_PRD as abap.dec(15,2)  ) * bill.InvoiceQty
       when  _Prod.YY1_Numberofpairs_PRD = '' then
       bill.InvoiceQty end       as PairQty
}
where
  (
       _Prod.ProductType = 'ZSIH'
    or _Prod.ProductType = 'ZMIH'
  )
//where
//  bill.BillingDate = dats_add_days( $session.system_date, -1, 'UNCHANGED' )
