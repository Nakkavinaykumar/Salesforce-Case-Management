@RestResource(urlMapping='/orders/*')
global with sharing class OrderRestAPI {

    @HttpPost
    global static void createOrder() {

        RestRequest req = RestContext.request;
        RestResponse res = RestContext.response;

        String requestBody =
            req.requestBody.toString();

        try {

            OrderRequestWrapper requestData =
                (OrderRequestWrapper)
                JSON.deserialize(
                    requestBody,
                    OrderRequestWrapper.class
                );

            Id orderId =
                OrderService.createOrder(
                    requestData
                );

            OrderResponseWrapper responseObj =
                new OrderResponseWrapper();

            responseObj.message =
                'Order Created Successfully';

            responseObj.orderId =
                orderId;

            responseObj.status =
                'Success';

            String responseBody =
                JSON.serialize(responseObj);

            res.statusCode = 201;
            res.responseBody =
                Blob.valueOf(responseBody);

            IntegrationLogFuture.createLog(
                requestBody,
                responseBody,
                'Success'
            );

        }
        catch(Exception e){

            String errorResponse =
                '{"error":"'+
                e.getMessage()+
                '"}';

            res.statusCode = 500;

            res.responseBody =
                Blob.valueOf(errorResponse);

            IntegrationLogFuture.createLog(
                requestBody,
                errorResponse,
                'Failed'
            );
        }
    }
}