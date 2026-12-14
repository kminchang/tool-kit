# commit-msg 검사

## 만든 이유

커밋 제목의 형식을 통일해 변경의 종류를 이력에서 확인할 수 있도록 한다.

## 역할과 범위

커밋 메시지는 Conventional Commits 형식을 따른다. 자동 생성된 merge, revert, fixup 메시지에도 같은 규칙을 적용한다.

## 구현과 연결

[진입점](../../.githooks/commit-msg)은 [prek 설정](../../.pre-commit-config.yaml)의 공용 `commit-format`과 `commit-ai-footer`를 실행한다. `commit-format`은 공용 설정으로 제목 형식을 검사한다. `commit-ai-footer`는 금지된 AI 작성 표기를 막는다.

## 검증과 한계

규약에 맞는 제목과 맞지 않는 제목을 메시지 파일에 적고 진입점에 각각 넘겨 통과와 실패를 확인할 수 있다. AI 작성 표기 검사는 공용 hook이 정의한 패턴의 일치 여부를 확인한다.
