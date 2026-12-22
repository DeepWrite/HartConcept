---
title: 교재와 독해 보충
short: 교재와 교정표
nav_order: 3
permalink: /texts/
---

# 교재와 독해 보충

허버트 하트, 『법의 개념』, 조홍식·송성국 옮김, 박영사, 2026(원서 제3판).

강의 일정과 가이드의 쪽수는 이 책을 기준으로 합니다. 이전 강의 영상이나 필기를 참고할 때는 쪽수 대신 **장·절과 영어 표현**을 맞춰 보세요.

## 용어 대조 {#terms}

| 영어 | 이번 학기 박영사판 | 여름 강의 자료 |
|:---|:---|:---|
| command | 명령 | 사령 |
| order | 지시 | 명령 |
| duty | 의무 | 책무 |
| obligation | 책무 | 의무 |

**제2장**에서 이전 강의의 ‘위협으로 뒷받침된 명령’은 이번 교재의 ‘위협에 의해 뒷받침된 지시’에 해당합니다. 같은 ‘명령’이라는 말만 따라가면 하트가 대비하는 두 표현이 뒤바뀝니다.

**제3장**에서 ‘의무’와 ‘책무’가 나란히 나온다는 사실만으로 서로 다른 두 종류의 규칙을 상정하지 마세요. 이 대목에서 하트가 무엇과 무엇을 대조하는지 사례에서 확인하세요.

## 박영사판 강독 교정표 {#corrections}

**담당교수의 수업용 독해 제안으로, 출판사나 역자의 공식 정오표가 아닙니다.** 논증을 따라가는 데 영향을 주는 대목을 골랐습니다. 왼쪽 쪽수는 박영사판, 영문 표현 옆 쪽수는 원서 제3판입니다. 화살표 앞은 교재 표현이고, 뒤는 수업에서 제안하는 표현입니다.

[제1장](#ch1) · [제2장](#ch2) · [제3장](#ch3)

{% for chapter in site.data.corrections %}
<section class="corrections" aria-labelledby="ch{{ chapter.number }}">
<h3 id="ch{{ chapter.number }}">제{{ chapter.number }}장 {{ chapter.title }}</h3>
{% for item in chapter.items %}
<div class="correction">
  <strong class="folio">{{ item.page }}쪽</strong>
  <div>
    <div class="change"><span class="before">{{ item.print }}</span> → <strong>{{ item.read }}</strong></div>
    <div class="source-phrase"><i lang="en">{{ item.source }}</i> · 원서 {{ item.original }}쪽</div>
    <p>{{ item.why }}</p>
  </div>
</div>
{% endfor %}
<a class="return" href="{{ '/reading-guides/chapter-0' | append: chapter.number | append: '-prep/' | relative_url }}">제{{ chapter.number }}장 강독 가이드</a>
</section>
{% endfor %}
