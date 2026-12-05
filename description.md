# Inkling: a magic diary that tutors linear equations

> Working name. "Inkling" is a placeholder the team can change. The diary is our own character, not a borrowed one.

## The problem

- **Equations feel boring and abstract.** Pupils of about 12 to 14 meet linear equations as rows of symbols on a worksheet, with
  no reason to care and only "right" or "wrong" at the end.
- **Answer apps don't teach.** Photo solvers give the answer, so the pupil copies it and learns nothing.
- **Tutors that hold back answers get ignored.** AI tutors that guide instead of answering exist, but pupils rarely use them.
  In a large study of Khanmigo, access was almost universal but engagement was low, and many pupils tried to talk it into
  giving the answer ([Chalkbeat, Aug 2026](https://www.chalkbeat.org/2026/08/25/ai-tutoring-students-khanmigo-khan-academy-engagement-study/)).
- **The gap:** pupils need a reason to come back, not only better hints.

## The idea

Inkling is a magic diary that writes back. The pupil writes an equation into it by hand, and the diary answers in ink and in
its own voice. It never gives the answer: it guides the pupil one step at a time. Every solved equation earns ink, counted
in letters, and with that ink the diary writes back its lost memories.

It is a web app that runs on an iPad with an Apple Pencil, and on any laptop.

## How it is different

| | Handwriting | Holds back answers | Reason to come back | Character with a voice |
|---|---|---|---|---|
| Photo solvers (Photomath, Apple Math Notes) | partly | no | no | no |
| AI tutors (Khanmigo, Scribble Math) | some | yes | no | no |
| Math games (Prodigy, DragonBox) | no | n/a | yes | partly |
| **Inkling** | yes | yes | yes | yes |

## Built with

- **tldraw** (the free version, tldraw 3) for the diary page the pupil writes on.
- **ElevenLabs** for the diary's voice: an original, designed character voice (warm, quiet, a little mysterious), not an
  imitation of any actor.
- **Claude Opus 5.5** for the diary itself: it reads the pupil's handwriting and writes the replies.

## Look and feel

The interface is an old diary of our own design: paper texture and ink. The designers are building the diary's design
system step by step.

- **One endless page.** The diary is an infinite canvas: the pupil can scroll and zoom in any direction and write anywhere.
  Everything written on it, by the pupil or by the diary, stays where it was written, like a real diary that fills up.
- **The inkwell** sits fixed in a corner of the screen, above the canvas, and shows how many letters of ink the diary has.

### The diary writes back

- When the pupil stops writing, their ink goes pale and sinks into the paper, as if the page drinks it.
- The diary's reply then rises out of the paper as **printed text** in a serif face, letter by letter, next to what the
  pupil wrote, while the voice speaks it.
- **The reply stays on the canvas.** It does not fade, so the pupil can read it again at any time, and the page becomes a
  record of the conversation.
- **Accessibility:** with "reduce motion" on, the whole reply appears at once instead of letter by letter.

## The flow

1. The pupil writes an equation into the diary with a stylus (an Apple Pencil on an iPad), or types it on a laptop. It
   can be any equation the widget takes; 3x − 1 = 2 is only the example used here.
2. The diary speaks only when asked. When a step is unclear, the pupil asks: writes the question by hand or types it.
   Before asking, they can mark what the question is about with an arrow, a pencil circle or the tldraw highlighter, but
   they do not have to. The diary writes back (see "The diary writes back" above).
3. The diary never gives the answer. It takes the pupil only as far as the next step.
4. Hints get more concrete only when needed (the hint ladder). Each time the pupil asks again, the diary goes one rung
   up:
   1. **A question.** "What is in the way of the 3x?"
   2. **A pointer.** The −1 on the left side turns red and pulses.
   3. **A concrete step.** "Try moving the −1 across the equals sign."
5. The diary speaks every reply with ElevenLabs.
6. **The diary's replies never cost ink.** Help should feel safe to ask for.

## The ink loop (gamification)

Ink is the diary's currency, and it is **counted in letters**: one letter of ink lets the diary write one letter. The
pupil earns ink by solving equations and spends it to let the diary write.

### Earn: every solved equation is scored from 1 to 10

| Part of the score | Letters of ink |
|---|---|
| Solving the equation | 4 |
| Each accepted written line (for example 3x = 3), up to 3 | +1 each |
| Solved on your own: before the diary's third, concrete hint | +3 |
| **Most for one equation** | **10** |

- Every solved equation scores at least 4, even with all the hints. A line written straight to the answer still scores;
  showing the steps scores more.
- A crossed-out line costs nothing, ever. The diary's replies never cost ink.
- The score is written next to the ✓ in the diary's ink (for example "10"), and the letters fill the inkwell (see "The
  ink animations" below).
- Solving the same equation again earns no more ink.

### Spend: the diary writes its memories

- **Restore a memory.** The diary has forgotten its past. Each memory is a short sentence, and it costs exactly as many
  letters as it has (spaces do not count). Before spending, the pupil sees a blurred line and its price, for example
  "23 letters". When they spend, the diary writes the memory onto the canvas letter by letter, reads it aloud, and the
  inkwell drains one letter at a time. This is the main reward: it feeds curiosity and the story.
- **New ink colour for the pen (10 letters).** A small way for the pupil to make the diary theirs.
- The pupil chooses what to spend on.

### The ink animations

**Filling ink (success).** When an equation is solved:

1. The ✓ appears after the answer, and the score is written next to it in ink.
2. A thin stream of ink lifts off the solved lines, flows across the screen and pours into the inkwell.
3. The ink level in the inkwell rises, and its counter ticks up one letter at a time, with a soft drip sound for each
   letter.
4. The diary says "Well done!" in its voice.

**Using ink.** When the pupil restores a memory:

1. A thread of ink runs from the inkwell to the spot on the canvas where the memory will appear.
2. As the diary writes each letter, the ink level drops and the counter ticks down by one, so the pupil sees that every
   letter is paid for with their ink.
3. When the last letter is written, the thread breaks and the inkwell settles.

**Reduce motion.** With "reduce motion" on, there are no streams, threads or ticking: the score and the memory appear at
once, and the counter changes in one step.

### Why this loop

| Principle | How the ink loop uses it |
|---|---|
| Hook model: trigger, action, variable reward, investment | Homework is the trigger. Solving an equation is the action. Ink, plus a memory whose content is a surprise, is the reward. Restored memories stay on the canvas and make the diary more theirs each time |
| White-hat drives (meaning, accomplishment, creativity) over black-hat (loss, scarcity) | No streaks to lose, no timers, no "wrong" counter. Ink is lost only when the pupil chooses to spend it |
| Rewards should support the goal, not replace it | The score rewards showing steps and thinking on your own, not tapping or time spent |
| Prodigy: strong fantasy progression, but criticised for distracting extras and paid upgrades | Rewards live in the inkwell and between equations, never on top of the math. Ink can never be bought with money |
| DragonBox: kids handle the terms directly | Our frameless widget: terms are dragged, the coefficient is pulled off |
| Khanmigo: guidance alone did not make pupils engage | The diary's voice, story and ink give a reason to ask for help |

### In the demo

The inkwell starts with 100 letters. The pupil solves 3x − 1 = 2 with the first two hints only (the question and the red
pulse): 4 for solving, 3 for the lines, 3 for solving on their own, so the score is 10 and the inkwell fills to 110. The
pupil spends 23 letters on the first memory, "I sailed with a captain once", and the diary writes it onto the canvas,
letter by letter, as the inkwell drains to 87.

## Equations become interactive: the frameless widget

The equations the pupil writes become an interactive HTML widget: a **frameless widget**.

### What "frameless" means

- **The look.** Nothing surrounds it: no card, border, background, shadow, title, hint, buttons or text. Only the
  math, typeset, as if it were written straight on the diary page.
- **The check.** There is no Check button. Reaching the answer is the check.
- **No hints in the widget.** It has no coloured sides, no line through the =, no boxes on the terms and no text. Parts
  that can be moved only take the accent colour when they are pointed at or held. The hints come from the diary.

### Which equations it takes

Two sums joined by "=": whole numbers or decimals, each alone or multiplied by the one unknown (any letter), on either
side or both, with exactly one solution. Brackets, fractions and powers are not allowed in the starting equation.
Anything else (no =, two unknowns, x², no unknown, no single solution) does not become a widget, and the diary says
what it can take.

### The whole solution, for 3x − 1 = 2

| Done by | What | The page shows |
|---|---|---|
| pupil | writes the equation | 3x − 1 = 2 |
| drag | −1 across the = | 3x = 2 + 1 |
| pen | "3x = 3", on the next line | 3x = 3 under it (+1 letter) |
| drag | 3 under the 3 on the right | that line becomes x = 3 over 3 |
| pen | "= 1" | x = 3 over 3 = 1 (+1 letter) |
| pen | "x = 1", on the next line | x = 1, solved: score 10 with +1 for this line, +4 for solving, +3 for solving on your own |

**One step is skipped on purpose.** The pupil does not finish the first line by hand (3x = 2 + 1 = 3). Right after
the drag they go straight to the next line, 3x = 3. Everything after that works exactly as described below.

### 1. A term changes sides and changes its sign

- The pupil takes −1, drags it across the = and lets go: the equation now reads 3x = 2 + 1.
- The sign flips at the moment the term crosses the =. If the term crosses back, the sign flips back. If it is let go
  on its own side, it returns to its place and nothing changes.
- **Learning the rule, not only seeing it.** The first time a pupil moves a term, the flip plays slowly and the diary
  says why: "Crossing the equals sign, a minus becomes a plus. Both sides stay balanced." After that it flips at
  normal speed.
- Dragging + 1 back gives 3x − 1 = 2 again.
- A number term can always be moved. A term with the unknown can be moved while there is more than one of them: in
  5x − 9 = 2x + 6, dragging 2x to the left gives 5x − 9 − 2x = 6.
- Moving everything off one side leaves 0 there.
- Dragging only moves terms. Like terms are combined by writing the next line.

### 2. Going on by hand: written, read, typeset, checked

- The pupil writes with the pen next to the equation: to the right of the last line, or under it.
- About a second after they stop writing, the ink goes pale, sinks into the page, is read by itself, and comes back
  typeset, in the same style as the rest. Nothing else needs to be done.
- What is written under the last line becomes a new line. What starts with "=" continues the last line.
- Every part is checked at once. A new line must have the same solution as the equation. A continuation must equal the
  value of the line it continues.
- A wrong one is typeset and crossed out, and the next thing the pupil writes takes its place. It counts as nothing:
  no wrong try, no ink lost.
- Any correct line is accepted, including one that skips steps (x = 1 written straight away, for example).
- Reading rules:
  - Unfinished ink ("=" alone, or "3x =") stays as it is and is read again together with what is written next.
  - If the pupil goes on writing while the ink is being read, that reading is dropped, and everything is read again
    when they stop.
  - Ink that is not math for this equation (a note, an arrow, a circle around a term) stays as it is and is not read
    again.
  - If reading fails (no connection, for example), the ink stays and a short note says so. Ink is never lost.
  - Ink written elsewhere on the page is never read. With two widgets on a page, each reads only what is next to it.
  - Several lines written before a pause are each taken, in order.
  - A written × that is really an x ("3× = 3") is read as x.
- **No tool switching.** With the pen chosen, pressing on a term that can be moved drags it. Pressing anywhere else
  draws, also over the equation.

### 3. The coefficient goes under the other side

- This works only on a line of the form "number × unknown = number", such as 3x = 3. On 3x = 2 + 1 or 3x − 1 = 2 the
  coefficient cannot be pulled off.
- The pupil pulls the 3 off the x. It follows the pointer in any direction, on both axes. A tiny × appears between the
  3 and the x and grows to full size as they move apart, the same way a number is pulled apart into its parts.
- Dropped under the right side, the 3 becomes its denominator: the line reads x = 3 over 3, with a proper two-floor
  fraction line, not a slash.
- Dropped anywhere else, it goes back and the line is unchanged.
- The same works with negative coefficients (−3x = 12: the −3 moves) and with the unknown on the right (46 = 2x: the 2
  goes under the 46).
- The pupil then writes "= 1" and the line reads x = 3 over 3 = 1.

### 4. The answer, and the reward

- The answer is "unknown = its value" on a line of its own: x = 1. The value is a number or a fraction in lowest terms.
- Writing only "= 1" after x = 3 over 3 is not the answer yet.
- When the pupil writes x = 1 on a new line, it is typeset, a ✓ appears after it, and the filling-ink animation plays
  (see "The ink animations"). With "reduce motion" switched on, the score appears and the inkwell count simply updates.
- A wrong answer (x = 2) is crossed out.
- Once it is solved, nothing in the widget can be dragged and nothing more is read. After a reload it shows as it was
  left, with its score, without the animation again.

### Without a pen

Where there is no pen (a laptop, for example), the same things are typed: a thin line at the end of the equation takes
"3x = 3" or "= 1" from the keyboard. Terms can be moved and the coefficient divided with the keyboard too. The widget
works with a stylus, a finger, a mouse and a keyboard.

### Progress and data

- One correct answer solves it and is recorded as one correct try.
- If the pupil does not reach the answer, no try is recorded. There is no "wrong".
- Doing it again records nothing more and earns no more ink.
- Every action the pupil takes is stored (every drag, written line and crossed-out line) to show how their thinking
  develops, never to mark them down.
- **Open question before any real use with pupils:** where this data lives, who can see it, and how parents give consent.

### Edge cases

- x + 4 = 9 → x = 9 − 4 = 5 → x = 5: no coefficient, so no division.
- A solution that is not whole (3x = 11): x = 11 over 3 is the answer. 3.67 is not equal to it and is crossed out.
- 0.5x = 3; the unknown on the right (46 = 5x − 9); the unknown on both sides; −x = 7 (the pupil writes x = −7).
- Brackets and fractions the pupil writes in later lines are read and checked; only the starting equation cannot
  have them.
- The starting equation can use a comma as the decimal point, − or -, spaces or none, and a capital X.

## Demo scope for today

**Built and shown live:** the hero path for 3x − 1 = 2: handwriting, the drag with the sign flip, the coefficient pull,
the diary's replies rising out of the paper with voice, the score of 10 with the filling-ink animation, and one restored
memory with the using-ink animation.

**Described, not built today:** pasting a picture of an equation, keyboard mode, other equation types, the ink-colour
shop. A backup screen recording of the hero path is ready in case the live demo fails.

## Next

- **Teach the diary:** the diary "forgets" a rule and makes a mistake on purpose; the pupil catches and explains it.
- **Asking by voice:** the pupil says the question aloud instead of writing it.
- More equation types, then other topics.
- A view for teachers and parents that shows how a pupil's thinking develops.
