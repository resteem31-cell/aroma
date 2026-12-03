# 오늘의 만남 성장노트

매일 만난 사람과 활동 점수를 기록하는 개인 업무일지. 이메일로 회원가입하면 각자 자기 기록만 보입니다.

- 주소: https://resteem31-cell.github.io/aroma/growth/
- 점수: 후속 미팅 5 · 신규 미팅 4 · 소개받기 3 · 팀원 미팅 2 · 전화통화 1
- 탭: 오늘(기록·일정·돌아보기·결과 카드) / 주간(지난 주 넘겨 보기, 최근 8주) / 월간(지난 달 넘겨 보기, 최근 6개월) / 명단 / 설정
- 주간 목표 기본 50점 (각자 설정에서 변경)

## 로그인·저장 (Supabase)
GitHub Pages는 화면만 보여 주므로, 회원가입과 기록 저장은 무료 Supabase 프로젝트가 맡습니다.

1. supabase.com 에서 New project (Region: Northeast Asia (Seoul)).
2. SQL Editor 에 `schema.sql` 전체를 붙여 넣고 Run. 각자 자기 기록만 읽고 쓰는 보안 규칙이 함께 걸립니다.
3. Authentication → Sign In / Providers → Email 에서 **Confirm email** 끄기 (무료 메일 발송 한도 때문에 가입이 막히지 않도록).
4. Project Settings → API Keys 에서 Project URL 과 **Publishable key**(sb_publishable_…, 또는 Legacy 탭의 anon public 키)를 복사.
5. `index.html` 맨 위 `SB_URL`, `SB_KEY` 두 줄에 넣고 커밋.

secret / service_role 키는 절대 넣지 마세요. 공개용 키는 보안 규칙(RLS) 때문에 공개되어도 안전합니다.

`supabase.js` 는 @supabase/supabase-js 2.119.2 브라우저용 파일입니다.
