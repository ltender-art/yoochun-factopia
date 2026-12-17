# 유천팩토피아 정보 허브 — 유명공인중개사사무소

안양시 만안구 전파로 30 **유천팩토피아**를 전문으로 하는 **유명공인중개사사무소**(유천팩토피아 전문)의 정보 페이지입니다.
Apple Store KR(`apple.com/kr/store`) 스타일의 밝은 톤(`#f5f5f7` 배경 · 흰 카드)에 딥 버건디(`#7D1230`) 포인트를 쓰고,
글자는 고대비(`#1d1d1f`, `#3a3a3c`, `#48484a`)로 읽기 쉽게 잡았습니다.

빌드 과정 없이 `index.html` 한 파일로 동작하며, GitHub Pages에 그대로 올리면 됩니다.

- 목표 주소: https://ltender-art.github.io/yoochun-factopia/
- 상담 전화: 010-6490-6053
- 대표 블로그: https://blog.naver.com/ltender

## 현재 상태 (2026-12-16 기준)

| 항목 | 상태 |
| --- | --- |
| 페이지 제작·검수 | 완료 (데스크톱 1920 · 모바일 390 스크린샷 검수) |
| 저장소 생성 | **미완료** — Pickle의 GitHub 연결(GitHub App)에는 저장소 생성 권한이 없습니다 (`Resource not accessible by integration`) |
| GitHub Pages 배포 | 저장소가 만들어지면 아래 순서로 올리면 됩니다 |

## 배포 방법 (2가지 중 하나)

### A. GitHub 화면에서 저장소를 만든 뒤 푸시

1. https://github.com/new 에서 Repository name `yoochun-factopia`, **Public** 선택 후 생성
2. 이 폴더에서:

```bash
cd repos/yoochun-factopia
git init -b main
git add -A
git commit -m "유천팩토피아 정보 허브 최초 배포"
git remote add origin https://github.com/ltender-art/yoochun-factopia.git
git push -u origin main
git push origin main:gh-pages
```

3. 저장소 → Settings → Pages → Source: **Deploy from a branch**, Branch: **gh-pages** / `(root)` → Save
4. 1~2분 뒤 https://ltender-art.github.io/yoochun-factopia/ 접속 확인

### B. `gh` CLI에 저장소 생성 권한이 있는 계정으로 로그인한 경우

```bash
gh repo create ltender-art/yoochun-factopia --public \
  --description "안양 유천팩토피아 전문 · 유명공인중개사사무소 정보 허브" \
  --source repos/yoochun-factopia --push
```

이후 `git push origin main:gh-pages` 후 Pages 설정을 `gh-pages` 브랜치로 지정합니다.

### C. 저장소를 만든 뒤 한 번에

```bash
bash deploy.sh        # main·gh-pages 푸시까지
```

푸시가 `403`으로 막히면 이 저장소가 Pickle의 GitHub 연결에 포함되지 않은 것입니다.
https://github.com/apps/pickle/installations/new 에서 저장소를 추가하거나 GitHub Desktop으로 한 번만 푸시하면 됩니다.

## 개업 등록 뒤 바꿀 것

지금은 법적 안전장치로 등록번호·사업자번호를 "게시 예정"으로 두었습니다. 등록이 끝나면 아래를 실제 값으로 바꿉니다.

### 1) 중개사무소 등록번호

`index.html`에서 `(등록 완료 후 게시 예정)` 을 찾아 실제 등록번호로 교체합니다.
(예: `제41273-2027-00000호` — 관할 지자체 등록번호 형식 그대로)

푸터 사업자 정보 표(`<span class="v pending">`) 1곳과 히어로 아래 안내문(`hero-note`)의
`중개사무소 등록번호는 등록 완료 후 게시` 문구가 같은 내용입니다.

### 2) 사업자등록번호

`(등록 완료 후 게시 예정)` 을 실제 번호로 교체합니다. 푸터 사업자 정보 표 1곳입니다.

### 3) 유선 전화번호

현재는 대표 휴대전화 `010-6490-6053` 만 표기되어 있습니다. 사무실 유선번호가 생기면:

- `href="tel:01064906053"` → `href="tel:031XXXXXXX"`
- 화면에 보이는 `010-6490-6053` 문자열
- JSON-LD의 `telephone` (`+82-10-6490-6053`) 과 `contactPoint`
- `README.md`의 상담 전화

> 휴대전화는 그대로 두고 유선번호를 **추가**하려면, 푸터 `대표전화` 줄을
> `<a href="tel:031...">031-...</a> · <a href="tel:01064906053">010-6490-6053</a>` 형태로 늘리면 됩니다.

### 4) 사무소 호실

푸터 `사무소 소재지`의 `(호실은 추후 게시)` 를 실제 호실(예: `유천팩토피아프라자 104호`)로 바꾸고,
JSON-LD `RealEstateAgent.address.streetAddress` 에도 호실을 넣습니다.

### 5) 사진 — 2026-12-17 반영 완료

대표 블로그 `blog.naver.com/ltender` 글 「안양 지식산업센터 진짜 원조 유천팩토피아를 소개합니다.」(logNo=223096255968)의
현장 사진 6장을 `assets/`에 넣고, 히어로 아래 **대표 사진**과 "현장 사진" 섹션(`id="photos"`)에 배치했습니다.

| 파일 | 내용 | 원본 파일명 |
| --- | --- | --- |
| `assets/yucheon-factopia-courtyard.jpg` | 건물 안쪽 광장·주차 (대표 사진) | 유천팩토피아_건물정면_1.jpg |
| `assets/yucheon-factopia-facade.jpg` | 건물 외관·유천팩토피아 간판 | 20230328_091844.jpg |
| `assets/yucheon-factopia-gate.jpg` | 정문·조경·진입로 | 유천팩토피아_정문_2.jpg |
| `assets/yucheon-factopia-parking.jpg` | 주차타워 경사로 | 유천팩토피아_주차타워.jpg |
| `assets/yucheon-factopia-freight-dock.jpg` | 화물승강장 (트럭 하역) | 유천팩토피아_화물승강장_1.jpg |
| `assets/yucheon-factopia-elevator.jpg` | 화물 엘리베이터 승강장 | 유천팩토피아_화물엘베.jpg |

사진을 바꿀 때는 같은 파일 이름으로 덮어쓰면 마크업을 고칠 필요가 없습니다. `og.png`도 대표 사진을 배경으로 다시 만들었습니다.

### 6) 오픈 시기 문구 — 2026-12-17 정리 완료

"2027년 2월 오픈 예정" 계열 문구를 페이지 본문·`<title>`·og/twitter·JSON-LD·`og.png`에서 모두 지웠습니다.
상단 `.notice`는 `유천팩토피아 전문 · 현장 사진과 단지 정보`로 시작합니다. 나중에 배지 문구를 바꾸려면
`.notice`의 `<b>`와 `<title>`·`og:title`·JSON-LD 설명을 함께 손보십시오.

## 파일 구성

| 파일 | 역할 |
| --- | --- |
| `index.html` | 페이지 본문 (HTML + CSS + 구조화 데이터) |
| `og.png` | 카카오톡·문자 공유 미리보기 이미지 (1200×630, 대표 사진 배경) |
| `assets/` | 현장 사진 6장 (블로그 `ltender` 원본, JPEG) |
| `favicon.svg`, `apple-touch-icon.png` | 파비콘, 홈 화면 아이콘 |
| `robots.txt` | 검색·AI 크롤러 허용 + 사이트맵 위치 |
| `sitemap.xml` | 사이트맵 |
| `.nojekyll` | GitHub Pages에서 Jekyll 처리 없이 배포 |
| `deploy.sh` | 저장소를 만든 뒤 `bash deploy.sh`로 main·gh-pages 푸시 |

## 페이지에 실린 사실과 출처

가짜 호실, 가짜 관리비 단가, 가짜 후기·거래건수는 넣지 않았습니다. 모든 수치는 아래 공개 자료로 확인한 값입니다.

| 항목 | 값 | 출처 |
| --- | --- | --- |
| 사용승인일 | 1992. 10. 31. | 국토교통부 건축물대장 표제부 |
| 규모 | 지하 3층 / 지상 8층 | 건축물대장 |
| 연면적 | 72,468.29㎡ | 건축물대장 |
| 대지면적 / 건축면적 | 13,650㎡ / 10,351.17㎡ | 건축물대장 |
| 건폐율 / 용적률 | 75.83% / 337.01% | 건축물대장 |
| 호실 / 주차 / 승강기 | 395호실 / 240대 / 6대 | 건축물대장 |
| 구조 / 용도 | 철근콘크리트구조 / 공장 | 건축물대장 |
| 지식산업센터 등록 | 등록 · 개별입지 · 일반공업지역 | 한국산업단지공단 팩토리온 (2026. 9. 말 기준) |
| 시행 · 허가 · 착공 · 완료 | 유천건설㈜ · 1990. 9. 2. · 1990. 12. 20. · 1992. 10. 31. | 안양시 지식산업센터(공장설립) 현황 |
| 공장 63,845㎡ / 지원시설 8,623.29㎡ | 연면적 구성 | 안양시 지식산업센터 현황 |
| 명학역 | 직선 약 600m, 보행 약 1.0km · 16분 | 카카오맵 도보 경로 (2026. 12. 16. 조회) |
| 금정역 | 차량 약 2.5km · 9분 | 티맵 경로 (2026. 12. 16. 조회) |
| GTX-C | 2026. 9. 15. 착공, 60개월, 개통 목표 2031년 | 국토교통부 |
| 인덕원동탄선 | 2029년 개통 목표, 2026. 9. 공정률 20.4% | 국가철도공단 |
| 입주 가능 업종 | 법 제28조의5 · 시행령 제36조의4 (시행 2026. 12. 3.) | 국가법령정보센터 |

### 일부러 넣지 않은 것

- **관리비 단가** — 호실·용도·계절에 따라 달라 공개 자료로 확인되지 않습니다. FAQ에서 "추정 단가를 제시하지 않는다"고 밝히고 관리사무소 고지 기준으로 안내한다고 적었습니다.
- **호실 목록·평수·가격** — 실제 매물이 확인되기 전에는 넣지 않았습니다.
- **거래 건수·후기·평점** — 만들어 넣지 않았습니다.
- **인물 사진** — AI 생성 인물 사진을 실제 대표 사진처럼 쓰지 않기 위해 명함형 카드로 처리했습니다.

## SEO / AI 검색(AEO·GEO) 구조

- JSON-LD 4종: `RealEstateAgent`, `Place`(유천팩토피아), `FAQPage`(8문항), `WebSite`
- FAQ는 화면의 질문·답변과 JSON-LD의 문구를 **같은 내용**으로 맞췄습니다 (검색엔진·LLM이 본문과 구조화 데이터를 대조할 때 어긋나지 않도록)
- `robots.txt`에 GPTBot·OAI-SearchBot·PerplexityBot·ClaudeBot·Google-Extended 등 AI 크롤러를 명시적으로 허용
- OpenGraph·Twitter 카드, canonical, `og:image`(1200×630) 완성
- 모든 사실 문장에 기준 시점("2026년 12월 확인")과 출처를 함께 적어, 인용될 때 오래된 수치가 현재 값처럼 쓰이지 않게 했습니다
