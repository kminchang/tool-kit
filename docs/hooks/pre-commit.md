# pre-commit 검사

## 만든 이유

커밋을 만들기 전에 비밀과 큰 파일의 유입을 막고, 문서와 주석 위반을 확인한다.

## 역할과 범위

prek 내장 검사로 파일명, 5 MiB 파일 크기 제한, 개인키를 확인한다. 공용 `secret-staged` hook은 Gitleaks로 스테이징 영역을 검사한다. 공용 검사에는 루트 문서 이름, 루트 영어 README의 존재, 문서와 소스 주석 검사도 포함된다. 문서 서식 hook이 파일을 고치면 변경을 검토하고 다시 스테이징한다.

## 구현과 연결

관리자는 [설정 스크립트](../../scripts/setup.sh)로 [진입점](../../.githooks/pre-commit)을 연결한다. 검사 목록은 [prek 설정](../../.pre-commit-config.yaml)에 있다. 공용 hook을 준비하려면 hook 저장소를 읽을 수 있는 SSH agent가 필요하다.

## 검증과 한계

설정 스크립트는 공용 hook을 준비한 뒤 연결한다. SSH agent가 없거나 hook 준비가 실패하면 종료 코드 2를 반환하며 기존 hook 경로를 유지한다.

이전 커밋의 비밀 이력은 [전체 검사](pre-push.md)의 `secret-history`가 확인한다. 모듈 README의 번역이 함께 갱신됐는지는 리뷰에서 확인한다.
