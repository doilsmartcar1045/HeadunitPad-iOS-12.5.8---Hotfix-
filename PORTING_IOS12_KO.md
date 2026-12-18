# iOS 12.5.8 Legacy Port — 개발 메모

## 목표 기기와 범위

- 기기: iPad mini 2 (A7, arm64)
- OS: iOS 12.5.8
- 설치: 비탈옥 일반 앱 설치를 전제로 함
- 연결: Wi-Fi만 사용
- 상대 장치: Android Auto Server (TCP 5277)
- UI: 한국어
- 제외: USB/AOA, 충전 감지 및 충전 이벤트 자동 실행/종료

## 현재 확인된 차단 요소

현재 저장소는 iOS 12 호환 상태가 아니다. Deployment Target만 낮추면 안 된다.

1. `Podfile`의 플랫폼 버전이 iOS 16.6이고 OpenSSL-Universal 3.6을 사용한다.
2. Xcode 프로젝트의 앱/테스트 타깃 Deployment Target이 iOS 16.6이며 프로젝트 objectVersion은 77이다.
3. `Info.plist`에 iOS 13에서 도입된 Scene Manifest가 선언되어 있다.
4. `AppDelegate.swift`가 `UISceneSession`, `UISceneConfiguration`, `UISceneDelegate` 흐름에 의존한다. iOS 12는 Scene 기반 생명주기를 지원하지 않는다.
5. 실제 빌드 성공, iOS 12 기기 실행, AAP 연결은 아직 검증되지 않았다.

## 포팅 순서

### 단계 0 — 재현 가능한 기준 빌드
- GitHub Actions macOS runner에서 CocoaPods 설치와 Xcode 빌드 실행
- 빌드 로그를 보존하고 현재 기준 실패를 확인

### 단계 1 — iOS 12 앱 골격
- Scene 기반 생명주기를 iOS 12 호환 UIApplicationDelegate + UIWindow 구조로 대체
- Info.plist의 Scene Manifest 제거 및 iOS 12 권한 문구 정리
- Swift 컴파일러/SDK에서 지원하지 않는 API를 찾아 availability 분기 또는 대체 구현
- iOS 12에서 설치 가능한 OpenSSL 의존성 버전을 검증

### 단계 2 — 무선 AAP
- TCP 5277 연결, AAP 프레이밍 및 TLS 핸드셰이크 유지
- 네트워크 변경/끊김 감지, 지수형 재시도, 중복 세션 방지, 정상 종료 처리
- 셀룰러 핫스팟은 동일 로컬 Wi-Fi 네트워크에서 서버 포트 접근이 가능한 경우 지원
- 핫스팟 클라이언트 격리, VPN, iOS의 로컬 네트워크 권한/라우팅 문제는 앱만으로 우회할 수 없음

### 단계 3 — 영상/입력/오디오
- A7에서 VideoToolbox H.264 디코딩 및 실제 프레임률/발열/메모리 측정
- 터치 입력과 오디오 경로를 별도 검증
- 미지원 기능은 앱에서 명확하게 비활성화

### 단계 4 — 한국어 및 배포
- 모든 사용자 노출 문자열을 Localizable.strings로 이동
- arm64 기기 빌드 및 서명/설치 경로 확인
- GitHub Actions 산출물은 테스트용이며, 유효한 서명 없이 설치 가능한 IPA라고 보장하지 않음

## 안정성 원칙

네트워크와 서버 동작을 통제할 수 없으므로 모든 연결 끊김을 없앤다고 보장할 수 없다. 목표는 오류 감지, 안전한 세션 정리, 자동 재접속, 상태 표시, 진단 로그로 복구 가능성을 높이는 것이다.

## 현 단계 결과

이 문서는 포팅 기준과 확인된 호환성 차단 요소를 기록한다. 아직 iOS 12 포팅이나 IPA 빌드가 완료된 것은 아니다.
