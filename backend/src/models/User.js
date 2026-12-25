const mongoose = require('mongoose');
const bcrypt = require('bcryptjs');

const userSchema = new mongoose.Schema(
  {
    name: {
      type: String,
      required: true,
      trim: true,
      minlength: 2,
      maxlength: 80,
    },
    email: {
      type: String,
      required: true,
      unique: true,
      lowercase: true,
      trim: true,
      index: true,
    },
    passwordHash: {
      type: String,
      select: false,
    },
    role: {
      type: String,
      enum: ['user', 'moderator', 'admin'],
      default: 'user',
    },
    provider: {
      type: String,
      enum: ['email', 'google'],
      default: 'email',
    },
    avatar: {
      type: String,
      default: '🪷',
      maxlength: 16,
    },
    learningLevel: {
      type: String,
      enum: ['Beginner', 'Intermediate', 'Advanced'],
      default: 'Beginner',
    },
    favouriteStyles: {
      type: [String],
      default: ['Garba', 'Flamenco'],
    },
    isEmailVerified: {
      type: Boolean,
      default: false,
    },
    isActive: {
      type: Boolean,
      default: true,
    },
    otpCodeHash: {
      type: String,
      select: false,
    },
    otpExpiresAt: {
      type: Date,
      select: false,
    },
    notificationPrefs: {
      masterEnabled: { type: Boolean, default: true },
      daily: { type: Boolean, default: true },
      tutorial: { type: Boolean, default: true },
      discovery: { type: Boolean, default: true },
      quiz: { type: Boolean, default: true },
      event: { type: Boolean, default: true },
      dailyReminderTime: { type: String, default: '18:30' },
    },
    privacyPrefs: {
      defaultPostVisibility: {
        type: String,
        enum: ['Public', 'Followers', 'Private'],
        default: 'Public',
      },
      allowComments: { type: Boolean, default: true },
      autoHideReported: { type: Boolean, default: true },
      wifiOnlyOffline: { type: Boolean, default: true },
      deviceOnlyOffline: { type: Boolean, default: true },
    },
    lastSyncedAt: {
      type: Date,
      default: Date.now,
    },
  },
  { timestamps: true }
);

userSchema.methods.comparePassword = async function comparePassword(plain) {
  if (!this.passwordHash) return false;
  return bcrypt.compare(plain, this.passwordHash);
};

userSchema.methods.toSafeJSON = function toSafeJSON() {
  return {
    id: this._id.toString(),
    name: this.name,
    email: this.email,
    role: this.role,
    provider: this.provider,
    avatar: this.avatar,
    learningLevel: this.learningLevel,
    favouriteStyles: this.favouriteStyles,
    isEmailVerified: this.isEmailVerified,
    notificationPrefs: this.notificationPrefs,
    privacyPrefs: this.privacyPrefs,
    lastSyncedAt: this.lastSyncedAt,
    createdAt: this.createdAt,
  };
};

module.exports = mongoose.model('User', userSchema);
