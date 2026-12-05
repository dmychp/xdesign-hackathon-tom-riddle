# Tom Riddle's Diary: an AI tutor for linear equations

## The idea

We are building Tom Riddle, an AI tutor that explains to kids how to solve linear equations. It is a web app.

It is a demo: there are no accounts and no server for data. Everything is stored locally, in a database on the device.
The only server part is a small function that keeps the keys (ElevenLabs, the AI) out of the browser. It stores
nothing.

**The main requirement:** it works on an iPad and passes its tests in Safari.

## Built with

- **tldraw** (the free version, tldraw 3) for the infinite canvas the student writes on.
- **ElevenLabs** for the tutor's voice.

## Look and feel

The student works on an infinite tldraw canvas that looks like the diary's paper (the designers will send a reference).
The book, Tom Riddle's diary from Harry Potter, is the way in:

- Every time the student comes in, the diary opens on the last session, and the animation takes them onto its canvas.
  A new session starts on the blank page after the last one.
- Each session is a new canvas. Past sessions are kept as pages of the diary, each showing a small snapshot of its
  canvas. The student turns the pages to pick one, enters its canvas and can carry on where they left off.
- On the canvas itself there are no pages and no page turning.

The designers are building the diary's design system step by step.

## The flow

1. The student puts an equation into the diary: pastes a screenshot or a picture, or writes it by hand with a stylus
   (an Apple Pencil on an iPad works, because it is a web app).
2. Tom speaks only when asked: he never speaks on his own. When a step is unclear, the student asks him: writes the
   question by hand, types it, or says it aloud. Tom answers that question with a written explanation in his font,
   [Great Vibes](https://fonts.google.com/specimen/Great+Vibes).
3. Tom never gives the answer. He takes the student only as far as the next step, showing what to think about to
   make it.
4. His hints are concrete. For 3x − 1 = 2 he may suggest moving the −1 across the equals sign. At that moment the −1 on
   the left side turns red and pulses.
5. Tom's explanations are spoken aloud with ElevenLabs. His voice should sound like Tom Riddle as played by Christian
   Coulson in *Harry Potter and the Chamber of Secrets*.
6. The student can also talk instead of writing: they dictate a question or an equation, and Tom answers aloud.

## Equations become interactive: the frameless widget

The equations the student writes become an interactive HTML widget: a **frameless widget**.

### What "frameless" means

- **The look.** Nothing surrounds it: no card, border, background, shadow, title, hint, buttons or text. Only the
  math, typeset, as if it were written straight on the canvas.
- **The check.** There is no Check button. Reaching the answer is the check.
- **No hints in the widget.** It has no coloured sides, no line through the =, no boxes on the terms and no text. Parts
  that can be moved only take the accent colour when they are pointed at or held. The hints come from Tom.

### Which equations it takes

Two sums joined by "=": whole numbers or decimals, each alone or multiplied by the one unknown (any letter), on either
side or both, with exactly one solution. Brackets, fractions and powers are not allowed in the starting equation.
Anything else (no =, two unknowns, x², no unknown, no single solution) does not become a widget, and the diary says
what it can take.

### The whole solution, for 3x − 1 = 2

| Done by | What | The canvas shows |
|---|---|---|
| student | writes or pastes the equation | 3x − 1 = 2 |
| drag | −1 across the = | 3x = 2 + 1 |
| pen | "3x = 3", on the next line | 3x = 3 under it |
| drag | 3 under the 3 on the right | that line becomes x = 3 over 3 |
| pen | "= 1" | x = 3 over 3 = 1 |
| pen | "x = 1", on the next line | x = 1, and congratulations |

**One step is skipped on purpose.** The student does not finish the first line by hand (3x = 2 + 1 = 3). Right after
the drag they go straight to the next line, 3x = 3. Everything after that works exactly as described below.

### 1. A term changes sides and changes its sign

- The student takes −1, drags it across the = and lets go: the equation now reads 3x = 2 + 1.
- The sign flips at the moment the term crosses the =. If the term crosses back, the sign flips back. If it is let go
  on its own side, it returns to its place and nothing changes.
- Dragging + 1 back gives 3x − 1 = 2 again.
- A number term can always be moved. A term with the unknown can be moved while there is more than one of them: in
  5x − 9 = 2x + 6, dragging 2x to the left gives 5x − 9 − 2x = 6.
- Moving everything off one side leaves 0 there.
- Dragging only moves terms. Like terms are combined by writing the next line.

### 2. Going on by hand: written, read, typeset, checked

- The student writes with the pen next to the equation: to the right of the last line, or under it.
- About a second after they stop writing, the ink goes pale, is read by itself, and becomes typeset, in the same style
  as the rest. Nothing else needs to be done.
- What is written under the last line becomes a new line. What starts with "=" continues the last line.
- Every part is checked at once. A new line must have the same solution as the equation. A continuation must equal the
  value of the line it continues.
- A wrong one is typeset and crossed out, and the next thing the student writes takes its place. No wrong try is
  recorded.
- Any correct line is accepted, including one that skips steps (x = 1 written straight away, for example).
- Reading rules:
  - Unfinished ink ("=" alone, or "3x =") stays as it is and is read again together with what is written next.
  - If the student goes on writing while the ink is being read, that reading is dropped, and everything is read again
    when they stop.
  - Ink that is not math for this equation (a note, an arrow, a circle around a term) stays as it is and is not read
    again.
  - If reading fails (no connection, for example), the ink stays and a short note says so. Ink is never lost.
  - Ink written elsewhere on the canvas is never read. With two widgets on the canvas, each reads only what is next to it.
  - Several lines written before a pause are each taken, in order.
  - A written × that is really an x ("3× = 3") is read as x.
- **No tool switching.** With the pen chosen, pressing on a term that can be moved drags it. Pressing anywhere else
  draws, also over the equation.

### 3. The coefficient goes under the other side

- This works only on a line of the form "number × unknown = number", such as 3x = 3. On 3x = 2 + 1 or 3x − 1 = 2 the
  coefficient cannot be pulled off.
- The student pulls the 3 off the x. It follows the pointer in any direction, on both axes. A tiny × appears between the
  3 and the x and grows to full size as they move apart, the same way a number is pulled apart into its parts.
- Dropped under the right side, the 3 becomes its denominator: the line reads x = 3 over 3, with a proper two-floor
  fraction line, not a slash.
- Dropped anywhere else, it goes back and the line is unchanged.
- The same works with negative coefficients (−3x = 12: the −3 moves) and with the unknown on the right (46 = 2x: the 2
  goes under the 46).
- The student then writes "= 1" and the line reads x = 3 over 3 = 1.

### 4. The answer, and congratulations

- The answer is "unknown = its value" on a line of its own: x = 1. The value is a number or a fraction in lowest terms.
- Writing only "= 1" after x = 3 over 3 is not the answer yet.
- When the student writes x = 1 on a new line, it is typeset, a ✓ appears after it, the words "Well done!" show, and a
  short burst of petals plays over the widget. With "reduce motion" switched on there are no petals.
- A wrong answer (x = 2) is crossed out.
- Once it is solved, nothing in the widget can be dragged and nothing more is read. After a reload it shows as it was
  left, without the petals again.

### Without a pen

Where there is no pen (a laptop, for example), the same things are typed: a thin line at the end of the equation takes
"3x = 3" or "= 1" from the keyboard. Terms can be moved and the coefficient divided with the keyboard too. The widget
works with a stylus, a finger, a mouse and a keyboard.

### Grading

- One correct answer solves it and is recorded as one correct try.
- If the student does not reach the answer, no try is recorded. There is no "wrong".
- Doing it again records nothing more.
- Every action the student takes is stored: every drag, every written line, every crossed-out line.

### Edge cases

- x + 4 = 9 → x = 9 − 4 = 5 → x = 5: no coefficient, so no division.
- A solution that is not whole (3x = 11): x = 11 over 3 is the answer. 3.67 is not equal to it and is crossed out.
- 0.5x = 3; the unknown on the right (46 = 5x − 9); the unknown on both sides; −x = 7 (the student writes x = −7).
- Brackets and fractions the student writes in later lines are read and checked; only the starting equation cannot
  have them.
- The starting equation can use a comma as the decimal point, − or -, spaces or none, and a capital X.
