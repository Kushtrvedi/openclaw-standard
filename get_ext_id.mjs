import { chromium } from "playwright-core";

(async () => {
    let browser;
    try {
        browser = await chromium.connectOverCDP("http://127.0.0.1:9222");
        const context = browser.contexts()[0];

        let extUrl = null;
        for (const p of context.pages()) { if (p.url().includes("chrome-extension://")) extUrl = p.url(); }
        if (!extUrl) {
            for (const w of context.serviceWorkers()) { if (w.url().includes("chrome-extension://")) extUrl = w.url(); }
        }

        if (!extUrl) {
            console.log("No extension found via CDP.");
            process.exit(1);
        }

        const urlObj = new URL(extUrl);
        const extId = urlObj.hostname;

        console.log("FOUND EXTENSION ID: " + extId);
        await browser.disconnect();
        process.exit(0);
    } catch (e) {
        console.error(e);
        if (browser) await browser.disconnect();
        process.exit(1);
    }
})();
