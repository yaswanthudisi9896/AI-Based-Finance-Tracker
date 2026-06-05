const { DataTypes } = require('sequelize');
const sequelize = require('../config/database');

const Category = sequelize.define('Category', {
  id: { type: DataTypes.UUID, defaultValue: DataTypes.UUIDV4, primaryKey: true },
  user_id: { type: DataTypes.UUID },
  name: { type: DataTypes.STRING(50), allowNull: false },
  icon: { type: DataTypes.STRING(50) },
  color: { type: DataTypes.STRING(20) },
  type: { type: DataTypes.ENUM('INCOME', 'EXPENSE'), allowNull: false }
}, { tableName: 'categories', timestamps: true, createdAt: 'created_at', updatedAt: false });

module.exports = Category;
