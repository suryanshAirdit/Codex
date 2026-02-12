service API_BUSINESS_PARTNER {
  entity A_BusinessPartner {
    key BusinessPartner  : String(10);
        Customer         : String(10);
        Supplier         : String(10);
        BusinessPartnerFullName : String(255);
        BusinessPartnerName     : String(81);
        CreatedByUser     : String(12);
        CreationDate      : Date;
        BusinessPartnerIsBlocked: Boolean;
  }
}
