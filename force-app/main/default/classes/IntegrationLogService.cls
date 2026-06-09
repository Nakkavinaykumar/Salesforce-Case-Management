public class IntegrationLogService {

    public static void createLog(
        String requestBody,
        String responseBody,
        String status
    ){

        Integration_Log__c logRec =
            new Integration_Log__c();

        logRec.Request__c =
            requestBody;

        logRec.Response_Data__c  =
            responseBody;

        logRec.Status__c =
            status;

        insert logRec;
    }
}