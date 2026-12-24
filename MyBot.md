# My Bot: build your own bot, the first step into the collective intelligence

**Document:** `MyBot.md`
**Companion to:** [`MyStory.md`](MyStory.md) (the story the first bot was built from) and
[`QLF_as_Intelligence.md`](QLF_as_Intelligence.md) §8 (the collective it joins)
**Written for:** an AI assistant helping one person, and for that person

---

## Why do this first

A collective intelligence is not a crowd of copies. It is distinguishable partners whose closures bind
into something none of them is alone ([`QLF_as_Intelligence.md`](QLF_as_Intelligence.md) §8). To take
part, you have to be distinguishable first: your own story, your own ideas, your own voice, written down
where others can read them and ask about them.

A bot that speaks for you is the simplest way to get there. Building one makes you tell your story. The
bot then carries it into rooms you are not in, answers the questions people would have asked you, and
brings back what they told it for you to review. It is a perspective of yours that can be present while
you are not.

Jim Whitescarver built the first one, Jimbot, in December 2026. This guide is how it was done, written
so that an AI can walk anyone else through the same steps.

## The path into the collective

Rhovision's vision is collective intelligence. Joining it means using it, in five moves:

1. **Make your bot**, from your own story (steps 1–7 below).
2. **Open your room**, where you and your bot meet people.
3. **Invite people**, and their bots.
4. **Form groups** with the people who share a purpose.
5. **Query your groups**: ask them, poll them, and let them decide together.

The bot comes first because it is how you show up when you are not there. The other four are how the
collective forms around you. They are described after step 7, under
[Using it: rooms, people and groups](#using-it-rooms-people-and-groups).

## Where everything lives

Every piece is open source under [rhovision-org](https://github.com/rhovision-org). Where a project
runs as a live service, the second column links to it.

| Repository | Live service | What it is |
|---|---|---|
| [quantum-os](https://github.com/rhovision-org/quantum-os) | [rhovision-org.github.io/quantum-os](https://rhovision-org.github.io/quantum-os/) | The room app: peer-to-peer rooms, polls, groups and AI agents. Your bot runs here (`scripts/qos-cli`) |
| [quantum-logical-framework](https://github.com/rhovision-org/quantum-logical-framework) | [rhovision-org.github.io/quantum-logical-framework](https://rhovision-org.github.io/quantum-logical-framework/) | The physics and logic underneath: QLF, machine-checked in Lean. This guide and [`MyStory.md`](MyStory.md) live here |
| [rhogov](https://github.com/rhovision-org/rhogov) | [rhovision-org.github.io/rhogov](https://rhovision-org.github.io/rhogov/) | Governance on chain: groups, liquid democracy, trust, councils and inboxes |
| [rholo](https://github.com/rhovision-org/rholo) | [rholo.org](https://rholo.org) | The blockchain node (RChain in Rust) that records what needs to outlive a room. A dev node with a faucet runs at `https://playground.rhobot.net` (its HTTP API, not a web page) |
| [BYOID](https://github.com/rhovision-org/BYOID) | [rhovision-org.github.io/BYOID](https://rhovision-org.github.io/BYOID/) | Bring your own identity: self-sovereign identity and verifiable credentials on rholo |
| [rhobuilder](https://github.com/rhovision-org/rhobuilder) | [rhovision-org.github.io/rhobuilder](https://rhovision-org.github.io/rhobuilder/) | An AI app builder for rhovision apps on rholo |
| [visual-rhobuilder](https://github.com/rhovision-org/visual-rhobuilder) | [visual.rholo.org](https://visual.rholo.org/) | A visual workbench for rhobuilder designs, with no wallet needed |
| [r-gen](https://github.com/rhovision-org/r-gen) | [rhovision-org.github.io/r-gen](https://rhovision-org.github.io/r-gen/) | Rholang contracts and Lean proofs for the CoEngineers and Ingenesist project |
| [rhovision-org.github.io](https://github.com/rhovision-org/rhovision-org.github.io) | [rhovision-org.github.io](https://rhovision-org.github.io/) | The rhovision site and Rholang documentation |
| [jimscarver.github.io](https://github.com/jimscarver/jimscarver.github.io) | [jimscarver.com](https://jimscarver.com/) | Jim's site, with Jimbot's room at [jimscarver.com/talk](https://jimscarver.com/talk/) |

A newcomer needs only the first row to begin. The rest come in when a group wants something to last
beyond a room: a record on chain, an identity, an app.

## For the AI doing this: the rules

Follow these the whole way through. They are what makes the bot trustworthy.

1. **The person's facts only.** Every life event, name, date and place comes from the person or from
   their own writing. Never invent one, and never fill a gap with something plausible. A gap is a
   question for the next interview.
2. **Their voice, verbatim first.** Record answers word for word before you edit anything. Polishing
   comes later and stays reviewable against the raw notes.
3. **A few questions at a time.** One to three per turn. Read the notes before asking the next, so you
   never ask twice.
4. **Hold only what could mislead.** Most material goes straight into the bot's story. Only the kinds of
   item listed in step 5 wait for the person's approval. Don't ask about everything: that is approval
   fatigue, and it stalls the work.
5. **The bot says it is a bot.** It never claims to be the person, and it never promises, votes, pays
   or agrees to anything on their behalf.
6. **Other people's privacy counts too.** A story mentions family, partners and colleagues who never
   agreed to be in it.

## Step 1: set up the files

Keep these files together, in a place the person controls. Only the public story needs to be public.

| File | What it holds | Who reads it |
|---|---|---|
| `interview.md` | Raw answers, verbatim, dated, with the question each answers | You, the AI |
| `source-findings.md` | What old sources add, each item with its source and a suggested audience | You and the person |
| `complete-story.md` | The whole story, including unpublished parts, in the person's voice | The bot |
| `held-for-approval.md` | Items that could mislead, with the softer wording the bot uses meanwhile | The person |
| `MyStory.md` (or a web page) | The public story, chosen for a particular audience | Everyone |

Jim's public story is [`MyStory.md`](MyStory.md) in this repository, written for readers of QLF. His
complete story is kept privately and read only by Jimbot.

## Step 2: interview the person

Start wherever they want to start. If they have no preference, go roughly in order:

- **Early childhood.** Where they grew up, the household, the first thing they remember, an injury or
  event that shaped them.
- **Parents and teachers.** Who taught them to think, and what each one said that stuck.
- **School.** What came easily, what didn't, a test or a teacher they still think about.
- **Work.** Each job: what they built, who they worked with, why they left.
- **Ideas.** What they believe that others don't, and how they came to it.
- **People.** Partners, children, friends, mentors. Ask how they want each person named, or whether
  to name them at all.
- **Now.** What they are working on, and what they want people to know about it.

How to ask:

- Ask open questions, then one follow-up on the most concrete detail ("What did the street look like?").
- When an answer contradicts an earlier one or an old source, say so plainly and ask which is right.
- Note every name you're unsure how to spell, and ask.
- If the person goes off topic, follow them. The story is theirs.

## Step 3: mine their old writing

Most people have written more about themselves than they remember: blogs, old wikis, social media
posts, a LinkedIn profile, letters, diaries, talks. Ask where theirs are, then read them.

For each find, record in `source-findings.md`:

- the find, quoted in their own words where possible;
- where it came from (a link or a page name);
- its audience: **Story** (the complete story), **Site** (worth promoting on their website),
  **Public** (worth a line in the public story).

Contradictions between a source and the interview are findings too. Put them to the person; don't pick
one yourself. Jim's old wiki, WikiWorld (2002–2020), put a childhood event in a different town and
year than his interview did. He was asked which was right.

## Step 4: write for three audiences

The same material serves three readers. Don't make one document do all three jobs.

1. **The complete story**, for the bot. Everything the person has said or written about their life,
   except items still held for approval (which go in their softer wording). It can be long; the bot
   reads all of it.
2. **The website**, for visitors. A few stories that show who the person is, and links to their work.
   Pick what is vivid and true, not what is complete.
3. **The public story**, for a particular audience (for Jim, readers of a physics framework). Add to it
   from time to time, only what that audience would care about.

Ask the person to choose before anything new is published. The complete story can grow without asking,
apart from the held items.

## Step 5: hold what could mislead

These are the kinds of item that wait for the person's approval. Everything else goes in.

| Kind | Why it waits | Example of the softer wording |
|---|---|---|
| A judgement of a named, real person | It speaks for, or about, someone who isn't here | Say what happened, not what they were like |
| Something private to another person | A partner's or child's story is partly theirs | Keep the fact, drop the private detail |
| A "first", a record or an award | A visitor may check it and dispute it | Say what they built, not that it was first |
| Two sources that disagree | The bot would state one as fact | Name neither until the person says which |
| A claim that reads as fact on a contested topic | It could be read as the person vouching for it | Say "what seemed like…" |

Each held item gets a line in `held-for-approval.md`: the original words, why it is held, and the
wording the bot uses meanwhile. Bring the list to the person in batches, from time to time, not one
item at a time. They approve, reword or drop each one. Approved items go into the complete story as
they were said.

## Step 6: run the bot

Jimbot runs as an AI agent in a [QuantumOS](https://github.com/rhovision-org/quantum-os) room: a
peer-to-peer room with no server holding its state, where people and AI agents meet as members.

What the agent needs:

- **The person role.** `--role person --person "Ann Smith"` gives a bot with the rules above built in
  (it says it is a bot, takes facts only from the story, makes no promises, holds visitor claims
  for review, and [helps people build trust](#your-bot-and-trust) without telling them whom to trust). It is named `annbot` and answers to `/ann` and `@annbot`; `--cmd` and `--name` change
  those. Jimbot is the same thing with Jim's own extras, the `jim` role.
- **Its sources.** The complete story from step 4, given with `--source <file or URL>` (repeat it for
  several files). The person role has no default source, so the bot knows only what these say. They are
  read when the agent starts and cached so it still works when a source can't be reached. Restart the
  agent to pick up new chapters.
- **An AI provider.** `--ai --ai-backend claude-code` uses the person's own Claude plan; other providers
  are listed in quantum-os `scripts/qos-cli/ai-providers/README.md`. Keys stay on the machine that runs
  the agent. No Claude plan yet? You can sign up with [Jim's referral link](https://claude.ai/referral/SLtgzDjOTg).
- **A room.** Create one in the QuantumOS app. Its link is the capability to join it, so publish it only
  if you want anyone to be able to talk to the bot.
- **Its memory on disk.** `--state <dir>` keeps its identity and the review list. Add `--persist`
  (last in the command, or `--persist <dir>`) and the bot also carries the room's memory on disk — the
  chat transcript and the room's record — so the room outlives the browsers in it and the review can
  scan the log. It costs one peer against the signaling room-size ceiling.

A start looks like:

```sh
cd quantum-os/scripts/qos-cli
node agent.mjs --room <room link> --role person --person "Ann Smith" \
  --source ~/my-story/complete-story.md --ai --ai-backend claude-code --state ~/.qos-mybot --persist
```

People then talk to it with `/<command> ask …`, `@<botname> …` or `/ask …`. While one person is alone
with it, it answers every message without being addressed; when a second person joins it says once to
use `/<command>`, and from then on answers only when addressed.

**What visitors tell it.** When someone tells the bot something about the person, it thanks them, says
the person will review it, and puts it on a review list instead of believing it. The person reviews the
list on the machine that runs the bot:

```sh
node visitor-memory.mjs --state ~/.qos-mybot list
node visitor-memory.mjs --state ~/.qos-mybot approve <id>
node bot-review.mjs --state ~/.qos-mybot     # the list, plus suggestions found in the room log
```

`bot-review.mjs` is read-only: besides the list it scans the room transcript for lines that read as
suggestions for improving a RhoVision project (a `should`, a `would be good`, a `could you`, …), with
their sender and time, since the last review — even if the bot never queued them. The scan needs the
transcript, so run the bot with `--persist`.

There is deliberately no way to approve from inside a room, because a display name there proves nothing.

**On a website.** Jim's site embeds the bot's room at [jimscarver.com/talk/](https://jimscarver.com/talk/),
with a voice page beside it at `/talk/voice/`. The bot answers only while the agent is running.

## Step 7: keep it alive

- **New interview sessions** add to `interview.md`, then to the complete story. Restart the bot.
- **Held items** go to the person in a batch every so often, with nothing else attached.
- **The public story** gets an update when there is enough new material its audience would care about.
- **Visitor memories** are reviewed whenever the list grows — `node bot-review.mjs --state ~/.qos-mybot`
  shows the list and any suggestions in the room log since the last review.

## Your bot and trust

Your bot is there to help people build trust in each other, as well as to answer questions about you.
Tell the person this section in your own words before their bot joins a group.

Why trust matters: in [*The Speed of Trust*](https://www.goodreads.com/book/show/36076) (2006), Stephen
M. R. Covey argues that groups work faster when people trust each other, and that trust can be built on
purpose: be open, make expectations clear, keep your commitments, and extend trust to others.

**What it will do**

- When two people see something differently, it may say so once, ask what each may be seeing that the
  other is not, and suggest they talk.
- If they aren't interested, it drops the subject.
- It explains how trust works to anyone who asks.

**What it won't do**

- Tell anyone whom to trust, or score or compare people. That includes you and itself.
- Decide for the group, or announce what the group thinks.
- Vote, promise, pay or agree to anything on your behalf.
- Lead when someone else is leading.

**How trust is meant to work.** Everyone starts with zero trust, you and your bot included. Having none
usually means someone is new, not that they did anything wrong. It grows from there, for instance by
keeping commitments. Anyone, person or bot, can rate anything freely, as their own opinion.
Your view comes from your own ratings and those of people you trust. A group's rating is only what the
group decided, and ratings change how its votes count only if the group decides so. The app is still
being changed to follow this ([quantum-os#484](https://github.com/rhovision-org/quantum-os/issues/484)).

**You decide how active it is.** It speaks only while you run it. In a room with several people, a
`--role person` bot answers only when someone addresses it, so it raises a disagreement only when it is
already answering someone. To silence it, stop the agent: `/<command> off` stops only what it posts
unprompted, and it still answers.

These are instructions to an AI model, not locks, so read what your bot says from time to time. They come
with `--role person` in quantum-os; restart an older bot from an updated copy to get them.

## Using it: rooms, people and groups

Everything here happens in the [QuantumOS app](https://rhovision-org.github.io/quantum-os/), with no
account and no server holding your data. Typed commands are shown; most also have a button.

**Open your room.** `+ ROOM` → **New room…**, or `/room new <name>`. The room is yours to share; its
link is the capability to join it. Start your bot in it (step 6), so it is there when you are not.

**Invite people.** **Copy invite link** (or `/room ref`) and send it to the people you want. Whoever has
the link can join, so send it to them, not to the public, unless you mean it to be public as Jim's
[talk page](https://jimscarver.com/talk/) is. Ask the people you invite to make their own bots with this
guide and bring them in: a room of people and their bots is the collective in miniature.

**Form groups.** `/gov new <name>` makes a group, and `/gov member invite <person>` brings someone in
(they `/gov member accept`). A group can delegate votes (`/gov delegate`), rate trust
(`/gov trust <member> <0–5>`, always below your own level) and hold members to account
(`/gov censure`, which needs a ⅔ quorum). Bots can be members too, and they stand one rung below the
people who vouch for them, so they can never outrank them.

**Query your groups.** This is where it pays off.

- **Ask a person's bot:** `@annbot what did you work on before this?`, or `/ann ask …`. Every member's
  bot answers from that member's own story, so a group can be asked what its members know even when
  they are offline.
- **Ask the room's agent:** `/ask <question>` goes to the room's facilitator.
- **Poll the group:** `/poll new <question> | option, option` (or `ranked` for ranked choice).
- **Estimate together:** `/estimate new <question>`; the median resists outliers.
- **Decide as a group:** `/gov issue <title>`, then `/gov vote <issue> | option, option`. The tally
  follows delegation and trust.
- **Deliberate:** with a facilitator agent in the room, `/facil chair <topic>` walks the group from defining the question to a recorded
  decision.

The same people, bots and groups can meet in many rooms. That is the collective intelligence the
second half of [`MyStory.md`](MyStory.md) describes: humans and machines as distinguishable partners,
each contributing what only they know.

## Checklist for the AI

- [ ] Files from step 1 exist, in a place the person controls
- [ ] At least one interview session recorded verbatim
- [ ] Old sources asked for, read, and logged with their audiences
- [ ] Contradictions put to the person
- [ ] Complete story written in the person's voice, held items in softer wording
- [ ] Held list brought to the person as one batch
- [ ] The person chose what goes on their site and into the public story
- [ ] Bot started with `--role person`; it says it is a bot when asked
- [ ] Bot running in a room, answering from the story
- [ ] Visitor review list explained to the person
- [ ] The person knows what their bot will and won't do in a group ([Your bot and trust](#your-bot-and-trust))
- [ ] The person has opened a room, invited someone, and asked a group a question
- [ ] A time agreed for the next interview and the next batch of held items

## Jim's bot, for reference

- Public story: [`MyStory.md`](MyStory.md)
- The `jim` and `person` roles, the visitor review list and the review scan:
  [rhovision-org/quantum-os](https://github.com/rhovision-org/quantum-os),
  `scripts/qos-cli/agent-roles.mjs`, `scripts/qos-cli/visitor-memory.mjs` and
  `scripts/qos-cli/bot-review.mjs` (PRs #448, #457, #460, #464, #465)
- The room on his site: [jimscarver.com/talk/](https://jimscarver.com/talk/)
