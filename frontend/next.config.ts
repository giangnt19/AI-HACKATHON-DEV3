import type { NextConfig } from "next";

const nextConfig: NextConfig = {
  devIndicators: false,
  /** Docker: bản build nhỏ hơn (server.js + .next/standalone) */
  output: process.env.DOCKER_BUILD === "1" ? "standalone" : undefined,
};

export default nextConfig;
