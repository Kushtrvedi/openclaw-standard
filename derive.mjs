import crypto from 'crypto';

function deriveRelayToken(gatewayToken, port) {
    const hmac = crypto.createHmac('sha256', gatewayToken);
    hmac.update(`openclaw-extension-relay-v1:${port}`);
    return hmac.digest('hex');
}

console.log("Derived token:", deriveRelayToken("reyou-gateway-2026", 18792));
