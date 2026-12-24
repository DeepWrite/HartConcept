---
title: 강의 일정
nav_order: 1
permalink: /
---

<div class="frontispiece">
  <img src="{{ '/assets/park.png' | relative_url }}" alt="나무 사이로 난 공원 길에 ‘NO VEHICLES IN THE PARK’라고 쓰인 표지판" width="1024" height="1536" fetchpriority="high">
  <p class="term">2026학년도 겨울계절학기 · E11.104-006</p>
  <h1>하트 『법의 개념』</h1>
  <p class="english" lang="en">H. L. A. Hart, <i>The Concept of Law</i></p>
  <p class="byline"><span>손제연 교수</span> <span>월·수·금 09:00~11:45</span> <span>14동 103호</span></p>
</div>

<div class="bulletin">
  <h2>개강 안내</h2>
  <p>12월 23일은 오리엔테이션만 진행합니다. 25일 제1장은 <a href="https://myetl.snu.ac.kr/">eTL 녹화 강의</a>로 진행하며, 28일에 이후 일정과 학술대회 날짜를 최종 협의합니다.</p>
</div>

<div class="schedule-head">
  <h2 id="schedule">수업 일정</h2>
  <p><a href="{{ '/texts/' | relative_url }}">박영사 2026년판</a> 기준 · 별도 표시가 없으면 대면 수업</p>
</div>

제5·6·7·9장 수업에는 **추가 강독**이 있습니다. 교재를 읽은 뒤 [공통 발췌본]({{ '/reading-guides/' | relative_url }}#postscript)에서 표시한 **한 쪽씩** 준비하세요.

<div class="timetable">
{% assign meeting = 0 %}
{% for day in site.data.schedule %}
  {% unless day.recess %}{% assign meeting = meeting | plus: 1 %}{% endunless %}
  <div class="lesson{% if day.recess %} recess{% endif %}">
    <div class="when"><span>{{ day.date }}</span>{% unless day.recess %}<small>{{ meeting }}회</small>{% endunless %}{% if day.pages %}<span class="mobile-pages">{{ day.pages }}쪽</span>{% endif %}</div>
    <div class="subject">
      {% if day.path %}<a href="{{ day.path | relative_url }}">{{ day.title }}</a>{% else %}{{ day.title }}{% endif %}
      <div class="question">{{ day.note }}</div>
      {% if day.chapter %}
      {% assign original = site.data.current_readings | where: 'number', day.chapter | first %}
      {% assign extra = site.data.readings | where: 'chapter', day.chapter | first %}
      {% if extra %}<div class="extra-reading"><a href="{{ day.path | relative_url }}#reading"><strong>추가 강독</strong> · {{ extra.author }} · 공통 발췌본 {{ extra.sheet }}쪽</a></div>{% endif %}
      <div class="lesson-links"><a href="{{ '/texts/' | relative_url }}#ch{{ day.chapter }}">교정표</a>{% if original %} · <a href="{{ original.url | relative_url }}">제3판 원문 보기</a>{% endif %}</div>
      {% elsif day.postscript %}
      {% assign original = site.data.current_readings | where: 'number', 11 | first %}
      <div class="lesson-links"><a href="{{ '/texts/' | relative_url }}#postscript">후기 교정표</a> · <a href="{{ '/reading-guides/' | relative_url }}#postscript">반론과의 연결</a>{% if original %} · <a href="{{ original.url | relative_url }}{% if day.title contains '제3~6절' %}#section-3{% endif %}">제3판 원문 보기</a>{% endif %}</div>
      {% endif %}
    </div>
    <div class="pages">{% if day.pages %}{{ day.pages }}쪽{% endif %}</div>
    <div class="format">{{ day.format }}</div>
  </div>
{% endfor %}
</div>

Zoom 접속 안내와 과제 제출은 [서울대학교 eTL](https://myetl.snu.ac.kr/)에서 확인합니다. 개인 예습부터 제출까지 [생성형 AI 사용은 전면 금지]({{ '/ai-policy/' | relative_url }})입니다.
