@isTest
private class EWastePickupRequestTriggerTest {

    @isTest
    static void testNegativeQuantityRejected() {

        E_Waste_Pickup_Request__c requestRecord =
            new E_Waste_Pickup_Request__c(
                Pickup_Status__c = 'Pending',
                Waste_Category__c = 'Mobile Phones',
                Waste_Quantity__c = -5,
                Pickup_Date__c = Date.today(),
                Pickup_Location__c = 'Anantapur'
            );

        Test.startTest();

        try {
            insert requestRecord;
            System.assert(false, 'Negative quantity should be rejected.');
        } catch (DmlException e) {
            System.assert(
                e.getMessage().contains('Waste quantity cannot be negative.')
            );
        }

        Test.stopTest();
    }
}