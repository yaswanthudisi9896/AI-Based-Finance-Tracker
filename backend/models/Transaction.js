const { DataTypes } = require('sequelize');
const sequelize = require('../config/database');

const Transaction = sequelize.define('Transaction', {
  id: { type: DataTypes.UUID, defaultValue: DataTypes.UUIDV4, primaryKey: true },
  user_id: { type: DataTypes.UUID, allowNull: false },
  account_id: { type: DataTypes.UUID },
  category_id: { type: DataTypes.UUID },
  receipt_id: { type: DataTypes.UUID },
  amount: { type: DataTypes.DECIMAL(15, 2), allowNull: false },
  transaction_type: { type: DataTypes.ENUM('INCOME', 'EXPENSE', 'TRANSFER'), allowNull: false },
  merchant_name: { type: DataTypes.STRING(120) },
  description: { type: DataTypes.TEXT },
  payment_method: { type: DataTypes.STRING(50) },
  reference_number: { type: DataTypes.STRING(100) },
  location: { type: DataTypes.TEXT },
  latitude: { type: DataTypes.DECIMAL(10, 7) },
  longitude: { type: DataTypes.DECIMAL(10, 7) },
  transaction_date: { type: DataTypes.DATE, allowNull: false },
  is_recurring: { type: DataTypes.BOOLEAN, defaultValue: false },
  is_flagged: { type: DataTypes.BOOLEAN, defaultValue: false },
  tags: { type: DataTypes.JSON }
}, { tableName: 'transactions', timestamps: true, createdAt: 'created_at', updatedAt: 'updated_at' });

module.exports = Transaction;
