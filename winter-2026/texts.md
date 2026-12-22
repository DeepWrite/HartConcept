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
| subject | 피치자 | 수범자 |
| legal validity | 법적 효력 | 법적 유효성 |
| internal statement | 내적 진술 | 내부 진술 |
| external statement | 외적 진술 | 외부 진술 |
| open texture | 성긴 짜임새 | 개방적 직조, 열린 구조 |
| principle | 원리 | 원칙 |

**제2장**에서 이전 강의의 ‘위협으로 뒷받침된 명령’은 이번 교재의 ‘위협에 의해 뒷받침된 지시’에 해당합니다. 같은 ‘명령’이라는 말만 따라가면 하트가 대비하는 두 표현이 뒤바뀝니다.

**제3장**에서 ‘의무’와 ‘책무’가 나란히 나온다는 사실만으로 서로 다른 두 종류의 규칙을 상정하지 마세요. 이 대목에서 하트가 무엇과 무엇을 대조하는지 사례에서 확인하세요.

**제5장**에서 책무를 진다는 말과 의무를 부과하는 규칙이라는 표현을 각각 찾아보세요. **제6·7장**의 드워킨 발췌에서 ‘원칙’은 교재 후기의 ‘원리’와 같은 영어 표현을 옮긴 말입니다. 판본에 따른 용어 차이는 그 자체로 교정할 오류가 아닙니다.

## 박영사판 강독 교정표 {#corrections}

**담당교수의 수업용 독해 제안으로, 출판사나 역자의 공식 정오표가 아닙니다.** 왼쪽 쪽수는 박영사판, 영문 표현 옆 쪽수는 원서 제3판입니다. ‘교정 제안’은 교재 표현과 제안 문구를 화살표로 연결합니다. ‘독해 주의’는 문구를 고치지 않고 문맥에서 확인할 질문을 덧붙입니다.

<nav class="chapter-index" aria-label="교정표 차례">
{% for chapter in site.data.corrections %}<a href="#ch{{ chapter.number }}">제{{ chapter.number }}장</a>{% endfor %}
</nav>

{% for chapter in site.data.corrections %}
<section class="corrections" aria-labelledby="ch{{ chapter.number }}">
<h3 id="ch{{ chapter.number }}">제{{ chapter.number }}장 {{ chapter.title }}</h3>
{% for item in chapter.items %}
<div class="correction">
  <div class="folio"><strong>{{ item.page }}쪽</strong><small>{{ item.kind | default: "교정 제안" }}</small></div>
  <div>
    <div class="change"><span class="before">{{ item.print }}</span> {% if item.kind %}·{% else %}→{% endif %} <strong>{{ item.read }}</strong></div>
    <div class="source-phrase"><i lang="en">{{ item.source }}</i> · 원서 {{ item.original }}쪽</div>
    <p>{{ item.why }}</p>
  </div>
</div>
{% endfor %}
{% assign lesson = site.data.schedule | where: 'chapter', chapter.number | first %}
<a class="return" href="{{ lesson.path | relative_url }}">제{{ chapter.number }}장 강독 가이드</a> · <a class="return" href="#corrections">교정표 차례</a>
</section>
{% endfor %}
