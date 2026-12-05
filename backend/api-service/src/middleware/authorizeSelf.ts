import { Request, Response, NextFunction } from "express";

// Only allow access to /users/:userId/... routes for the logged-in user's own
// id (admins may access any user). Runs after authenticateJwt.
function authorizeSelf(req: Request, res: Response, next: NextFunction) {
  const role = (req as any).user;
  const tokenUserId = (req as any).userId;

  if (role === "admin" || String(tokenUserId) === req.params.userId) {
    return next();
  }

  return res.status(403).json({ message: "Access denied." });
}

export default authorizeSelf;
