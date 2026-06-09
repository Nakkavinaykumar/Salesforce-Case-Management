@isTest
public class OrderTriggerTest {

    @isTest
    static void testAfterUpdate() {

        // Create Test Order
        Order__c ord = new Order__c(
            Customer_Name__c = 'Vinay',
            Amount__c = 500,
            Status__c = 'Completed',
            External_Id__c = 'EXT001'
        );

        insert ord;

        Test.startTest();

        // Update Status
        ord.Status__c = 'Completed';
        update ord;

        Test.stopTest();

        // Query Again
        Order__c updatedOrder = [
            SELECT Id, Status__c
            FROM Order__c
            WHERE Id = :ord.Id
        ];

        System.assertEquals(
            'Completed',
            updatedOrder.Status__c
        );
    }
}