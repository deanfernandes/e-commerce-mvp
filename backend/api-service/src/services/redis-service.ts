import { createClient } from "redis";
import logger from "./logger-service";

// Minimal interface the app uses (cache, favorites, logout token blacklist).
export interface KeyValueStore {
  isReady: boolean;
  get(key: string): Promise<string | null>;
  setEx(key: string, seconds: number, value: string): Promise<unknown>;
  del(key: string): Promise<unknown>;
}

// In-memory fallback for when no Redis is configured (e.g. free-tier hosting).
// Data is per-instance and lost on restart: fine for a cache, and logout
// blacklists only need to outlive the token's short TTL.
function createMemoryStore(): KeyValueStore {
  const store = new Map<string, { value: string; expiresAt: number }>();

  return {
    isReady: true,
    async get(key) {
      const entry = store.get(key);
      if (!entry) return null;
      if (Date.now() > entry.expiresAt) {
        store.delete(key);
        return null;
      }
      return entry.value;
    },
    async setEx(key, seconds, value) {
      store.set(key, { value, expiresAt: Date.now() + seconds * 1000 });
      return "OK";
    },
    async del(key) {
      return store.delete(key) ? 1 : 0;
    },
  };
}

function createRedisStore(url: string): KeyValueStore {
  const client = createClient({ url });

  client.on("error", (err) => {
    logger.error("Redis Client Error:", err);
  });

  client.on("connect", () => {
    logger.info("Connected to Redis");
  });

  client.on("disconnect", () => {
    logger.warn("Redis client disconnected");
  });

  (async (): Promise<void> => {
    try {
      await client.connect();
    } catch (err) {
      logger.error("Failed to connect to Redis:", err);
    }
  })();

  return client as unknown as KeyValueStore;
}

const redisUrl = process.env.REDIS_URL;

if (!redisUrl) {
  logger.warn("REDIS_URL not set, using in-memory store instead of Redis");
}

const client: KeyValueStore = redisUrl
  ? createRedisStore(redisUrl)
  : createMemoryStore();

export default client;
