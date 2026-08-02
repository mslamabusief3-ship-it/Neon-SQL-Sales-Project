const pool = require("../../src/config/database");

async function getUsers(req, res, next) {
  try {
    const result = await pool.query("SELECT id, name, email, is_active, created_at FROM users ORDER BY id ASC");
    res.status(200).json({ success: true, count: result.rows.length, data: result.rows });
  } catch (error) {
    next(error);
  }
}

async function getUserById(req, res, next) {
  try {
    const id = Number(req.params.id);
    const result = await pool.query("SELECT id, name, email, is_active, created_at FROM users WHERE id = $1", [id]);
    if (result.rows.length === 0) {
      return res.status(404).json({ success: false, message: "User not found" });
    }
    res.status(200).json({ success: true, data: result.rows[0] });
  } catch (error) {
    next(error);
  }
}

async function createUser(req, res, next) {
  try {
    const { name, email, password } = req.body;
    if (!name || !email || !password) {
      return res.status(400).json({ success: false, message: "Name, email, and password are required" });
    }
    const result = await pool.query(
      "INSERT INTO users (name, email, password) VALUES ($1, $2, $3) RETURNING id, name, email, is_active, created_at",
      [name, email, password]
    );
    res.status(201).json({ success: true, message: "User created", data: result.rows[0] });
  } catch (error) {
    if (error.code === "23505") {
      return res.status(409).json({ success: false, message: "Email already exists" });
    }
    next(error);
  }
}

async function updateUserStatus(req, res, next) {
  try {
    const id = Number(req.params.id);
    const { is_active } = req.body;
    if (typeof is_active !== "boolean") {
      return res.status(400).json({ success: false, message: "is_active boolean field is required" });
    }
    const result = await pool.query(
      "UPDATE users SET is_active = $1 WHERE id = $2 RETURNING id, name, email, is_active",
      [is_active, id]
    );
    if (result.rows.length === 0) {
      return res.status(404).json({ success: false, message: "User not found" });
    }
    res.status(200).json({ success: true, message: "User status updated", data: result.rows[0] });
  } catch (error) {
    next(error);
  }
}

module.exports = { getUsers, getUserById, createUser, updateUserStatus };