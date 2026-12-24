---
title: 장별 강독 가이드
short: 강독 가이드
nav_order: 4
permalink: /reading-guides/
---

# 장별 강독 가이드

## 제1~10장 차례

<ol class="guide-contents">
{% for lesson in site.data.schedule %}{% if lesson.chapter %}
  <li><a href="{{ lesson.path | relative_url }}">{{ lesson.title }}</a><span>{{ lesson.pages }}쪽</span></li>
{% endif %}{% endfor %}
</ol>

읽으면서 **누가 한 주장인지, 그 주장을 어떤 사례가 시험하는지, 사례에서 결론이 어디까지 따라오는지** 표시해 보세요. [번역어 채택 이유와 교정표]({{ '/texts/' | relative_url }}#policy)

## 발제할 장 고르기 {#choose}

**[제3장 · 계약과 유언, 법적 효과]({{ '/reading-guides/chapter-03-prep/' | relative_url }})**<br />
한 가지 사례를 조금씩 바꾸어 반례를 만드는 데 흥미가 있다면, 요건을 빠뜨린 유언과 금지된 행동을 나란히 놓아 보세요.

**[제4장 · 왕위 계승과 헌법]({{ '/reading-guides/chapter-04-prep/' | relative_url }})**<br />
새 왕이 처음 내린 지시를 따를 습관이 아직 없다면, 그날 만든 법은 왜 법일까요? 사고실험을 통해 권한과 복종의 관계를 검토합니다.

**[제5장 · 사회규칙과 책무]({{ '/reading-guides/chapter-05-prep/' | relative_url }})**<br />
모두가 같은 행동을 하는 것과 서로에게 그 행동을 요구하는 것은 어떻게 다를까요? 사회적 관행에서 무엇을 읽어 낼 수 있는지 따집니다.

**[제6장 · 법의 식별과 승인규칙]({{ '/reading-guides/chapter-06-prep/' | relative_url }})**<br />
두 법관이 한 규칙의 유효성을 두고 다툰다면 두 사람은 어디까지 합의하고 있을까요? 판단의 근거를 한 단계씩 거슬러 올라갑니다.

**[제7장 · 해석과 재량]({{ '/reading-guides/chapter-07-prep/' | relative_url }})**<br />
판례를 두고 여러 해석이 가능할 때 판사가 새 법을 만드는지 묻습니다. 사례를 놓고 해석을 겨뤄 보고 싶은 조에 맞습니다.

**[제8장 · 정의와 도덕]({{ '/reading-guides/chapter-08-prep/' | relative_url }})**<br />
누구에게나 똑같이 적용된 부당한 법을 놓고 ‘공정하다’는 말이 어떤 평가인지 따집니다. 제9장에 앞서 평가 기준부터 구별합니다.

**[제9장 · 악법과 복종]({{ '/reading-guides/chapter-09-prep/' | relative_url }})**<br />
부정의한 법을 법으로 인정할 때 그 법에 따를 이유까지 인정하게 될까요? 서로 다른 입장이 가져올 실천적 결과를 비교합니다.

**[제10장 · 국제법]({{ '/reading-guides/chapter-10-prep/' | relative_url }})**<br />
국가 안에서 찾은 법의 특징을 국가 사이에도 요구해야 할까요? 제1장에 등장했던 경계 사례로 돌아가 앞선 설명의 범위를 시험합니다.

[조별 발표 준비와 구성 예시]({{ '/discussion/#template' | relative_url }})

## 반론에서 후기로 {#postscript}

제5·6·7·9장에서는 **하트 본문을 먼저 읽고, 공통 발췌본에서 한 쪽씩** 더 읽습니다. 조별로 별도의 문헌 발제를 준비할 필요는 없습니다. 하트의 어느 문장이 비판을 받는지 표시해 두세요.

{% for work in site.data.readings %}
{% assign lesson = site.data.schedule | where: 'chapter', work.chapter | first %}
<p class="reading-entry"><a href="{{ lesson.path | relative_url }}#reading"><strong>{{ lesson.date }} · 제{{ work.chapter }}장 · {{ work.focus }}</strong></a><br>{{ work.author }}, “{{ work.title }}” · 공통 발췌본 {{ work.sheet }}쪽 · 후기 {{ work.postscript }}</p>
{% endfor %}

**314~315쪽과 335~336쪽**은 제9장과 함께 읽으세요. 법관들이 어떤 규준을 쓰는지는 사실의 문제입니다. 그 규준을 적용할 때도 사실만 확인하면 될까요? [사회적 원천을 참조하는 것과 도덕을 참조하지 않는 것]({{ '/texts/' | relative_url }}#reference)을 하트가 어떤 조건에서 연결하는지 보세요.

**321쪽**은 제5장의 교회로 돌아갑니다. 관행이 규칙을 성립시키는 것과 그 규칙을 따를 이유를 보태는 것은 어떻게 다른가요?

**325~326쪽**에서는 제6장의 상속 사건을 떠올리세요. 이번 사건에서 밀려난 원리와 규칙이 다른 사건에서 다시 쓰일 수 있는지, 드워킨과 하트의 답을 나란히 적어 보세요. [후기 교정표]({{ '/texts/' | relative_url }}#postscript)

**원문 번역**은 겨울 006강좌 [eTL](https://myetl.snu.ac.kr/) 공통 발췌본에 있습니다. 이곳의 문헌 소개와 질문은 **담당교수 해설**입니다. 교재 쪽수는 박영사판, 문헌별 서지의 발췌 범위는 해당 영문판 기준입니다.
