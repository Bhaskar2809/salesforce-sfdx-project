# salesforce-sfdx-project

A simple Salesforce DX project with:
- `HelloService` (Apex): `greet(name)` and `recentAccounts()`, with a test class (`HelloServiceTest`)
- `helloCard` (Lightning Web Component): a name input that shows the greeting and the 5 most recent accounts

## Prerequisites
- [Salesforce CLI](https://developer.salesforce.com/tools/salesforcecli) (`sf`)
- A Salesforce org: a free [Developer Edition](https://developer.salesforce.com/signup) org works

## Deploy to your org
```bash
sf org login web --alias my-org
sf project deploy start --source-dir force-app --target-org my-org
```

## Run the Apex tests
```bash
sf apex run test --target-org my-org --code-coverage --result-format human --wait 10
```

## Use the component
In your org: open **Lightning App Builder**, edit a Home page, and drag **Hello Card** onto it.

## Scratch org (optional)
Requires Dev Hub enabled in your org. Create a `config/project-scratch-def.json`, then:
```bash
sf org create scratch --definition-file config/project-scratch-def.json --alias my-scratch --set-default
sf project deploy start
```
