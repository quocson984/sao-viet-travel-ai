import 'reflect-metadata';
import { Module } from '@nestjs/common';
import { NestFactory } from '@nestjs/core';
import { AiSpikeService } from './ai/ai-spike.service';
import { DbProbeService } from './db/db-probe.service';
import { SpikeController } from './spike.controller';

@Module({
  controllers: [SpikeController],
  providers: [AiSpikeService, DbProbeService],
})
class SpikeModule {}

async function bootstrap() {
  const app = await NestFactory.create(SpikeModule);
  const hosted = process.env.SPIKE_HOSTED === '1';
  app.enableShutdownHooks();
  await app.listen(Number(process.env.PORT ?? 3023), hosted ? '0.0.0.0' : '127.0.0.1');
}

void bootstrap();
