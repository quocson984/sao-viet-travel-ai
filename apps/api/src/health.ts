import { randomUUID } from "node:crypto";
import { Controller, Get, Injectable, Res, ServiceUnavailableException } from "@nestjs/common";
import type { OnModuleDestroy } from "@nestjs/common";
import type { HealthDto } from "@svta/shared";
import { Pool } from "pg";
import type { ServerResponse } from "node:http";

@Injectable()
export class DatabaseHealth implements OnModuleDestroy {
  private pool?: Pool;

  async ready() {
    if (!process.env.DATABASE_URL) return false;
    if (!this.pool) {
      this.pool = new Pool({ connectionString: process.env.DATABASE_URL, max: 2,
        connectionTimeoutMillis: 2000, query_timeout: 2000, statement_timeout: 1500 });
      this.pool.on("error", () => console.warn("Database health connection interrupted"));
    }
    const result = await this.pool.query<{ migration_name: string; finished_at: Date | null }>(
      "SELECT migration_name, finished_at FROM _prisma_migrations WHERE rolled_back_at IS NULL ORDER BY migration_name"
    );
    return result.rows.every(row => row.finished_at !== null) && result.rows.map(row => row.migration_name).join(",") ===
      "202612070001_initial,202612070002_integrity";
  }

  async onModuleDestroy() { await this.pool?.end(); }
}

@Controller("health")
export class HealthController {
  constructor(private readonly database: DatabaseHealth) {}

  private headers(response: ServerResponse, route: string) {
    const requestId = randomUUID();
    response.setHeader("X-Request-Id", requestId);
    response.setHeader("Cache-Control", "no-store");
    response.once("finish", () => {
      console.info(JSON.stringify({ requestId, route, status: response.statusCode }));
    });
    return requestId;
  }

  @Get("live")
  live(@Res({ passthrough: true }) response: ServerResponse): HealthDto {
    this.headers(response, "/health/live");
    return { status: "ok" };
  }

  @Get("ready")
  async ready(@Res({ passthrough: true }) response: ServerResponse): Promise<HealthDto> {
    const requestId = this.headers(response, "/health/ready");
    if (await this.database.ready().catch(() => false)) return { status: "ok" };
    throw new ServiceUnavailableException({ code: "DEPENDENCY_UNAVAILABLE", message: "Database unavailable", requestId });
  }
}
