import { cloudflareTest } from "@cloudflare/vitest-pool-workers";
import { defineConfig } from "vitest/config";
import path from "node:path";

export default defineConfig({
	plugins: [
		cloudflareTest({
			wrangler: { 
        // Sử dụng đường dẫn tuyệt đối để tránh lỗi Unicode path trên Windows
        configPath: path.resolve(__dirname, "wrangler.jsonc") 
      },
		}),
	],
  test: {
    // Tăng timeout vì Windows khởi động worker giả lập khá chậm
    testTimeout: 20000,
  }
});
