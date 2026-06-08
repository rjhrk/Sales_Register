@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Sales report'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define root view entity ZC_SALES_REG_ITEM
  provider contract transactional_query
  as projection on ZI_SALES_REG_ITEM
{
  key BillingDocument,
  key BillingDocumentItem,
      ProcessCode,
      Reference,
      ItemDescription,
      Assignment,
      BillingDate,
      SalesOrganization,
      DistributionChannel,
      Division,
      BillingType,
      SoldToParty,
      RegionOrder,
      DestCtryReOrd,
      Shiptoname,
      Shiptoaddress,
      ShipToGST,
      ShipToState,
      ParivarNumber,
      Remarks,
      DocumentNumber,
      CompanyCode,
      FiscalYear,
      Plant,
      StorageLocation,
      ProfitCenter,
      ControllingArea,
      Batch,
      Material,
      BillingQuantityUnit,
      @Semantics.quantity.unitOfMeasure: 'BillingQuantityUnit'
      InvoiceQty,
      @Semantics.amount.currencyCode: 'TransactionCurrency'
      NetValue,
      TaxNumber,
      CustomerName,
      TranscCurrency,
      @Semantics.amount.currencyCode: 'TransactionCurrency'
      TaxAmount,
      //  JournalEntry,
      // ChartofAccounts,
      HsnCode,
      PairQty,
      TranCurr,
      @Semantics.amount.currencyCode: 'TransactionCurrency'
      RatePCase,
      PairPrice,
      MRP,
      ProductGroupName,
      CustomerGroup,
      TransactionCurrency,
      @DefaultAggregation: #NONE
      @Semantics.amount.currencyCode: 'TransactionCurrency'
      BasePrice_ZPRO,
      @DefaultAggregation: #NONE
      @Semantics.amount.currencyCode: 'TransactionCurrency'
      Discount_ZDI1,
      @DefaultAggregation: #NONE
      @Semantics.amount.currencyCode: 'TransactionCurrency'
      HeaderDiscount_ZHID,
      ItemDisc_ZLID_Perc,
      @DefaultAggregation: #NONE
      @Semantics.amount.currencyCode: 'TransactionCurrency'
      ItemDiscount_ZLID,
      @DefaultAggregation: #NONE
      @Semantics.amount.currencyCode: 'TransactionCurrency'
      CGSTAmount,
      @DefaultAggregation: #NONE
      @Semantics.amount.currencyCode: 'TransactionCurrency'
      SGSTAmount,
      @DefaultAggregation: #NONE
      @Semantics.amount.currencyCode: 'TransactionCurrency'
      IGSTAmount,

      DueDate,
      TaxCode
}
