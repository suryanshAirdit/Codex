# CAPM Business Partner App (UI5 + Managed App Router + XSUAA)

This project is a full-stack SAP CAP application that:

- Exposes a CAP service `BusinessPartnerService`.
- Proxies requests to the standard S/4HANA API `API_BUSINESS_PARTNER`.
- Serves a SAPUI5 frontend that displays business partners.
- Is prepared for SAP BTP Cloud Foundry deployment with **managed app router**, **XSUAA**, destination, and HTML5 app repo.

## Structure

- `srv/` CAP service and remote API integration
- `app/businesspartner/` UI5 application
- `mta.yaml` Cloud Foundry deployment descriptor
- `xs-security.json` XSUAA security definition

## Configure S/4 destination

In BTP Destination service, maintain destination `S4HANA_BusinessPartner` with valid URL and OAuth credentials for your S/4 system.

The CAP runtime uses:

- `.cdsrc.json` → `requires.API_BUSINESS_PARTNER.credentials.destination = "S4HANA_BusinessPartner"`

## Local run

```bash
npm install
npm start
```

CAP endpoint:

- `http://localhost:4004/odata/v4/business-partner/BusinessPartners`

## Deploy (Cloud Foundry)

```bash
mbt build -p=cf
cf deploy mta_archives/capm-business-partner_1.0.0.mtar
```

After deployment, assign role collection based on the `Viewer` role template from `xs-security.json`.
