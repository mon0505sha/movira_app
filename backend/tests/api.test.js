const { describe, it } = require('node:test');
const assert = require('node:assert/strict');
const request = require('node:http');
const bcrypt = require('bcryptjs');

process.env.NODE_ENV = 'test';
const { createApp } = require('../src/app');
const { signToken } = require('../src/middleware/auth');
const User = require('../src/models/User');

function httpCall(server, method, path, { body, token } = {}) {
  return new Promise((resolve, reject) => {
    const addr = server.address();
    const data = body ? JSON.stringify(body) : null;
    const req = request.request(
      {
        hostname: '127.0.0.1',
        port: addr.port,
        path,
        method,
        headers: {
          'Content-Type': 'application/json',
          ...(token ? { Authorization: `Bearer ${token}` } : {}),
          ...(data ? { 'Content-Length': Buffer.byteLength(data) } : {}),
        },
      },
      (res) => {
        let raw = '';
        res.on('data', (c) => (raw += c));
        res.on('end', () => {
          try {
            resolve({ status: res.statusCode, json: JSON.parse(raw) });
          } catch (e) {
            reject(e);
          }
        });
      }
    );
    req.on('error', reject);
    if (data) req.write(data);
    req.end();
  });
}

describe('MOVIRA Production API Security, Validation & Health', () => {
  const app = createApp();

  it('GET /api/v1/health returns service status', async () => {
    const server = app.listen(0);
    try {
      const res = await httpCall(server, 'GET', '/api/v1/health');
      assert.equal(res.status, 200);
      assert.equal(res.json.success, true);
      assert.equal(res.json.service, 'movira-backend');
    } finally {
      server.close();
    }
  });

  it('POST /api/v1/auth/signup rejects weak/invalid payloads with 400', async () => {
    const server = app.listen(0);
    try {
      const res = await httpCall(server, 'POST', '/api/v1/auth/signup', {
        body: { name: 'A', email: 'not-an-email', password: '123' },
      });
      assert.equal(res.status, 400);
      assert.equal(res.json.success, false);
      assert.equal(res.json.error.message, 'Validation failed');
      assert.ok(Array.isArray(res.json.error.details));
    } finally {
      server.close();
    }
  });

  it('Protected endpoints reject unauthenticated requests with 401', async () => {
    const server = app.listen(0);
    try {
      for (const path of [
        '/api/v1/profile',
        '/api/v1/collections',
        '/api/v1/progress',
        '/api/v1/notifications',
      ]) {
        const res = await httpCall(server, 'GET', path);
        assert.equal(res.status, 401, `Expected 401 for ${path}`);
      }
    } finally {
      server.close();
    }
  });

  it('Unknown routes return structured 404 JSON', async () => {
    const server = app.listen(0);
    try {
      const res = await httpCall(server, 'GET', '/api/v1/does-not-exist');
      assert.equal(res.status, 404);
      assert.equal(res.json.success, false);
    } finally {
      server.close();
    }
  });

  it('User password hashing and JWT token signing work securely', async () => {
    const hash = await bcrypt.hash('MoviraPass123!', 10);
    const user = new User({
      name: 'Aria Kapoor',
      email: 'aria@movira.app',
      passwordHash: hash,
      role: 'user',
    });
    assert.equal(await user.comparePassword('MoviraPass123!'), true);
    assert.equal(await user.comparePassword('WrongPassword'), false);
    const safe = user.toSafeJSON();
    assert.equal(safe.passwordHash, undefined);
    const token = signToken(user);
    assert.ok(typeof token === 'string' && token.split('.').length === 3);
  });
});
