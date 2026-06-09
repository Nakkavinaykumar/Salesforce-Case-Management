trigger OrderTrigger on Order__c(after update) {

    if(
        Trigger.isAfter &&Trigger.isUpdate
    ){

        OrderTriggerHandler.afterUpdate(
            Trigger.new,
            Trigger.oldMap
        );
    }
}