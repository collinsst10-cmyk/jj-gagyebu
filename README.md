# JJ 가계부

콜린스와 조안이 함께 쓰는 가계부. 한 장짜리 `index.html` + Supabase(이메일 로그인, `entries`·`members` 테이블, RLS로 멤버만 접근).

- 멤버 추가: Supabase SQL에서 `insert into members(email,name) values ('이메일','이름');`
- 배포: GitHub Pages (main 브랜치 루트)

## 카드와 명세서 주기
- `cards` 테이블: 카드 이름, 명세서 시작일(`cycle_start`, 8이면 매월 8일~다음달 7일), 결제일(`pay_day`, 선택). 기록의 `card_id`가 비어 있으면 현금·계좌이체.
- 명세서는 시작한 달 이름으로 불러요: 현대카드 12/8~1/7 = 12월 명세서.
- 홈의 `쓴 날 기준 / 명세서 기준` 버튼과 분석 › 카드 탭에서 기준을 바꿀 수 있어요. 수입과 현금 지출은 항상 날짜 기준.
- 스키마: `db/2026-12-17-cards.sql` (Supabase에 적용 완료).
