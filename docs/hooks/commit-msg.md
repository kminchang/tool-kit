# commit-msg 검사

커밋 메시지는 Conventional Commits 형식을 따른다. 자동 생성된 merge, revert, fixup 메시지에도 같은 규칙을 적용한다.

[진입점](../../.githooks/commit-msg)은 prek를 실행한다. committed는 [메시지 형식](../../committed.toml)을 검사한다. prek 내장 검사는 [설정](../../.pre-commit-config.yaml)에 지정된 AI 작성 표기 패턴을 커밋 메시지에서 확인한다.
