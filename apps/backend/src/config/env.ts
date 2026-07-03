import { z } from "zod";

const schema = z.object({
  NODE_ENV: z.enum(["development", "production", "test"]).default("development"),
  PORT: z.coerce.number().default(4000),
  DATABASE_URL: z.string().url(),
  JWT_SECRET: z.string().min(32),
  LLM_PROVIDER: z.enum(["openai", "anthropic", "huggingface"]).default("huggingface"),
  HF_MODEL_NAME: z.string().default("meta-llama/Llama-3.1-8B-Instruct"),
  HF_API_TOKEN: z.string().optional(),
  EMBEDDING_MODEL: z.string().default("BAAI/bge-small-en-v1.5"),
  EMBEDDING_DIMENSIONS: z.coerce.number().default(384),
  CORS_ORIGIN: z.string().default("http://localhost:3000"),
});

export type Env = z.infer<typeof schema>;
export const env: Env = schema.parse(process.env);
