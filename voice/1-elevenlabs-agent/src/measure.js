// Collects one row per spoken question so the same script can be timed the same way in every
// voice experiment and pasted straight into the comparison table.
//
// "First word" runs from the moment the question's final transcript arrives to the moment the
// assistant starts to speak. It includes the provider's speech-to-text finalisation and any short
// "let me check" phrase spoken before a tool runs, so it measures what a listener feels, not the
// model alone. Tool times are reported separately because they are the part we control.
export function createMeter() {
  let turns = [];
  let current = null;
  let heardAt = null;

  return {
    reset() {
      turns = [];
      current = null;
      heardAt = null;
    },

    /** The user's final transcript arrived: a new turn starts. */
    heard(question) {
      current = { question, firstWordMs: null, tools: [] };
      turns.push(current);
      heardAt = performance.now();
    },

    /** A tool finished, possibly after the assistant already began to speak. */
    toolFinished(name, seconds) {
      current?.tools.push({ name, seconds });
    },

    /** The assistant started speaking; returns the first-word time once per turn, else null. */
    spoke() {
      if (heardAt === null || current === null) return null;
      current.firstWordMs = Math.round(performance.now() - heardAt);
      heardAt = null;
      return current.firstWordMs;
    },

    count: () => turns.length,

    /** A Markdown table for the experiment README. */
    markdown() {
      const rows = turns.map((t, i) => {
        const tools = t.tools.map((x) => `${x.name} ${x.seconds.toFixed(1)} s`).join(", ") || "none";
        return `| ${i + 1} | ${t.question.replaceAll("|", "/")} | ${t.firstWordMs ?? "n/a"} | ${tools} |`;
      });
      return ["| # | Question | First word (ms) | Tools |", "|---|---|---|---|", ...rows].join("\n");
    },
  };
}
