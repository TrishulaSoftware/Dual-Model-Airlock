# Dual-Model-Airlock v2.0 - Sovereign Container Image
FROM python:3.12-slim-bookworm

LABEL org.opencontainers.image.title="Dual-Model-Airlock" \
      org.opencontainers.image.description="Sovereign Framework-Free IPC & REST Security Bridge Between Gemini, Claude Code, Codex, and Aider" \
      org.opencontainers.image.url="https://trishulasoftware.github.io" \
      org.opencontainers.image.source="https://github.com/TrishulaSoftware/Dual-Model-Airlock" \
      org.opencontainers.image.vendor="Trishula Software" \
      org.opencontainers.image.authors="Cliff Finneyfrock" \
      org.opencontainers.image.licenses="MIT"

WORKDIR /app

# Ensure non-root execution and security perimeter
RUN groupadd -r airlock && useradd -r -g airlock airlock

# Copy source code and entrypoint
COPY airlock_core.py airlock_bridge.py airlock_server.py cli.py pyproject.toml README.md LICENSE SKILL.md ./

# Verify Python syntax and install CLI entrypoint
RUN python -m py_compile airlock_core.py airlock_bridge.py airlock_server.py cli.py && \
    pip install --no-cache-dir -e . && \
    chown -R airlock:airlock /app

USER airlock

EXPOSE 9090

HEALTHCHECK --interval=30s --timeout=5s --start-period=5s --retries=3 \
  CMD python -c "import urllib.request; urllib.request.urlopen('http://127.0.0.1:9090/health', timeout=3)" || exit 1

ENTRYPOINT ["dual-model-airlock"]
CMD ["serve", "--port", "9090", "--host", "0.0.0.0"]
