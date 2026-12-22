@description('Globally unique name of the web app.')
param webAppName string = 'masterchef'

@description('Azure region for the web app and App Service plan.')
param location string = resourceGroup().location

@description('App Service plan SKU.')
param sku string = 'S1'

resource appServicePlan 'Microsoft.Web/serverfarms@2024-11-01' = {
  name: '${webAppName}-asp'
  location: location
  kind: 'linux'
  sku: {
    name: sku
  }
  properties: {
    reserved: true
  }
}

resource webApp 'Microsoft.Web/sites@2024-11-01' = {
  name: webAppName
  location: location
  kind: 'app,linux'
  properties: {
    serverFarmId: appServicePlan.id
    httpsOnly: true
    siteConfig: {
      linuxFxVersion: 'DOTNETCORE|10.0'
      minTlsVersion: '1.2'
      ftpsState: 'Disabled'
    }
  }
}

output webAppUrl string = 'https://${webApp.properties.defaultHostName}'
