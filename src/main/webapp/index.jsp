
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>MC DEVOPS - Snowfall</title>

<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    height: 100vh;
    display: flex;
    justify-content: center;
    align-items: center;
    overflow: hidden;
    background: radial-gradient(
        circle at center,
        #173b63,
        #07182e 60%,
        #000814 100%
    );
}

/* Snowfall background */
.snow {
    position: absolute;
    inset: 0;
    pointer-events: none;
    overflow: hidden;
    z-index: 1;
}

.snowflake {
    position: absolute;
    top: -20px;
    color: white;
    user-select: none;
    animation: snowfall linear infinite;
    text-shadow: 0 0 10px #fff,
                 0 0 20px #add8e6;
}

@keyframes snowfall {
    0% {
        transform: translateY(-10vh) translateX(0);
        opacity: 0;
    }
    10% {
        opacity: 1;
    }
    100% {
        transform: translateY(110vh) translateX(80px);
        opacity: 0.3;
    }
}

/* DEVOPS heading */
h1 {
    position: relative;
    z-index: 2;
    font-family: Arial, sans-serif;
    font-size: clamp(55px, 12vw, 130px);
    font-weight: 900;
    letter-spacing: 12px;
    text-transform: uppercase;

    background: linear-gradient(
        180deg,
        #ffffff,
        #bdeaff,
        #69caff,
        #2476b9
    );

    -webkit-background-clip: text;
    -webkit-text-fill-color: transparent;

    filter: drop-shadow(0 0 15px #75d5ff)
            drop-shadow(0 0 35px #168cff);

    animation: snowGlow 2s infinite alternate;
}

@keyframes snowGlow {
    from {
        filter: drop-shadow(0 0 10px #75d5ff);
    }
    to {
        filter: drop-shadow(0 0 30px #ffffff)
                drop-shadow(0 0 60px #168cff);
    }
}

.subtitle {
    position: absolute;
    top: 62%;
    z-index: 2;
    color: #c8eeff;
    font-family: Arial, sans-serif;
    letter-spacing: 6px;
    font-size: 14px;
    text-align: center;
}

/* Responsive subtitle */
@media(max-width: 600px) {
    .subtitle {
        font-size: 10px;
        letter-spacing: 3px;
        width: 100%;
    }

    h1 {
        letter-spacing: 5px;
    }
}
</style>
</head>

<body>

<div class="snow" id="snow"></div>

<h1>MC DEVOPS</h1>

<div class="subtitle">
    AUTOMATE • DEPLOY • INNOVATE DevOps
</div>

<script>
const snowContainer = document.getElementById("snow");

const snowflakes = 100;

for (let i = 0; i < snowflakes; i++) {

    const snowflake = document.createElement("div");

    snowflake.className = "snowflake";
    snowflake.innerHTML = "❄";

    snowflake.style.left = Math.random() * 100 + "vw";

    snowflake.style.fontSize =
        (Math.random() * 15 + 8) + "px";

    snowflake.style.animationDuration =
        (Math.random() * 8 + 5) + "s";

    snowflake.style.animationDelay =
        (Math.random() * 10) + "s";

    snowflake.style.opacity =
        Math.random();

    snowContainer.appendChild(snowflake);
}
</script>

</body>
</html>
