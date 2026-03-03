const crypto = require('crypto');

function getUnpackedExtensionId(dirPath) {
    // For Windows, Chromium hashes the UTF-16LE encoded path
    const pathBuf = Buffer.from(dirPath, 'utf16le');
    const hash = crypto.createHash('sha256').update(pathBuf).digest('hex');

    // Convert first 32 chars of hex to a-p base16 (0->a, 1->b, ..., f->p)
    let id = '';
    for (let i = 0; i < 32; i++) {
        const char = hash[i];
        let val = parseInt(char, 16);
        id += String.fromCharCode('a'.charCodeAt(0) + val);
    }
    return id;
}

const targetPath = 'C:\\Users\\kush_\\.openclaw\\browser\\chrome-extension';
console.log("DETERMINISTIC EXTENSION ID: " + getUnpackedExtensionId(targetPath));
