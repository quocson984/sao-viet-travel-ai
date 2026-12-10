import { Injectable, Logger, OnModuleDestroy, ServiceUnavailableException } from '@nestjs/common';
import { Pool } from 'pg';

@Injectable()
export class DbProbeService implements OnModuleDestroy {
  private readonly logger = new Logger(DbProbeService.name);
  private readonly pool = this.createPool();

  private createPool() {
    const connectionString = process.env.DATABASE_URL;
    if (!connectionString) return undefined;

    const config = new URL(connectionString);
    if (process.env.SPIKE_HOSTED === '1') {
      config.searchParams.set('sslmode', 'verify-full');
    }
    const pool = new Pool({
      connectionString: config.toString(),
      max: 2,
      connectionTimeoutMillis: 8_000,
      statement_timeout: 3_000,
      query_timeout: 4_000,
    });
    pool.on('error', () => this.logger.warn('Idle PostgreSQL connection failed.'));
    return pool;
  }

  async readA01(requestId: string) {
    const start = performance.now();
    try {
      const result = await this.pool?.query<{ fixture: string; title: string; days: number; guests: number }>(
        'SELECT fixture, title, days, guests FROM en02_probe.tours WHERE fixture = $1',
        ['A01'],
      );
      const tour = result?.rows[0];
      if (!tour) throw new Error('Probe row missing');
      const databaseMs = Math.round(performance.now() - start);
      this.logger.log(JSON.stringify({ requestId, status: 200, databaseMs }));
      return { requestId, databaseMs, tour };
    } catch {
      const databaseMs = Math.round(performance.now() - start);
      this.logger.warn(JSON.stringify({ requestId, status: 503, databaseMs }));
      throw new ServiceUnavailableException({
        requestId, databaseMs, message: 'Chưa đọc được bản ghi thử từ PostgreSQL.',
      });
    }
  }

  async onModuleDestroy() {
    await this.pool?.end();
  }
}
