public with sharing class EWastePickupRequestService {

    @AuraEnabled(cacheable=true)
    public static List<E_Waste_Pickup_Request__c> getCollectedRequests() {

        return [
            SELECT Id, Name, Pickup_Status__c,
                   Waste_Category__c, Waste_Quantity__c,
                   Pickup_Date__c
            FROM E_Waste_Pickup_Request__c
            WHERE Pickup_Status__c = 'Collected'
            ORDER BY CreatedDate DESC
        ];
    }

    @AuraEnabled(cacheable=true)
    public static Integer getTotalPickupRequests() {
        return [SELECT COUNT() FROM E_Waste_Pickup_Request__c];
    }

    @AuraEnabled(cacheable=true)
    public static Integer getPendingPickupRequests() {
        return [
            SELECT COUNT()
            FROM E_Waste_Pickup_Request__c
            WHERE Pickup_Status__c = 'Pending'
        ];
    }

    @AuraEnabled(cacheable=true)
    public static Integer getTotalCollectionCenters() {
        return [SELECT COUNT() FROM Collection_Center__c];
    }

    @AuraEnabled(cacheable=true)
    public static Integer getTotalRecyclingRecords() {
        return [SELECT COUNT() FROM Recycling_Record__c];
    }
}