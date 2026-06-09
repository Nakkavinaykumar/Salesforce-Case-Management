public class OrderSyncQueueable implements Queueable,Database.AllowsCallouts {

    private Set<Id> orderIds;

    public OrderSyncQueueable(Set<Id> orderIds){
        
        this.orderIds = orderIds;
    }

    public void execute(QueueableContext qc){

        List<Order__c> orders =
            [
            SELECT Id,
                   Customer_Name__c,
                   Amount__c,
                   Status__c,
                   External_Id__c
            FROM Order__c
            WHERE Id IN :orderIds
        ];

        HttpRequest req = new HttpRequest();

        req.setEndpoint(
            'https://httpbin.org/post'
        );

        req.setMethod('POST');

        req.setHeader(
            'Content-Type',
            'application/json'
        );

        req.setBody(
            JSON.serialize(orders)
        );

        Http http =new Http();

        HttpResponse res =http.send(req);

System.debug('===== STATUS CODE =====');
System.debug(res.getStatusCode());

System.debug('===== RESPONSE BODY =====');
System.debug(res.getBody());

       
       
    }
}