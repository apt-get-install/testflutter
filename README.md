# 똥피하기 2024 (Poop Dodge 2024)

클래식 똥피하기 게임의 Flutter 리메이크 버전입니다.

## 지원 플랫폼

- ✅ **웹 (Web)** - Chrome, Safari, Firefox 등 모든 모던 브라우저
- ✅ **Android** - Android 5.0 (API 21) 이상
- ✅ **iOS** - iOS 12.0 이상

## 실행 방법

### 개발 환경에서 실행

#### 웹에서 실행
```bash
flutter run -d chrome
```

#### Android 에뮬레이터에서 실행
```bash
# Android 에뮬레이터 시작
flutter emulators --launch <emulator_id>

# 앱 실행
flutter run -d android
```

#### iOS 시뮬레이터에서 실행 (macOS만 가능)
```bash
# iOS 시뮬레이터 시작
open -a Simulator

# 앱 실행
flutter run -d ios
```

### 배포용 빌드

#### 웹 빌드
```bash
flutter build web
```
빌드된 파일은 `build/web/` 폴더에 생성됩니다.

#### Android APK 빌드
```bash
flutter build apk
```
APK 파일은 `build/app/outputs/flutter-apk/app-release.apk`에 생성됩니다.

#### iOS 빌드 (macOS만 가능)
```bash
flutter build ios
```

## 게임 조작법

- **좌우 화살표 키**: 캐릭터 이동
- **ESC**: 일시정지 메뉴
- **목표**: 떨어지는 똥을 피해서 최대한 오래 버티기

## 기술 스택

- **Flutter 3.38.6**
- **Dart 3.10.7**
- **Google Fonts** - 폰트
- **Shared Preferences** - 점수 저장

## 개발 환경 설정

1. Flutter SDK 설치
2. 프로젝트 클론
3. 의존성 설치:
   ```bash
   flutter pub get
   ```
4. 실행:
   ```bash
   flutter run
   ```

## 빌드 상태

- ✅ Web Build: 성공
- ✅ Android APK: 성공 (44.5MB)
- ✅ iOS Build: 성공 (14.6MB)

## 라이선스

© 2024 JOLAMAN STUDIOS. ALL RIGHTS RESERVED.