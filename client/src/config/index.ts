export default {
  NODE_ENV: import.meta.env.VITE_NODE_ENV,
  // Server variables
  HOST: import.meta.env.VITE_SERVER_HOST || "http://localhost:",
  SERVER_PORT: import.meta.env.VITE_SERVER_PORT || "8001",
};
