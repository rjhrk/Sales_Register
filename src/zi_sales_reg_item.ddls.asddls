@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Item'
@Metadata.ignorePropagatedAnnotations: true
//@UI.presentationVariant: [
//  {
//    sortOrder: [
//      {
//        by: 'BillingDocument'
//      }
//    ],
//    maxItems: 100000
//  }
//]
define root view entity ZI_SALES_REG_ITEM
  as select distinct from I_BillingDocumentItem          as _Item
    inner join            I_BillingDocument              as _Header     on  _Header.BillingDocument     =  _Item.BillingDocument
                                                                        and _Header.BillingDocumentType <> 'S1'
                                                                        and _Header.BillingDocumentType <> 'S2'
    left outer join       I_SalesDocument                as _SalesDoc   on _Item.SalesDocument = _SalesDoc.SalesDocument
    left outer join       ZI_PRODUCT                     as _Prod       on _Prod.Product = _Item.Product
    inner join            I_Plant                        as _Plant      on _Plant.Plant = _Item.Plant
    inner join            I_Address_2                    as _Plantaddr  on _Plantaddr.AddressID = _Plant.AddressID
    inner join            I_RegionText                   as _Text       on  _Text.Country  = _Plantaddr.Country
                                                                        and _Text.Region   = _Plantaddr.Region
                                                                        and _Text.Language = 'E'
    left outer join       I_CustomerGroupText            as _CustGroup  on  _Header.CustomerGroup = _CustGroup.CustomerGroup
                                                                        and _CustGroup.Language   = 'E'
    left outer join       I_ProductGroupText_2           as _ProdGroup  on _Item.ProductGroup = _ProdGroup.ProductGroup
  //                                                                  and _Item.BillingQuantity   <> 0
    inner join            I_ProductPlantBasic            as _ProduPlant on  _ProduPlant.Product = _Item.Product
                                                                        and _ProduPlant.Plant   = _Item.Plant
    inner join            I_Customer                     as _Cust       on _Cust.Customer = _Item.SoldToParty

    left outer join       I_BillingDocumentPartner       as _Partner    on  _Partner.BillingDocument = _Header.BillingDocument
                                                                        and _Partner.PartnerFunction = 'WE'
    left outer join       I_Address_2                    as _ShipAddr   on _Partner.AddressID = _ShipAddr.AddressID
    left outer join       I_Customer                     as _ShipCust   on _Partner.Customer = _ShipCust.Customer
    left outer join       I_RegionText                   as _Shipregion on  _Shipregion.Country  = 'IN'
                                                                        and _ShipAddr.Region     = _Shipregion.Region
                                                                        and _Shipregion.Language = 'E'

    left outer join       I_BillingDocumentItemPrcgElmnt as _ZPRO       on  _ZPRO.BillingDocument         =  _Item.BillingDocument
                                                                        and _ZPRO.BillingDocumentItem     =  _Item.BillingDocumentItem
                                                                        and _ZPRO.ConditionType           =  'ZPRO'
                                                                        and _ZPRO.ConditionInactiveReason <> 'X'

    left outer join       ZI_ZPRO_1                      as _ZPRO1      on  _Item.BillingDocument          =  _ZPRO1.BillingDocument
                                                                        and _Item.BillingDocumentItem      =  _ZPRO1.BillingDocumentItem
                                                                        and _ZPRO1.ConditionType           =  'ZPRO'
                                                                        and _ZPRO1.ConditionInactiveReason <> 'X'


  //    left outer join       ZI_ZPRO_1                      as _ZPRO1      on  _Item.BillingDocument     = _ZPRO1.BillingDocument
  //                                                                        and _Item.BillingDocumentItem = _ZPRO1.BillingDocumentItem
  //                                                                        and _ZPRO.ConditionType       = 'ZPRO'

    left outer join       I_BillingDocumentItemPrcgElmnt as _ZDI        on  _ZDI.BillingDocument     =  _Item.BillingDocument
                                                                        and _ZDI.BillingDocumentItem =  _Item.BillingDocumentItem
                                                                        and _ZDI.ConditionType       =  'ZDI1'
                                                                        and _ZDI.ConditionAmount     <> 0

    left outer join       I_BillingDocumentItemPrcgElmnt as _ZHID       on  _ZHID.BillingDocument     =  _Item.BillingDocument
                                                                        and _ZHID.BillingDocumentItem =  _Item.BillingDocumentItem
                                                                        and _ZHID.ConditionType       =  'ZHID'
                                                                        and _ZHID.ConditionAmount     <> 0

    left outer join       I_BillingDocumentItemPrcgElmnt as _ZLID       on  _ZLID.BillingDocument     =  _Item.BillingDocument
                                                                        and _ZLID.BillingDocumentItem =  _Item.BillingDocumentItem
                                                                        and _ZLID.ConditionType       =  'ZLID'
                                                                        and _ZLID.ConditionAmount     <> 0

    left outer join       I_BillingDocumentItemPrcgElmnt as _JOCG       on  _JOCG.BillingDocument     = _Item.BillingDocument
                                                                        and _JOCG.BillingDocumentItem = _Item.BillingDocumentItem
                                                                        and _JOCG.ConditionType       = 'JOCG'
                                                                        and _JOCG.ConditionAmount     > 0

    left outer join       I_BillingDocumentItemPrcgElmnt as _JOSG       on  _JOSG.BillingDocument     = _Item.BillingDocument
                                                                        and _JOSG.BillingDocumentItem = _Item.BillingDocumentItem
                                                                        and _JOSG.ConditionType       = 'JOSG'
                                                                        and _JOSG.ConditionAmount     > 0

    left outer join       I_BillingDocumentItemPrcgElmnt as _JOIG       on  _JOIG.BillingDocument     = _Item.BillingDocument
                                                                        and _JOIG.BillingDocumentItem = _Item.BillingDocumentItem
                                                                        and _JOIG.ConditionType       = 'JOIG'
                                                                        and _JOIG.ConditionAmount     > 0

    left outer join       ZI_JOURNAL                     as _Acc        on _Item.BillingDocument = _Acc.BillingDocument
{


  key _Header.BillingDocument,
  key _Item.BillingDocumentItem,
      //cast( _item.BillingDocumentItemText as abap.char(10) )  as Reference_Item,
      _Header.YY1_Process_BDH                               as ProcessCode,
      _Header.DocumentReferenceID                           as Reference,
      _Item.BillingDocumentItemText                         as ItemDescription,
      _Header.AssignmentReference                           as Assignment,
      _Header.BillingDocumentDate                           as BillingDate,
      _Header.SalesOrganization                             as SalesOrganization,
      _Header.DistributionChannel                           as DistributionChannel,
      _Header.Division                                      as Division,
      _Header.BillingDocumentType                           as BillingType,
      _Header.SoldToParty,
      _Item.BillToPartyRegion                               as RegionOrder,
      _Item.BillToPartyCountry                              as DestCtryReOrd,


      _ShipCust.CustomerName                                as Shiptoname,
      _ShipAddr.AddressID,
      concat_with_space(
        concat_with_space(
          concat_with_space(
            concat_with_space(
              concat_with_space(
                concat_with_space(
                  concat_with_space(
                    _ShipAddr.HouseNumber,
                    _ShipAddr.StreetName,
                    1
                  ),
                  _ShipAddr.StreetSuffixName1,
                  1
                ),
                _ShipAddr.StreetSuffixName2,
                1
              ),
              _ShipAddr.CityName,
              1
            ),
            _ShipAddr.DistrictName,
            1
          ),
                     concat(upper( _Shipregion.RegionName), ' -'),
      //      _ShipAddr.Region,
          1
        ),
        _ShipAddr.PostalCode,
        1
      )                                                     as Shiptoaddress,
      _ShipCust.TaxNumber3                                  as ShipToGST,
      _Shipregion.RegionName                                as ShipToState,
      //      _SalesDoc.yy1_p
      _SalesDoc.YY1_ParivarOrderNumber_SDH                  as ParivarNumber,
      _SalesDoc.PurchaseOrderByCustomer                     as Remarks,
      _Header.AccountingDocument                            as DocumentNumber,
      _Item.CompanyCode,
      _Header.FiscalYear,
      _Item.Plant,
      _Item.StorageLocation,
      _Item.ProfitCenter,
      _Item.ControllingArea,
      _Item.Batch,
      _Item.Product                                         as Material,
      _Item.BillingQuantityUnit,
      _Text.RegionName,

      @Semantics.quantity.unitOfMeasure: 'BillingQuantityUnit'
      _Item.BillingQuantity                                 as InvoiceQty,

      @Semantics.amount.currencyCode: 'TransactionCurrency'
      _Item.NetAmount                                       as NetValue,
      _Cust.TaxNumber3                                      as TaxNumber,

      _Cust.CustomerName                                    as CustomerName,
      _Item.TransactionCurrency                             as TranscCurrency,
      @Semantics.amount.currencyCode: 'TransactionCurrency'
      _Item.TaxAmount                                       as TaxAmount,

      //  _Header.AccountingDocument                         as JournalEntry,
      // cast( '' as abap.char(15) )                        as ChartofAccounts,
      _ProduPlant.ConsumptionTaxCtrlCode                    as HsnCode,
      //      cast( _item.ControllingArea as abap.char(10) )                             as Material_type,
      cast( _Item.YY1_Pairqty4_BDI as abap.char(10) )       as PairQty,

      _ZPRO1.TransactionCurrency                            as TranCurr,

      @DefaultAggregation: #NONE
      @Semantics.amount.currencyCode: 'TransactionCurrency'
      //      case when _Item.BillingQuantityUnit = 'PAA'  then _ZPRO1.RatePAA
      //         when _Item.BillingQuantityUnit = 'CS' then
      //         _Prod.Pairs * _ZPRO.ConditionRateValue
      //      //         _ZPRO1.RateCV
      //         end                                                as RatePCase,
      case
        when _Item.BillingQuantityUnit = 'PAA'
          then cast( _ZPRO1.RatePAA as abap.dec(15,2) )

        when _Item.BillingQuantityUnit = 'CS'
          then cast(
                 cast( _Prod.Pairs as abap.dec(10,2) ) *
                 cast( _ZPRO.ConditionRateValue as abap.dec(15,2) )
                 as abap.dec(15,2)
               )

        else cast( 0 as abap.dec(15,2) )
      end                                                   as RatePCase,

      cast( _ZPRO.ConditionRateValue  as abap.dec( 13, 2 )) as PairPrice,
      cast( _Item.YY1_MRP4_BDI as abap.char(10) )           as MRP,
      // cast( _Item.ProductGroup as abap.char(10) )        as ProductGroup,
      _ProdGroup.ProductGroupName                           as ProductGroupName,
      //  cast( _Header.CustomerGroup as abap.char(10) )     as CustomerGroup,
      _CustGroup.CustomerGroupName                          as CustomerGroup,
      _ZPRO.TransactionCurrency,
      @DefaultAggregation: #NONE
      @Semantics.amount.currencyCode: 'TransactionCurrency'
      @EndUserText.label: 'BasePrice_ZPRO'
      _ZPRO.ConditionAmount                                 as BasePrice_ZPRO,

      @DefaultAggregation: #NONE
      @Semantics.amount.currencyCode: 'TransactionCurrency'
      _ZDI.ConditionAmount                                  as Discount_ZDI1,

      @DefaultAggregation: #NONE
      @Semantics.amount.currencyCode: 'TransactionCurrency'
      _ZHID.ConditionAmount                                 as HeaderDiscount_ZHID,

      _ZLID.ConditionRateValue                              as ItemDisc_ZLID_Perc,
      @DefaultAggregation: #NONE
      @Semantics.amount.currencyCode: 'TransactionCurrency'
      _ZLID.ConditionAmount                                 as ItemDiscount_ZLID,

      @DefaultAggregation: #NONE
      @Semantics.amount.currencyCode: 'TransactionCurrency'
      _JOCG.ConditionAmount                                 as CGSTAmount,


      @DefaultAggregation: #NONE
      @Semantics.amount.currencyCode: 'TransactionCurrency'
      _JOSG.ConditionAmount                                 as SGSTAmount,

      @DefaultAggregation: #NONE
      @Semantics.amount.currencyCode: 'TransactionCurrency'
      _JOIG.ConditionAmount                                 as IGSTAmount,

      _Acc.NetDueDate                                       as DueDate,
      _Item.TaxCode


}
where
       _Item.BillingQuantity              >  0
  and(
       _Header.BillingDocumentType        <> 'S1'
    or _Header.BillingDocumentType        <> 'S2'
  )
  and  _Header.BillingDocumentIsCancelled <> 'X'
//  _Header.BillingDocument = '0090001963'
