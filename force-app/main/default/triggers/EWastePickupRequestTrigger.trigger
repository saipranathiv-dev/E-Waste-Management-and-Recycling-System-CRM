trigger EWastePickupRequestTrigger
on E_Waste_Pickup_Request__c (before insert, before update) {

    for (E_Waste_Pickup_Request__c request : Trigger.new) {

        if (request.Waste_Quantity__c != null &&
            request.Waste_Quantity__c < 0) {

            request.Waste_Quantity__c.addError(
                'Waste quantity cannot be negative.'
            );
        }
    }
}