const search = document.querySelector("#search");
const type = document.querySelector("#type");
const cards = [...document.querySelectorAll(".institute-card")];
function filterInstitutes(){
  const q = search.value.trim().toLowerCase();
  cards.forEach(card => {
    const matchesText = card.innerText.toLowerCase().includes(q);
    const matchesType = type.value === "all" || card.innerText.includes(type.value.toUpperCase());
    card.hidden = !(matchesText && matchesType);
  });
}
search.addEventListener("input", filterInstitutes);
type.addEventListener("change", filterInstitutes);
