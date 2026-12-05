export const enum REDIS_KEYS {
  PRODUCTS = "products",
  FAVORITES = "favorites",
}

// Same key the cache middleware builds for GET /users/:userId/favorites
// (cache(REDIS_KEYS.FAVORITES, false, true) keys on req.params = { userId }).
export const favoritesCacheKey = (userId: string | number): string =>
  `${REDIS_KEYS.FAVORITES}:params=${JSON.stringify({ userId: String(userId) })}`;
