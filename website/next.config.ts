import type { NextConfig } from "next";

// The website at https://magana.ng: static files only (Cloudflare Pages serves out/; docs/DEPLOY_PAGES.md).
// No cookies, analytics or trackers, and no API calls.
const nextConfig: NextConfig = {
  output: "export",
  trailingSlash: true,
  images: { unoptimized: true },
  reactCompiler: true,
  poweredByHeader: false,
  // CSS inline in the HTML: an external stylesheet blocks the first paint, which held the page
  // loader back by 2–10 s on Slow 3G (docs/FINDINGS.md).
  experimental: {
    inlineCss: true,
    // Next 16's "agentic upgrade" nudge (default "security"): when it detects an AI coding agent
    // (CLAUDECODE, AI_AGENT…), `next build` prints upgrade instructions and exits 1, then lets
    // the same command through within 5 minutes, so local builds passed or failed by turns. CI
    // sets none of those variables and never saw it. Off, so a build's result is only the
    // build's. Security updates are checked with `npm audit` (docs/FINDINGS.md, 9 Dec 2026).
    agentUpgrade: false,
  },
};

export default nextConfig;
