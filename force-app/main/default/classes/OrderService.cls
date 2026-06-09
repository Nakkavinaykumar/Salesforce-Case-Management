public with sharing class OrderService {

    public static Id createOrder(OrderRequestWrapper requestData){

        Order__c orderRec = new Order__c();

        orderRec.Customer_Name__c =
            requestData.customerName;

        orderRec.Amount__c =
            requestData.amount;

        orderRec.External_Id__c =
            requestData.externalId;

        orderRec.Status__c = 'Pending';

        insert orderRec;

        return orderRec.Id;
    }
}