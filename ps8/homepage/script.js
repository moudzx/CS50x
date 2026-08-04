let helloButton = document.querySelector("#helloButton");

if (helloButton) {
helloButton.onclick = function() {
alert("Hello world!");
};
}

let movieButton = document.querySelector("#movieButton");

if (movieButton) {
movieButton.onclick = function() {
document.querySelector("#movieText").innerHTML =
"The Dude abides.";
};
}
