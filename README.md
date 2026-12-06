

# E-Waste Management and Recycling System CRM

A Salesforce-based CRM application designed to manage electronic waste customers, pickup requests, collection centers, and recycling records.

## Project Overview

This project uses Salesforce automation and custom development to streamline the e-waste collection and recycling process.

## Technologies Used

- Salesforce Developer Edition
- Apex Programming
- Lightning Web Components (LWC)
- Salesforce Flow Builder
- SOQL
- Salesforce Reports and Dashboards
- Custom Objects and Fields

## Key Features

### Customer Management
- Manage individual and business customers.
- Maintain customer contact details and addresses.

### Pickup Request Management
- Create and track e-waste pickup requests.
- Manage pickup dates, waste categories, quantities, and statuses.
- Support residential and business pickup record types.

### Collection Center Management
- Maintain collection center information.
- Store center details, capacity, contact information, and center type.

### Recycling Management
- Track recycling records and recycled quantities.
- Maintain recycling methods, costs, and statuses.
- Calculate recycling efficiency using a formula field.

### Automation
- Automatically create a recycling record when a pickup request is marked as Collected using a record-triggered flow.
- Use validation rules and an Apex trigger to prevent negative waste quantities.

### Dashboard and Reports
- Display collected pickup request count.
- View pickup and recycling reports.
- Monitor recycling activities through Salesforce dashboards.

## Salesforce Components

- 4 Custom Objects
- Custom Fields and Record Types
- Validation Rules
- Permission Set
- Apex Classes and Trigger
- Record-Triggered Flow
- Lightning Web Component Dashboard
- Reports and Dashboard

## Project Structure

```text
force-app/
  main/
    default/
      classes/
      flows/
      lwc/
      objects/
      triggers/
      permissionsets/
```

## Prerequisites

- Salesforce CLI
- Visual Studio Code
- Salesforce Extension Pack
- Salesforce Developer Edition Org

## Useful Salesforce CLI Commands

Authorize your Salesforce org:

```bash
sf org login web
```

Retrieve metadata:

```bash
sf project retrieve start
```

Deploy metadata:

```bash
sf project deploy start
```

Open your Salesforce org:

```bash
sf org open
```

## Project Use Case

[View Project Use Case](https://docs.google.com/document/d/1d9tbVdU0l8jSwqXyfGSJAymRH_27J8V5Bm1Qz0HxOkk/edit?tab=t.0)

## Future Enhancements

- Improve dashboard visualizations.
- Add email notifications.
- Automate collection center assignment.
- Add advanced recycling analytics.

## Author

Developed as a Salesforce CRM project.

