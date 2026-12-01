-- 애드센스 "가치가 별로 없는 콘텐츠" 대응으로 글 43편을 초안으로 내렸다(Supabase에 적용한 기록).
-- 원래 발행일은 blog_posts_unpublished에 남겨 두었다. 다시 발행하려면:
--   update blog_posts b set published_at = u.published_at from blog_posts_unpublished u where u.slug = b.slug and u.slug = '<주소>';
create table if not exists public.blog_posts_unpublished (
  slug text primary key,
  published_at timestamptz not null,
  unpublished_at timestamptz not null default now(),
  reason text not null default ''
);
alter table public.blog_posts_unpublished enable row level security;
revoke all on public.blog_posts_unpublished from anon, authenticated;
-- 내린 글: 헛소리 2, 기초 정리 8(CNN, TypeScript 기본, 스코프, Axios/Fetch, 커밋 메시지, Tailwind 1~3),
-- 철학 에세이 7, Claude 스킬 실전 10, Meta Astryx 가이드 10, 개발 철학 6.
