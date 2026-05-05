import { describe, it, expect } from 'vitest';
import { env } from 'cloudflare:test';

describe('Database Schema', () => {
  it('should have the courses table', async () => {
    // Dùng first() hoặc all() tùy phiên bản pool, .get() trong d1 là async
    const result = await env.DB.prepare('SELECT name FROM sqlite_master WHERE type="table" AND name="courses"').first();
    expect(result).toBeDefined();
  });

  it('should have the scholars table', async () => {
    const result = await env.DB.prepare('SELECT name FROM sqlite_master WHERE type="table" AND name="scholars"').first();
    expect(result).toBeDefined();
  });

  it('should have the concepts table', async () => {
    const result = await env.DB.prepare('SELECT name FROM sqlite_master WHERE type="table" AND name="concepts"').first();
    expect(result).toBeDefined();
  });

  it('should have the knowledge_maps table', async () => {
    const result = await env.DB.prepare('SELECT name FROM sqlite_master WHERE type="table" AND name="knowledge_maps"').first();
    expect(result).toBeDefined();
  });
});
