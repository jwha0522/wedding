# 박정우 ❤️ 장현아 모바일 청첩장

## 폴더 구성
```
index.html      청첩장 페이지 (이 파일 하나로 동작)
supabase.sql    DB 테이블 + RLS + 실시간 설정
images/         사진 넣는 곳
```

## 사진 넣기 (images 폴더, 파일 이름 그대로)
| 파일 | 위치 |
|---|---|
| hero.jpg | 첫 화면 커버 (이미 들어 있음) |
| gallery1.jpg ~ gallery4.jpg … | 갤러리, 세로 2:3. 화면엔 2×2로 4장, 나머지는 +more에서 (스크립트의 GALLERY에 추가) |
| polaroid1.jpg ~ polaroid4.jpg | 초대장 아래 폴라로이드 4장 (가로 사진, 약 3:2) |
| note-paper.webp | 예식 정보 종이 배경 (이미 들어 있음) |
| polaroid-frame.png | 폴라로이드 틀 (이미 들어 있음, 지우지 마세요) |

## 채워야 할 내용 (index.html)
- `ACCOUNTS` : 은행명, 계좌번호

## DB 연결 (RSVP)
1. Supabase(또는 Lovable Cloud) 프로젝트에서 SQL Editor 열고 `supabase.sql` 실행
2. Project Settings > API 의 Project URL, anon public key 를
   `CONFIG.SUPABASE_URL`, `CONFIG.SUPABASE_ANON_KEY` 에 입력
3. 응답 확인: 대시보드 Table Editor > rsvp_submissions

키를 비워두면 해당 브라우저에만 저장되는 미리보기 모드로 동작합니다.

## 배포
폴더째 Netlify Drop(app.netlify.com/drop), Vercel, GitHub Pages 중 아무 곳에 올리면 됩니다.

## 배경음악
`audio/bgm.mp3`를 다른 MP3로 바꾸면 그 노래가 나옵니다. 지금 파일은 이 청첩장용으로 새로 만든 오르골 왈츠라 저작권 걱정이 없어요.
