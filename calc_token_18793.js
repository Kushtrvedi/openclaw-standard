import { createHmac } from 'crypto';
const gatewayToken = 'reyou-gateway-2026';
const port = 18793;
const RELAY_TOKEN_CONTEXT = 'openclaw-extension-relay-v1';
const relayToken = createHmac('sha256', gatewayToken).update(`${RELAY_TOKEN_CONTEXT}:${port}`).digest('hex');
console.log(relayToken);
