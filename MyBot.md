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
  (it says it is a bot, takes facts only from the story, makes no promises, and holds visitor claims
  for review). It is named `annbot` and answers to `/ann` and `@annbot`; `--cmd` and `--name` change
  those. Jimbot is the same thing with Jim's own extras, the `jim` role.
- **Its sources.** The complete story from step 4, given with `--source <file or URL>` (repeat it for
  several files). The person role has no default source, so the bot knows only what these say. They are
  read when the agent starts and cached so it still works when a source can't be reached. Restart the
  agent to pick up new chapters.
- **An AI provider.** `--ai --ai-backend claude-code` uses the person's own Claude plan; other providers
  are listed in quantum-os `scripts/qos-cli/ai-providers/README.md`. Keys stay on the machine that runs
  the agent.
- **A room.** Create one in the QuantumOS app. Its link is the capability to join it, so publish it only
  if you want anyone to be able to talk to the bot.

A start looks like:

```sh
cd quantum-os/scripts/qos-cli
node agent.mjs --room <room link> --role person --person "Ann Smith" \
  --source ~/my-story/complete-story.md --ai --ai-backend claude-code --state ~/.qos-mybot
```

People then talk to it with `/<command> ask …`, `@<botname> …` or `/ask …`. While one person is alone
with it, it answers without being addressed.

**What visitors tell it.** When someone tells the bot something about the person, it thanks them, says
the person will review it, and puts it on a review list instead of believing it. The person reviews the
list on the machine that runs the bot:

```sh
node visitor-memory.mjs --state ~/.qos-mybot list
node visitor-memory.mjs --state ~/.qos-mybot approve <id>
```

There is deliberately no way to approve from inside a room, because a display name there proves nothing.

**On a website.** Jim's site embeds the bot's room at [jimscarver.com/talk/](https://jimscarver.com/talk/),
with a voice page beside it at `/talk/voice/`. The bot answers only while the agent is running.

## Step 7: keep it alive

- **New interview sessions** add to `interview.md`, then to the complete story. Restart the bot.
- **Held items** go to the person in a batch every so often, with nothing else attached.
- **The public story** gets an update when there is enough new material its audience would care about.
- **Visitor memories** are reviewed whenever the list grows.

## Step 8: join the collective

The bot is a member of every room it joins, governed like any other member. People in the room can
raise its trust (`/gov trust`) or censure it (`/gov censure`), and an agent stands one rung below the
people who vouch for it, so it can never outrank them. Bring it into rooms where its story and ideas are
useful, next to other people's bots and the room's own agents (a facilitator, a scribe, a skeptic).

That is the collective intelligence the second half of [`MyStory.md`](MyStory.md) describes: humans and
machines as distinguishable partners in one room. Your bot is your way in.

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
- [ ] A time agreed for the next interview and the next batch of held items

## Jim's bot, for reference

- Public story: [`MyStory.md`](MyStory.md)
- The `jim` and `person` roles and the visitor review list: [rhovision-org/quantum-os](https://github.com/rhovision-org/quantum-os),
  `scripts/qos-cli/agent-roles.mjs` and `scripts/qos-cli/visitor-memory.mjs` (PRs #448 and #457)
- The room on his site: [jimscarver.com/talk/](https://jimscarver.com/talk/)
