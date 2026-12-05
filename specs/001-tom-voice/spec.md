# Feature Specification: Tom's voice

**Feature Branch**: `001-tom-voice`

**Created**: 2026-12-05

**Status**: Draft

**Input**: User description: "Голос Тома через ElevenLabs: объяснения Тома озвучиваются голосом ElevenLabs (голос как у Тома Реддла в исполнении Кристиана Коулсона, см. description.en.md). Ключ ELEVENLABS_API_KEY и ID голоса ELEVENLABS_VOICE_ID хранятся только на сервере (локально в .env.local, на проде в переменных окружения хостинга), никогда не попадают в браузер и в git (.gitignore с .env*.local). Браузер просит озвучку у нашего серверного роута, а роут обращается к ElevenLabs и возвращает аудио. Почему: ключ в клиентском JS может украсть любой, у кого есть приложение; а Том должен говорить."

## User Scenarios & Testing *(mandatory)*

### User Story 1 - The student hears Tom (Priority: P1)

Tom's words are spoken aloud in his voice, so the student hears him as well as reading him.

**Why this priority**: It is the feature. Tom is a voice in the diary, not only text on the page.

**Independent Test**: Open the diary on an iPad in Safari and tap: Tom says a fixed greeting line in his voice. (The tutor
that writes real explanations does not exist yet; the greeting stands in for them.)

**Acceptance Scenarios**:

1. **Given** the diary is open, **When** the student taps to hear Tom, **Then** Tom's line is spoken in his voice.
2. **Given** Tom is speaking, **When** he gets a new line to say, **Then** the old line stops and the new one is spoken.
3. **Given** the voice service cannot be reached, **When** Tom has a line to say, **Then** nothing is spoken, the page
   keeps working, and no error blocks the student.

---

### User Story 2 - The team sets up the voice key safely (Priority: P2)

A developer puts the voice key and voice ID in one local settings file and Tom speaks on their machine. The deployed
app reads them from the hosting settings. The key never ends up in version control or in anything the browser
downloads.

**Why this priority**: The key pays for the voice. Anyone who gets it can spend the team's credits.

**Independent Test**: With the key set, Tom speaks. Search everything the browser downloads, and the repository, for the
key: it is not there.

**Acceptance Scenarios**:

1. **Given** a fresh checkout, **When** the developer adds the key and voice ID to the local settings file, **Then** Tom
   speaks and version control does not offer to commit that file.
2. **Given** the key is missing, **When** Tom has a line to say, **Then** nothing is spoken and the developer sees a
   clear message that the key is missing.

---

### Edge Cases

- Safari on iPad does not play sound until the student has touched the page once: the first line is spoken after a tap.
- Empty text, or text longer than one explanation needs, is refused by the speech service and nothing is spoken.
- The student taps again while Tom is speaking: covered by Story 1, scenario 2.

## Requirements *(mandatory)*

### Functional Requirements

- **FR-001**: The app MUST speak a given line of Tom's text aloud in Tom's voice.
- **FR-002**: The browser MUST get the audio only from the app's own server. It MUST NOT talk to the voice provider
  directly.
- **FR-003**: The voice key and voice ID MUST exist only on the server: never in code or files sent to the browser,
  never in version control.
- **FR-004**: The server MUST refuse empty text and text over 1,000 characters without calling the voice provider.
- **FR-005**: A new line MUST stop the one being spoken.
- **FR-006**: If speech fails (no key, no connection, provider error), the app MUST stay usable and silent, and the
  server MUST log why.

### Key Entities

- **Line**: a piece of Tom's text to be spoken. Only its text matters here.

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: On an iPad in Safari, Tom starts speaking within 3 seconds of the tap.
- **SC-002**: The key appears in 0 files the browser downloads and 0 files in the repository.
- **SC-003**: A developer with the key and voice ID hears Tom within 5 minutes of a fresh checkout.

## Assumptions

- The user chose the names: `ELEVENLABS_API_KEY` and `ELEVENLABS_VOICE_ID`, in `.env.local` locally (ignored by git
  through `.env*.local`), and in the hosting provider's environment variables in production.
- The voice ID is a voice from the ElevenLabs library that fits the character: a young, polite, cold British man. It is
  not a clone of the actor's voice: cloning a real person's voice without their consent breaks ElevenLabs' terms.
- There are no accounts, so the speech service is open to anyone who has the app. The 1,000-character limit caps what
  one request can spend; anything stronger waits until there are users.
- Tom speaks whatever language his text is in.
- Out of scope: the tutor that writes Tom's explanations, the student speaking to Tom, a mute button, and caching the
  audio.
