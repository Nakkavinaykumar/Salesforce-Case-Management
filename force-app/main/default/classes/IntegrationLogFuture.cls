public class IntegrationLogFuture {

    @future
public static void createLog(
    String requestBody,
    String responseBody,
    String status
){
    try{
        IntegrationLogService.createLog(
            requestBody,
            responseBody,
            status
        );
    }
    catch(Exception e){
        System.debug(
            'Integration Log Error: ' +
            e.getMessage()
        );
    }

}
}