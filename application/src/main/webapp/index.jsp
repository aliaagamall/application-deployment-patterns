
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Starry Hello</title>

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            overflow: hidden;
            font-family: Arial, sans-serif;
            color: #ffffff;
            background:
                radial-gradient(ellipse at 20% 20%, #25206b 0%, transparent 45%),
                radial-gradient(ellipse at 80% 80%, #35145c 0%, transparent 40%),
                #080d27;
        }

        .stars,
        .stars::before,
        .stars::after {
            position: fixed;
            inset: 0;
            content: "";
            pointer-events: none;
        }

        .stars {
            background-image:
                radial-gradient(2px 2px at 20px 30px, #fff, transparent),
                radial-gradient(2px 2px at 100px 150px, #c9d7ff, transparent),
                radial-gradient(1px 1px at 200px 80px, #fff, transparent),
                radial-gradient(2px 2px at 300px 250px, #b9c9ff, transparent),
                radial-gradient(1px 1px at 400px 100px, #fff, transparent);
            background-size: 450px 300px;
            animation: twinkle 5s ease-in-out infinite alternate;
        }

        .stars::before {
            background-image:
                radial-gradient(1px 1px at 50px 100px, #fff, transparent),
                radial-gradient(2px 2px at 250px 200px, #d9c5ff, transparent),
                radial-gradient(1px 1px at 350px 50px, #fff, transparent);
            background-size: 400px 250px;
            animation: twinkle 3s ease-in-out infinite alternate-reverse;
        }

        .stars::after {
            background:
                radial-gradient(ellipse at center, transparent 30%, #080d27 100%);
        }

        .container {
            position: relative;
            z-index: 1;
            width: min(90%, 650px);
            padding: 55px 35px;
            text-align: center;
            border: 1px solid rgba(180, 170, 255, 0.35);
            border-radius: 24px;
            background: rgba(255, 255, 255, 0.07);
            backdrop-filter: blur(12px);
            box-shadow: 0 0 60px rgba(105, 75, 255, 0.2);
        }

        .star-icon {
            display: inline-block;
            margin-bottom: 20px;
            font-size: 55px;
            animation: float 3s ease-in-out infinite;
        }

        h1 {
            margin-bottom: 18px;
            font-size: clamp(2rem, 7vw, 3.5rem);
            background: linear-gradient(90deg, #ffffff, #b9a7ff);
            background-clip: text;
            -webkit-background-clip: text;
            color: transparent;
        }

        .subtitle {
            margin-bottom: 35px;
            color: #c7c3e8;
            font-size: 1.1rem;
            line-height: 1.6;
        }

        button {
            padding: 15px 38px;
            border: none;
            border-radius: 30px;
            color: white;
            background: linear-gradient(100deg, #7048ff, #a04dff);
            font-size: 1rem;
            font-weight: bold;
            cursor: pointer;
            transition: transform 0.2s, box-shadow 0.2s;
        }

        button:hover {
            transform: translateY(-3px);
            box-shadow: 0 8px 25px rgba(144, 85, 255, 0.4);
        }

        button:focus-visible {
            outline: 2px solid white;
            outline-offset: 4px;
        }

        #message {
            min-height: 28px;
            margin-top: 25px;
            color: #e0d7ff;
            font-size: 1rem;
        }

        footer {
            position: fixed;
            bottom: 20px;
            z-index: 1;
            color: #aaa5d0;
            font-size: 0.85rem;
        }

        @keyframes twinkle {
            from { opacity: 0.45; }
            to { opacity: 1; }
        }

        @keyframes float {
            0%, 100% { transform: translateY(0); }
            50% { transform: translateY(-10px); }
        }

        @media (max-width: 480px) {
            .container {
                padding: 40px 22px;
            }

            .subtitle {
                font-size: 0.95rem;
            }
        }

        @media (prefers-reduced-motion: reduce) {
            *,
            *::before,
            *::after {
                animation: none !important;
                transition: none !important;
            }
        }
    </style>
</head>

<body>
    <div class="stars"></div>

    <main class="container">
        <div class="star-icon" aria-hidden="true">✦</div>

        <h1>Hello from Aliaa!</h1>

        <p class="subtitle">
            Building things, one star at a time.
        </p>

        <button type="button" onclick="sayHello()">
            Say Hello ✨
        </button>

        <p id="message" aria-live="polite">
            Welcome to Starry Hello!
        </p>
    </main>

    <footer>
        Dream · Build · Deploy
    </footer>

    <script>
        function sayHello() {
            document.getElementById("message").textContent =
                "Hello there! Keep reaching for the stars ✨";
        }
    </script>
</body>
</html>
