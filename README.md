# JJ 가계부

콜린스와 조안이 함께 쓰는 가계부. 한 장짜리 `index.html` + Supabase(이메일 로그인, `entries`·`members` 테이블, RLS로 멤버만 접근).

- 멤버 추가: Supabase SQL에서 `insert into members(email,name) values ('이메일','이름');`
- 배포: GitHub Pages (main 브랜치 루트)
