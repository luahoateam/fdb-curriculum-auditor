async function verifyLive() {
  console.log("🌐 Verifying FDB API on Production...");
  const baseUrl = "https://fdb-api.luahoateam.workers.dev";
  
  try {
    const response = await fetch(`${baseUrl}/api/reports/benchmark`);
    if (!response.ok) throw new Error(`HTTP ${response.status}`);
    
    const data = await response.json();
    console.log("✅ Production API is LIVE!");
    console.log(`📊 Benchmark Report contains ${data.length} entries.`);
    console.table(data.slice(0, 5));
    
    console.log("\n🚀 SYSTEM SHIPMENT COMPLETE!");
  } catch (e) {
    console.error("❌ Production verification failed:", e.message);
  }
}

verifyLive();
