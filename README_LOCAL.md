# Claude Code Local - Ollama Edition

This setup allows you to run the leaked Claude Code source code locally, connected to your own **Ollama** models. We use **Bun** for high performance and **LiteLLM** to bridge the API gap.

## 🛠 Prerequisites

1.  **Ollama**: Ensure Ollama is installed and running (`ollama serve`).
2.  **Bun**: The local runtime for running TypeScript directly.
    *   `curl -fsSL https://bun.sh/install | bash`
3.  **Python/Pip**: Required for the LiteLLM bridge.
4.  **Models**: Pull your preferred model before starting:
    *   `ollama pull llama3` (or `mistral`, `codellama`, etc.)

## 🚀 Getting Started

1.  Place the `run_claude.sh` script in the root directory.
2.  Make it executable:
    ```bash
    chmod +x run_claude.sh
    ```
3.  Launch the project:
    ```bash
    ./run_claude.sh
    ```

## 🧠 How to Interact

Once the CLI starts, you can interact with your Ollama models just like the real Claude:

*   **Engineering Tasks**: Ask "Refactor this file" or "Fix the bugs in main.tsx". The CLI will use Ollama to analyze your code and suggest edits.
*   **Slash Commands**: Use `/help` to see commands. Commands like `/theme` or `/files` work locally without an API.
*   **Performance**: Since you are running locally, the speed depends on your GPU/CPU and the size of the Ollama model. We recommend `llama3` for a good balance.

## ⚙️ Configuration

To use a different model, edit the variable at the top of `run_claude.sh`:
```bash
OLLAMA_MODEL="mistral"
