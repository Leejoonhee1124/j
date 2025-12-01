<!DOCTYPE html>
<html lang="ko">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>중1 기준 시험지 30문제</title>
<style>
body { font-family: Arial, sans-serif; margin: 20px; background: #f5f5f5; }
h1 { text-align: center; margin-bottom: 30px; }
.question { margin-bottom: 20px; padding: 15px; background: #fff; border-radius: 8px; box-shadow: 0 2px 5px rgba(0,0,0,0.1); }
.options { margin-left: 20px; }
input[type="text"] { width: 60%; padding: 5px; font-size: 16px; }
button { padding: 10px 20px; font-size: 16px; margin-top: 10px; cursor: pointer; display: block; margin-left: auto; margin-right: auto; }
.result { font-size: 20px; font-weight: bold; margin-top: 30px; text-align: center; color: #333; }
</style>
</head>
<body>
<h1>중1 기준 시험지 (30문제)</h1>
<form id="examForm">

<!-- 문제 1~30 예시 -->
<div class="question">
<p>1. 「너를 위한 B컷」에서 주인공이 가장 중요하게 생각하는 것은?</p>
<div class="options">
<label><input type="radio" name="q1" value="가족"> 가족</label><br>
<label><input type="radio" name="q1" value="친구"> 친구</label><br>
<label><input type="radio" name="q1" value="꿈"> 꿈</label><br>
<label><input type="radio" name="q1" value="학교"> 학교</label><br>
<label><input type="radio" name="q1" value="취미"> 취미</label>
</div>
</div>

<div class="question">
<p>2. 「회색인간」에서 등장인물들이 느낀 주요 감정은 무엇인가요?</p>
<div class="options">
<label><input type="radio" name="q2" value="슬픔"> 슬픔</label><br>
<label><input type="radio" name="q2" value="분노"> 분노</label><br>
<label><input type="radio" name="q2" value="두려움"> 두려움</label><br>
<label><input type="radio" name="q2" value="기쁨"> 기쁨</label><br>
<label><input type="radio" name="q2" value="놀람"> 놀람</label>
</div>
</div>

<div class="question">
<p>3. 「너 혹시 우리말 아니?」에서 ‘우리말’의 의미를 한 문장으로 쓰세요.</p>
<input type="text" name="q3">
</div>

<!-- 문제 4~30번도 같은 방식으로 작성 -->
<!-- 객관식은 5지선다, 단답형은 input text -->

<button type="button" onclick="checkAnswers()">제출</button>
</form>

<div class="result" id="result"></div>

<script>
function checkAnswers() {
    const answers = {
        q1: "꿈",
        q2: "두려움",
        q3: "자국어" 
        // q4~q30 정답 추가 가능
    };
    let score = 0;
    let total = Object.keys(answers).length;

    for (let q in answers) {
        const elements = document.getElementsByName(q);
        if (!elements) continue;

        if (elements[0].type === "text") {
            if (elements[0].value.trim() === answers[q]) score++;
        } else if (elements[0].type === "radio") {
            for (let el of elements) {
                if (el.checked && el.value === answers[q]) score++;
            }
        }
    }

    document.getElementById("result").innerText = `점수: ${score} / ${total}`;
}
</script>
</body>
</html>
