# Memblocks

Memblocks is a small terminal tool for carrying working memories between AI assistant chats.

AI assistants have no memory across sessions. Each new chat starts fresh and has no knowledge of what was discussed previously. Prompt engineering helps with short tasks, but it doesn’t solve sustained work across days or months. Memblocks fixes this by letting you capture and carry your work in **memory blocks** that persist outside the AI assistant.

Memblocks does not generate content or communicate with AI assistants directly. All content is created by the AI assistant you’re already using.

## The problem: AI assistants start fresh every session

AI assistants are great at short, focused tasks. They cannot remember what you worked on in a previous chat. Long-term projects get interrupted because the assistant has no knowledge of prior decisions, constraints, or discoveries. You end up repeating explanations, rebuilding context, and losing time.

For example:

- **Improving AI collaboration:** Early in my work with AI assistants, I found their default behavior frustrating. It made me feel like I was going in circles. Over many chats, I gradually built a “collaboration instructions” memory block. At the end of each chat, I ask the AI assistant if there is anything that should be added or updated. It updates the block, which I save externally for the next session. Each iteration improves the relationship and efficiency.

- **Working with a mediocre AI assistant at work:** On a React project, I started a memory block covering project setup, versions, and coding preferences. At the end of each chat, I ask the AI assistant what it learned, and it updates the block. I save the block externally for future chats. This iterative process has transformed test-writing. The AI assistant now produces solid, focused tests that make the app better and make my life much easier. I could not have done this manually because I would never know what is important to capture.

Memblocks solves the root issue: instead of relying on the AI assistant to remember yesterday’s work, you carry persistent, reusable memories forward. Because these blocks are external, you can use them with **any AI assistant**, avoiding lock-in. If you switch assistants, you can bring your existing work with you. If you return to a previous assistant, you can bring new work back. Your memory travels with you.

## What Memblocks is and isn’t

**What it is:**
- A tool to capture, store, and carry memory blocks between AI assistant chats. Each block is a durable, reusable piece of knowledge that persists across sessions and can be used with any assistant.
- Memory blocks are stored as Markdown files with YAML front matter, readable by any machine, or person.
- A way to combine multiple blocks into a single, ordered chunk. You choose what matters for the current task, and Memblocks keeps the order consistent and predictable.
- Focused on durability and repeatability. It’s not flashy, but it reliably keeps your work intact over time.

**What it isn’t:**
- It does not generate content or replace the AI assistant. You still need to do the thinking or ask the assistant for output.
- It does not interpret, summarize, or transform content automatically. What you save is exactly what gets carried forward.
- It is not a fancy GUI or cloud service.

**Design principles:**
- Simplicity over cleverness. The app does one thing well: storing and combining memory blocks reliably.
- Reuse first. Save once, use many times. This prevents wasted effort and keeps work consistent.
- Explicit over implicit. You select what to carry forward and in what order. Nothing is guessed or assumed.
- Pure Ruby, no external dependencies. This makes it usable on machines where you can’t install additional software, like many work environments. Anyone can read the code to see exactly what it does before running it.

## How it works conceptually

Memblocks is built around the idea of **memory blocks**. Each block is a self-contained piece of information: a memory, a prompt, a summary, or a workflow. You save these blocks outside the AI assistant so they persist across sessions and can be reused with any assistant.

The typical workflow looks like this:

1. **Create or update a memory block:** You or an AI assistant produce content and save it as a memory block. A block can contain anything relevant, such as project notes, coding rules, collaboration instructions, or decisions you want to carry forward.

2. **Select blocks for a session:** When starting a new chat, you choose which memory blocks are relevant. You can combine multiple blocks in a sensible default order, or reorder them if needed.

3. **Combine and copy:** Memblocks combines the selected blocks into a single chunk of text and copies it to your clipboard. You paste this into any AI assistant chat to continue your work.

4. **Iterate and update:** After the chat, ask the AI assistant to update the memory block with any important new findings. Save the updated version externally. Each session builds on the last, creating a durable and evolving set of memories you can reuse over time. These blocks are **portable**, so you can use them with any assistant and move your work freely.

This approach keeps important information intact, reduces repetition, and supports consistent collaboration. The AI assistant doesn’t need to remember yesterday’s work, because you bring the memory with you.

## Who this is for

Memblocks is for anyone who works with AI assistants and wants to carry memory forward between chats. It helps when you want consistent decisions, reusable prompts, or durable memory across multiple sessions.

It is especially useful for:

- Developers managing code projects with AI assistant help.
- People collaborating with AI assistants over weeks or months.
- Anyone who wants to build repeatable workflows, reusable prompts, or improve one-off chats.
- Users who want to keep their work portable and avoid being locked into a single assistant.

Memblocks works for both ongoing projects and casual interactions. Even a single chat can benefit from having pre-saved instructions or memories that guide the AI assistant consistently.

## Memory Block Storage

**Here's how the memory blocks are stored** 

Filename: *myreactapp_memory_block_project_core.md*

```markdown
---
project: MyReactApp
type: Memory Block
title: Project Core
shortname: project_core
tags: react, setup
---

## Project Overview
Basic React project setup and coding conventions.

## Coding Rules
- Use functional components
- Keep functions focused
- Prefer hooks for state and effects

## Project Notes
- React version 18
- ESLint enabled
- Project uses Vite for bundling
```


**Here's what gets pasted into the AI assistant chat**

The header and footer help the AI assistant keep track of what's in each memory block for when you update things at the end of the chat.

```text
[BEGIN Memory Block: Project Core | Project: myreactapp | Tags: react, setup]
## Project Overview
Basic React project setup and coding conventions.

## Coding Rules
- Use functional components
- Keep functions focused
- Prefer hooks for state and effects

## Project Notes
- React version 18
- ESLint enabled
- Project uses Vite for bundling
[END Memory Block: Project Core]
```

It helps to paste in your current block at the time you ask the AI assistant to update it with the new important information. All the AI assistants I've worked with seem to be more reliable about keeping the things you have locked in when you give it the block and ask it to update it right there. 

## Status / expectations

Memblocks is a personal project that I’ve built for my own workflows, but I’m sharing it for anyone who finds it useful. It works reliably for storing and combining memory blocks, but it’s not a polished commercial product. Expect:

- A simple terminal-based tool that does one thing well: capture, store, combine, and copy memory blocks.
- Active use in real projects, so the workflow and features evolve over time.
- No cloud service, no fancy GUI, no automatic AI assistant integration. It’s written in pure Ruby with no external dependencies, so it works on machines where you can’t install additional software. Anyone can read the code to see exactly what it does before running it.

Think of it as a tool that works best for people who want durable, portable memories across chats and are comfortable with minimal, frictionless interfaces.

## Getting started

Using Memblocks is simple:

1. **Create or update a memory block:** Save any relevant information—project notes, coding rules, collaboration instructions, or prompts.
2. **Select memory blocks for a session:** Pick what’s relevant for the current chat or task.
3. **Combine and copy:** Memblocks merges the selected blocks and copies them to your clipboard.
4. **Paste into your AI assistant chat:** Continue your work with all the relevant memories in place.
5. **Iterate:** After each chat, ask the AI assistant to update the memory block with any important new findings and save the new version. This keeps your knowledge base current and builds a durable, evolving set of memories over time.

That’s it. The goal is minimal friction: focus on the work, not managing memory.

## Contributing and feedback

Memblocks is a personal project, but I welcome ideas, suggestions, or improvements. If you find a bug, have a feature request, or think of a better workflow, feel free to open an issue or submit a pull request.

A few things to keep in mind:

- Memblocks is designed to be simple, portable, and dependency-free. Feature requests that add complexity or external dependencies may not align with the core goals.
- The workflow is evolving. I actively use it, so behavior may change slightly over time as new needs or insights emerge.
- Your feedback is valuable. Even small ideas about usability, clarity, or documentation help make the tool better for everyone.

Contributing doesn’t have to be formal. Sharing experiences, tips, or examples of how you use memory blocks is welcome and helpful.

## License

Memblocks is currently provided for personal use. All rights reserved. Commercial distribution or resale is not permitted at this time.

## Acknowledgments

- Inspired by the challenges of carrying memory across AI assistant chats and the need for durable, reusable workflows.
- Thanks to the open source community for ideas, examples, and tools that informed the design.
