import { Kafka, type Producer } from "kafkajs";
import logger from "./logger-service";

const broker = process.env.KAFKA_BROKER;

function createKafkaProducer(brokerAddress: string): Producer {
  const kafka = new Kafka({
    brokers: [brokerAddress],
  });

  const kafkaProducer = kafka.producer();

  (async () => {
    try {
      await kafkaProducer.connect();
      logger.info(`Connected kafka producer`);
    } catch (err) {
      logger.error(`Failed to connect to kafka server: ${err}`);
    }
  })();

  return kafkaProducer;
}

// When no broker is configured (e.g. free-tier hosting without Kafka),
// events are logged and dropped instead of failing the request.
const disabledProducer = {
  send: async ({ topic }: { topic: string }) => {
    logger.info(`Kafka disabled (KAFKA_BROKER not set), skipped "${topic}" event`);
    return [];
  },
} as unknown as Producer;

if (!broker) {
  logger.warn("KAFKA_BROKER not set, Kafka events are disabled");
}

export const producer: Producer = broker
  ? createKafkaProducer(broker)
  : disabledProducer;
