// const pRef = document.getElementsByTagName("p");
// document.getElementById("#firstptag");

// const pRef = document.querySelector("#firstptag");
// console.log(pRef.textContent);

// pRef.textContent = "Dadhaniya";
// console.log(pRef.textContent);


// const bodyRef = document.querySelector("body");
// html = '<p>TSSp>';
// bodyRef.appendChild(html);

// bodyRef.innerHTML(html);

// const pElement = document.createElement("p");
// pElement.textContent = "Keka";
// bodyRef.appendChild(pElement);

// const players = ["Virat", "Rohit", "Dhoni"];
// const ulRef = document.querySelector("ul");
// html = 

const inputRef=document.querySelector("#inputref");
const btnRef= document.querySelector("#btnref");
const pRef=document.querySelector("#p");


btnRef.addEventListener("click", function() {
    pRef.textContent = inputRef.value;
});


