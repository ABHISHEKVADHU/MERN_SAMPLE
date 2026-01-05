# backend
FROM node:18
WORKDIR /app

COPY backend/package*.json ./backend/
RUN cd backend && npm install

COPY backend ./backend

# frontend
COPY frontend/package*.json ./frontend/
RUN cd frontend && npm install
COPY frontend ./frontend

EXPOSE 5000

CMD ["node", "backend/server.js"]

