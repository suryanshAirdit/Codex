const cds = require('@sap/cds');

module.exports = cds.service.impl(async function () {
  const bpApi = await cds.connect.to('API_BUSINESS_PARTNER');
  const { BusinessPartners } = this.entities;

  this.on('READ', BusinessPartners, async req => {
    const query = req.query;
    return bpApi.run(query);
  });
});
