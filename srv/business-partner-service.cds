using { API_BUSINESS_PARTNER as ext } from './external/API_BUSINESS_PARTNER';

service BusinessPartnerService @(path: '/business-partner') {
  @readonly
  entity BusinessPartners as projection on ext.A_BusinessPartner;
}
