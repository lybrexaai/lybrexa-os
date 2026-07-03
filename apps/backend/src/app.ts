import 'dotenv/config';
import Fastify from "fastify";
import cors from "@fastify/cors";
import rateLimit from "@fastify/rate-limit";
import { env } from "./config/env";
import { PrismaClient } from "@prisma/client";
import { HfInference } from "@huggingface/inference";

// DIRECT DATABASE CONNECTION (No plugins)
const prisma = new PrismaClient();
const hf = new HfInference(env.HF_API_TOKEN);

export async function buildApp() {
  const app = Fastify({ logger: true });

  await app.register(cors, { origin: env.CORS_ORIGIN, credentials: true });
  await app.register(rateLimit, { max: 120, timeWindow: "1 minute" });

  app.get("/health", async () => ({ ok: true }));

  app.post("/api/chat/send", async (request) => {
    const body = request.body as any;
    const userMessage = body?.message;
    let conversationId = body?.conversationId;

    if (!userMessage) {
      return { message: "Message required", timestamp: Date.now() };
    }

    try {
      const user = await prisma.user.upsert({
        where: { email: "operator@lybrexa.os" },
        update: {},
        create: { email: "operator@lybrexa.os", passwordHash: "none", displayName: "Operator" }
      });

      if (!conversationId) {
        const newConv = await prisma.conversation.create({
          data: { userId: user.id, title: userMessage.slice(0, 30) }
        });
        conversationId = newConv.id;
      }

      await prisma.message.create({
        data: { conversationId, role: "user", content: userMessage }
      });

      const history = await prisma.message.findMany({
        where: { conversationId },
        orderBy: { createdAt: "asc" },
        take: 10
      });

      const response = await hf.chatCompletion({
        model: "meta-llama/Llama-3.1-8B-Instruct",
        messages: [
          { role: "system", content: "You are Lybrexa, a private AI OS. Be concise and helpful." },
          ...history.map(m => ({ role: m.role, content: m.content }))
        ],
        max_tokens: 500,
      });

      const reply = response.choices[0].message.content || "Processing...";

      await prisma.message.create({
        data: { conversationId, role: "assistant", content: reply }
      });

      return { message: reply, conversationId, timestamp: Date.now() };
    } catch (error: any) {
      console.error("BACKEND CRASH:", error);
      return { message: `Backend Error: ${error.message}`, timestamp: Date.now() };
    }
  });

  app.addHook('onClose', async () => {
    await prisma.$disconnect();
  });

  return app;
}
