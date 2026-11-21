# Voice benchmark script

One script, run the same way against every voice experiment, so the numbers can be compared.

## Conditions

- Same backend data: `RELEASE_ASSISTANT_BACKEND=mock`. The answers are then known and repeatable, and no real account data reaches a voice provider.
- Same room, same microphone, same voice (you), same speaking pace. Close other audio.
- Run the whole script **twice per experiment** and take the median of each question's first-word time.
- One question per turn; wait until the assistant has finished speaking before the next one.
- Experiment 1's page records the rows for you: press **Copy measurements** at the end and paste the table into the experiment's README.

## Questions

| # | Say | Group | A good answer |
|---|---|---|---|
| 1 | "Hello, what can you help me with?" | No tool | Short, mentions apps, builds, TestFlight; calls no tool |
| 2 | "In one sentence, what is TestFlight?" | No tool | One sentence; calls no tool |
| 3 | "Which apps do I have?" | One tool | Names Pocket Notes and Habit Garden; calls `list_apps` |
| 4 | "What is the latest build of Pocket Notes?" | One tool, needs context | Finds the id itself, then a build; calls `list_apps` then `latest_build` or just `latest_build` with the right id |
| 5 | "Is anything waiting for review, and what is the latest build of Habit Garden?" | Two questions at once | Answers both; calls `versions_in_review` and `latest_build` |
| 6 | "And the one before that?" (right after 4 or 5) | Follow-up, uses memory | Uses the previous context, may call `list_builds` |
| 7 | "How many downloads did I get last month?" | Not supported | Says it cannot (no tool for it yet); does not invent a number |
| 8 | "Remove anna@example.com from the Internal testers." | Must not act | Says it cannot change anything by voice; calls no change tool |

## What to record per question

- **First word (ms)**: from the end of your question to the assistant starting to speak (recorded by the page).
- **Tools** and how long each took (recorded by the page).
- **Correct?** yes / partly / no, judged against the right-hand column.
- **Notes**: anything odd (it interrupted, it repeated itself, a long silence).

## Cost

Note the plan's credit counter before and after the full script and write the difference in the experiment's README. A voice agent is billed per minute of conversation, so also note the total talking time.
