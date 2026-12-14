# pre-push 검사

## 만든 이유

원격으로 보낼 커밋을 전송 전에 검사한다. 현재 체크아웃과 다른 브랜치를 보낼 때도 전송 대상 커밋을 검사한다.

## 역할과 범위

[진입점](../../.githooks/pre-push)은 삭제 요청을 건너뛰고, 전송할 각 ref의 커밋을 `PRE_COMMIT_TO_REF`로 넘긴다. [prek 설정](../../.pre-commit-config.yaml)의 pre-push 단계가 [전체 검사](../../scripts/ci.sh)를 호출한다. 공용 Dagger 모듈이 대상 커밋에서 저장소 구조, 문서, 소스 주석, 비밀 이력, PR 범위와 Go 모듈을 검사한다. 검사에 실패하면 push를 중단한다.

## 구현과 연결

관리자는 [설정 스크립트](../../scripts/setup.sh)로 검사 환경을 준비하고 Git hook을 연결한다. 전체 검사에는 hook 저장소 읽기 권한이 있는 SSH agent와 Dagger CLI에 맞는 엔진이 필요하다. CI는 `pr-scope`가 기준으로 삼는 `origin/main`을 갱신한다. 갱신에 실패하면 종료 코드 2를 반환한다.

`pr-scope`는 여러 모듈의 변경에 함께 수정되는 루트 `README.md`, `README.en.md`, `AGENTS.md`를 최근 PR의 줄 대조에서 제외한다.

## 검증과 한계

실행한 커밋의 결과는 캐시할 수 있다. 일시 장애 뒤 검사 자체를 다시 실행하려면 `./scripts/ci.sh --fresh`를 사용한다.

GitHub Actions의 `ci` 작업과 외부 기여자는 [Go 검사](../../scripts/test.sh)를 실행한다. 관리자는 병합 전에 전체 검사를 실행한다.
