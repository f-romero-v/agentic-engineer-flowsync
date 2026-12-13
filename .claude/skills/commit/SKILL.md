---
name: commit
description: Redacta un mensaje Conventional Commits y hace el commit solo si se confirma. Úsala al pedir un commit o su mensaje.
---
No modifiques nada antes de que respondan que sí.

1. Decide quién redacta:
   - Si has hecho tú los cambios en esta conversación, redacta tú: sabes el porqué.
   - Si no, mide con `git diff HEAD --stat` y `git status --short -uall`, sumando las líneas de los archivos nuevos. Usa subagente solo si pasa de 300 líneas o 10 archivos; si es lo último de la sesión, solo si además el contexto está casi lleno.
   - Sin subagente: sigue `.claude/skills/commit/subagente.md`.
   - Con subagente: `general-purpose` (nunca `fork`), con solo este encargo: "Lee `.claude/skills/commit/subagente.md` en <ruta del repositorio> y síguelo". No leas tú los diffs.
2. Enseña, sin tablas, los mensajes, archivos cubiertos, excluidos y avisos. Si propone enmendar un commit ya en el remoto, avisa de que reescribe historia publicada.
3. Con `sin commit`, `sin enviar` o si solo piden el mensaje, termina. Si no, haz una única pregunta: ¿commit? (y ¿enmienda o nuevo?, si la propone).
4. Si responden que sí, con Bash y sin encadenar comandos:
   - Mira `git status --short`; para si hay secretos preparados o los archivos no coinciden con la propuesta.
   - `git add <rutas>` (nunca `-A` ni `.`) y `git commit` (un `-m` por bloque), con `--amend` si lo eligió. Con varios commits, uno a uno, sacando del índice lo que no toque (`git restore --staged`).
   - Di el hash y la cabecera. Sin `git push`.
