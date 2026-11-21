# Experiment 1 — ElevenLabs hosted agent (browser)

The least-control level: ElevenLabs runs speech-to-text, the LLM and text-to-speech; the browser only
captures the microphone and plays the reply through `@elevenlabs/client` over WebRTC.

```bash
npm install
npm run dev          # http://localhost:5173 — localhost counts as a secure context, so the mic works
```

Paste the agent id into the page and press Start.

## Measurements

Run the shared script in [`benchmarks/voice/SCRIPT.md`](../../benchmarks/voice/SCRIPT.md) twice, on the mock backend. At the end press **Copy measurements** on the page and paste the table below. "First word" runs from the end of your question to the assistant starting to speak, so it includes speech-to-text finalisation and any short phrase spoken before a tool runs; compare it only with numbers measured the same way in the other experiments.

| Run | Date | Model / voice | Notes |
|---|---|---|---|
|  |  |  |  |

Paste the copied table for each run here, then add the median first word per question, a correct / partly / no judgement per answer, and the credits used.
