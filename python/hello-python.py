import logging
logger = logging.getLogger()
logger.setLevel(logging.INFO)

def lambda_handler (event, context):
    message = "Hello {} !".format(event['name'])
    logger.info("Message: {}".format("lambda executed"))
    return {
        'message' : message
    }