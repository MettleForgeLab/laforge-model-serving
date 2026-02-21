# Model Identity (LaForge)

Important naming clarification:

- **LLaMA** is the model family (like the animal).
- **Ubuntu** is an operating system (not a model).

Current A/B engines:

## A-side (creative)

- Name: Minstrel
- Model: mistralai/Mistral-7B-Instruct-v0.2
- Endpoint: http://localhost:8000/v1

## B-side (grounding)

- Name: LLaMA-3 8B (AWQ)
- Model: casperhansen/llama-3-8b-instruct-awq
- Endpoint: http://localhost:8001/v1

Serving layer responsibilities:

- serve models reliably
- report stable model IDs in /v1/models
- do not decide routing or folding
