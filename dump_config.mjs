import { loadConfig } from "openclaw/dist/core/config/index.js";
const config = await loadConfig();
console.log(JSON.stringify(config, null, 2));
