const dgram = require('dgram');
const server = dgram.createSocket('udp4');
server.on('message', (msg, rinfo) => {
  // {{*cursor*}}
});
server.bind(41234);
{{*end*}}