
const http = require("node:http");

const PORT = Number(process.env.APP_PORT || 3000);

const server = http.createServer((req, res) => {
  res.setHeader("Content-Type", "application/json");

  if (req.url === "/health") {
    res.writeHead(200);
    res.end(JSON.stringify({
      status: "healthy",
      service: "NAMS",
      version: "0.1.0"
    }));
    return;
  }

  res.writeHead(200);
  res.end(JSON.stringify({
    message: "Network Access Monitoring System",
    status: "baseline running"
  }));
});

server.listen(PORT, "0.0.0.0", () => {
  console.log(`NAMS running on port ${PORT}`);
});
