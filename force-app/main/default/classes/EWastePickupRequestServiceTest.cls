@IsTest
private class EWastePickupRequestServiceTest {

    @IsTest
    static void testDashboardMethods() {

        E_Waste_Pickup_Request__c collectedRequest =
            new E_Waste_Pickup_Request__c(
                Pickup_Status__c = 'Collected',
                Waste_Category__c = 'Computers',
                Waste_Quantity__c = 10,
                Pickup_Date__c = Date.today(),
                Pickup_Location__c = 'Anantapur'
            );

        E_Waste_Pickup_Request__c pendingRequest =
            new E_Waste_Pickup_Request__c(
                Pickup_Status__c = 'Pending',
                Waste_Category__c = 'Mobile Phones',
                Waste_Quantity__c = 5,
                Pickup_Date__c = Date.today(),
                Pickup_Location__c = 'Anantapur'
            );

        insert new List<E_Waste_Pickup_Request__c>{
            collectedRequest, pendingRequest
        };

        Collection_Center__c center =
            new Collection_Center__c(
                Name = 'Test Recycling Center',
                Center_Address__c = 'Anantapur',
                Center_Type__c = 'Government'
            );

        insert center;

        Recycling_Record__c recycling =
            new Recycling_Record__c(
                E_Waste_Pickup_Request__c = collectedRequest.Id,
                Collection_Center__c = center.Id,
                Recycled_Quantity__c = 10,
                Recycling_Cost__c = 100
            );

        insert recycling;

        Test.startTest();

        List<E_Waste_Pickup_Request__c> collected =
            EWastePickupRequestService.getCollectedRequests();

        Integer totalRequests =
            EWastePickupRequestService.getTotalPickupRequests();

        Integer pendingRequests =
            EWastePickupRequestService.getPendingPickupRequests();

        Integer totalCenters =
            EWastePickupRequestService.getTotalCollectionCenters();

        Integer totalRecycling =
            EWastePickupRequestService.getTotalRecyclingRecords();

        Test.stopTest();

        System.assertEquals(1, collected.size());
        System.assertEquals(2, totalRequests);
        System.assertEquals(1, pendingRequests);
        System.assert(totalRequests >= 1);
        System.assertEquals(1, totalRecycling);
    }
}