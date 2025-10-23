import express from 'express';

const app = express();
app.use(express.json());

const mean = parseInt(process.env.LATENCY_MEAN_MS || '60',10);
const jitter = parseInt(process.env.LATENCY_JITTER_MS || '80',10);

function sleep(ms){ return new Promise(r=>setTimeout(r, ms)); }
function rand(){ return Math.max(0, mean + (Math.random()-0.5)*2*jitter); }

app.post('/notify', async (req, res) => {
  await sleep(rand());
  res.json({ ok: true, receivedAt: Date.now() });
});

app.listen(8090, () => console.log('mock-acquirer on :8090'));
