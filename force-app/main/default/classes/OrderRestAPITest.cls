@isTest
private class OrderRestAPITest {

    @isTest
    static void testCreateOrderSuccess() {

        RestRequest req = new RestRequest();
        RestResponse res = new RestResponse();

        req.requestURI = '/services/apexrest/orders';
        req.httpMethod = 'POST';

        req.requestBody = Blob.valueOf(
            '{"customerName":"Vinay","amount":5000,"externalId":"EXT-1001"}'
        );

        RestContext.request = req;
        RestContext.response = res;

        Test.startTest();

        OrderRestAPI.createOrder();

        Test.stopTest();

        System.assertEquals(
            201,
            RestContext.response.statusCode
        );

        List<Order__c> orders = [
            SELECT Id,
                   Customer_Name__c,
                   Amount__c,
                   External_Id__c,
                   Status__c
            FROM Order__c
            WHERE External_Id__c = 'EXT-1001'
        ];

        System.assertEquals(
            1,
            orders.size()
        );

        System.assertEquals(
            'Pending',
            orders[0].Status__c
        );
    }

    @isTest
    static void testCreateOrderFailure() {

        RestRequest req = new RestRequest();
        RestResponse res = new RestResponse();

        req.requestURI = '/services/apexrest/orders';
        req.httpMethod = 'POST';

        req.requestBody =
            Blob.valueOf('Invalid JSON');

        RestContext.request = req;
        RestContext.response = res;

        Test.startTest();

        OrderRestAPI.createOrder();

        Test.stopTest();

        System.assertEquals(
            500,
            RestContext.response.statusCode
        );
    }
}