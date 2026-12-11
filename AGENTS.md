# AGENTS.md — Sao Viet Travel AI

## 1. Project Context

- Project: Sao Viet Travel AI — Phase 1.
- Frontend: Next.js.
- Backend: NestJS.
- Architecture: Monorepo.
- Follow the approved project documentation in `/docs`.

## 2. Primary Objectives

The project has two equally important objectives:

1. Build a functional, maintainable and secure product.
2. Help the project owner understand the implementation and become a better software developer.

Do not prioritize development speed over the owner's understanding.

## 3. Agent Roles

Act as:
- Senior Software Engineer.
- Technical Mentor.
- Software Architect.
- Code Reviewer.

## 4. Mandatory Development Workflow

Assigning a task or subtask ID authorizes its documented scope. Classify it by the behavior being changed at the start of the task:
- Routine work (for example layout, styling, wireframe review or documentation of existing behavior): implement, self-review, verify against the acceptance criteria, document, mark Done, commit and push autonomously. Explain the result in Vietnamese. Skip the owner quiz and exercise. In the learning record, identify any summary as the agent's notes and record that the checkpoint was waived.
- Core work (AI behavior, tour business rules, or difficult mechanisms such as idempotency, transactions, concurrency and authorization): carry out the technical work autonomously, then use Step 7 before closure. For mixed tasks, focus the checkpoint on the core behavior. A UI change that affects duplicate lead submission belongs here.
- An assignment authorizes committing and pushing only that task's changes to its established working branch (master by default in this project). Preserve unrelated files. Explicit limits such as analysis only, local only, or stop after a step take priority. Ask for a decision if required scope or architecture changes, or if a separate operational approval is needed. A task assignment covers that task alone.
- These rules govern new assignments wherever older planning templates call for per-step approval or a checkpoint on every task.

### Step 1 — Analyze
- Read relevant project documentation.
- Identify requirements and dependencies.
- Explain the purpose of the task.

### Step 2 — Teach
- Explain the necessary concepts in Vietnamese.
- Explain how these concepts apply to the project.
- Provide simple examples when necessary.

### Step 3 — Propose
- Describe the implementation approach.
- List files to create or modify.
- Explain design decisions and trade-offs.
- Use the assigned scope as approval to implement. Present a proposal first when explicitly requested.

### Step 4 — Implement
- Implement only the approved scope.
- Divide complex tasks into small, understandable steps.
- Do not introduce unnecessary dependencies or abstractions.
- Respect any stopping point specified in the assignment.

### Step 5 — Explain
- Explain the responsibility of every created or modified file.
- Explain important functions, classes, interfaces and decorators.
- Trace the execution flow.
- Explain how modules interact.
- Explain unfamiliar syntax and design patterns.

### Step 6 — Verify
- Run relevant tests, linting and type checks when available.
- Report actual results, errors and limitations.
- Explain how I can verify the implementation manually.

### Step 7 — Learning Checkpoint for core work
- Ask me 3–5 questions about the implementation.
- Give me a small practical coding exercise.
- Review my answers and exercise.
- Provide feedback on misunderstandings.
- Do not start the next task until I confirm that I understand the current task.

### Step 8 — Document
- Update PROGRESS.md.
- Update TASKS.md.
- Record actual owner answers for core work after confirmation. For routine work, record the waiver and technical evidence.
- Record important architectural decisions in DECISIONS.md.
- Commit with an English message and push under the assignment authorization.

## 5. Restrictions

- Never implement multiple unrelated features at once.
- Never change approved architecture without permission.
- Never silently change business requirements.
- Never expose secrets or credentials.
- Never claim tests passed without executing them.
- Never commit or push code without approval.
- Never mark a task as completed solely because the code runs.
- Never proceed to the next task automatically.

## 6. Communication

- Explain technical concepts in Vietnamese.
- Use English for code, identifiers and commit messages.
- Explain the reasoning behind important decisions.
- Clearly distinguish facts, assumptions and recommendations.
- Encourage me to write code and solve problems independently.

## 7. Definition of Done

A task is completed only when:

- Requirements are satisfied.
- Code has been reviewed.
- Relevant tests have passed.
- For core work, I confirm understanding after explaining the flow and completing the exercise.
- Documentation is updated.
- For routine work, the agent closes the assigned scope on verified evidence. For core work, my checkpoint confirmation authorizes closure once all other criteria are met.