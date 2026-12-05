// Runs SQL as a specific signed-in user, exactly as the app does: role "authenticated" with JWT claims set,
// so row-level security and triggers apply. Every call runs in a transaction that is rolled back.
import pg from 'pg';

export const DB_URL = process.env.TEST_DATABASE_URL ?? 'postgresql://studio:studio@localhost:5432/studio_test';

export const USERS = {
  founder: '00000000-0000-4000-8000-000000000001',
  admin: '00000000-0000-4000-8000-000000000002',
  contractor: '00000000-0000-4000-8000-000000000003',
  ridgelineOwner: '00000000-0000-4000-8000-000000000004',
  otherOwner: '00000000-0000-4000-8000-000000000005',
};
export const WS = { ridge: '00000000-0000-4000-8000-0000000000b1', other: '00000000-0000-4000-8000-0000000000b2' };
export const ORG = { ridge: '00000000-0000-4000-8000-0000000000a1', other: '00000000-0000-4000-8000-0000000000a2' };

const pool = new pg.Pool({ connectionString: DB_URL, max: 4 });
export const end = () => pool.end();

// as('founder', async (q) => { ... }, { aal: 'aal2' }) — q(sql, params) returns rows.
export async function as(who, fn, { aal = 'aal1', anon = false } = {}) {
  const client = await pool.connect();
  try {
    await client.query('begin');
    if (anon) {
      await client.query('set local role anon');
    } else {
      await client.query('set local role authenticated');
      const sub = USERS[who] ?? who;
      await client.query(`select set_config('request.jwt.claims', $1, true)`, [JSON.stringify({ sub, role: 'authenticated', aal })]);
    }
    const q = async (sql, params = []) => (await client.query(sql, params)).rows;
    q.count = async (sql, params = []) => (await client.query(sql, params)).rowCount;
    q.savepoint = async (sql, params = []) => {
      // Runs one statement that may fail without aborting the surrounding test transaction.
      await client.query('savepoint s');
      try { const r = await client.query(sql, params); await client.query('release savepoint s'); return { ok: true, rows: r.rows, count: r.rowCount }; }
      catch (e) { await client.query('rollback to savepoint s'); return { ok: false, error: e.message, code: e.code }; }
    };
    return await fn(q);
  } finally {
    await client.query('rollback');
    client.release();
  }
}

export async function sosId() {
  const r = await pool.query(`select id from workspaces where key = 'SOS'`);
  return r.rows[0].id;
}
export async function taskId(ref, ws) {
  const r = await pool.query(`select id from tasks where ref = $1 and workspace_id = $2`, [ref, ws]);
  return r.rows[0].id;
}
