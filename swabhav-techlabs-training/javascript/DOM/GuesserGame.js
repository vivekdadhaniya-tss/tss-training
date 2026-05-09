let totalBoxes 

do {
    totalBoxes = Number(prompt("How many boxes do you want? (Enter a number between 1 and 100)"));
} while (isNaN(totalBoxes) || totalBoxes < 1 || totalBoxes > 100);

let randomNumber = Math.floor(Math.random() * totalBoxes) + 1;

// let maxTries = Math.ceil(totalBoxes / 2);
// let maxTries = Math.round(Math.log2(totalBoxes));
let maxTries = Math.round(Math.log2(totalBoxes));
let triesLeft = maxTries;
let gameOver = false;

let container = document.getElementById("container");
let info = document.getElementById("info");

info.innerText = "Tries left: " + triesLeft;

for (let i = 1; i <= totalBoxes; i++) {
    let box = document.createElement("div");
    box.className = "box";
    box.id = "box" + i;
    box.innerText = i;

    box.onclick = function () {
        if (gameOver) return;

        triesLeft--;

        if (i === randomNumber) {
            box.style.backgroundColor = "green";
            info.innerText = "You won!";
            gameOver = true;
        }
        else if (i < randomNumber) {
            box.style.backgroundColor = "yellow";
            info.innerText = "Too low! Tries left: " + triesLeft;
        }
        else {
            box.style.backgroundColor = "red";
            info.innerText = "Too high! Tries left: " + triesLeft;
        }

        // If no tries left
        if (triesLeft === 0 && !gameOver) {
            info.innerText = "Game Over! Number was " + randomNumber;
            gameOver = true;
        }
    };

    container.appendChild(box);
}