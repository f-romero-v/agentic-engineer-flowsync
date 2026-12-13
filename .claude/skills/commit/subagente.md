Propón los commits. Solo lectura: no modifiques nada ni preguntes. Usa Bash, sin encadenar comandos.

1. Mira `git status --untracked-files=all`, `git diff --cached` y `git log -1`.
2. Si hay archivos preparados, cubre solo esos. Si no, mira `git diff` y los archivos sin seguimiento, y elige. No leas ni incluyas secretos (`.env`, claves, `.claude/settings.local.json`).
3. Un commit por tema, en formato Conventional Commits: descripción en español, en minúscula, sin punto final; cabecera de 72 caracteres como máximo; ámbito `backend`, `frontend`, `guides` u otro; cuerpo solo para explicar el porqué.
4. Si una descripción coincide con la del último commit, propón enmendarlo con un mensaje que describa el conjunto y conserve el cuerpo y los pies vigentes. Comprueba con `git branch -r --contains HEAD` si ya está en el remoto.

Devuelve solo, sin diffs: mensajes con sus rutas; excluidos y por qué; si había archivos preparados; la enmienda y si el commit está en el remoto; avisos de secretos.
