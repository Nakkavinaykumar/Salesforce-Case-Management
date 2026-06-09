public with sharing class OrderTriggerHandler {

    public static void afterUpdate(List<Order__c> newList, Map<Id,Order__c> oldMap){

        Set<Id> orderIds =new Set<Id>();

        for(Order__c ord : newList){

            Order__c oldOrd =oldMap.get(ord.Id);

            if(
                ord.Status__c !=
                oldOrd.Status__c
            ){

                orderIds.add(ord.Id);
            }
        }

        if(!orderIds.isEmpty()){

            System.enqueueJob(
                new OrderSyncQueueable(
                    orderIds
       System.debug("orderIds"+orderIds);
                )
            );
        }
    }
}
