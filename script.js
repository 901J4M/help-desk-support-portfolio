const searchInput = document.getElementById("ticket-search");
const categoryFilter = document.getElementById("ticket-category-filter");
const resultsCount = document.getElementById("ticket-results");

const ticketCards = document.querySelectorAll("#tickets .ticket-card");

const ticketGrid = document.querySelector("#tickets .ticket-grid");

const noResults = document.createElement("p");
noResults.textContent = "No tickets found. Try another search.";
noResults.className = "no-results";
noResults.style.display = "none";

ticketGrid.appendChild(noResults);

function filterTickets() {
  const searchValue = searchInput.value.toLowerCase().trim();
  const selectedCategory = categoryFilter.value.toLowerCase();

  let visibleTickets = 0;

  ticketCards.forEach((ticket) => {
    const ticketText = ticket.textContent.toLowerCase();

    const category = ticket
      .querySelector(".ticket-category")
      .textContent.toLowerCase()
      .trim();

    const matchesSearch = ticketText.includes(searchValue);

    const matchesCategory =
      selectedCategory === "all" || category === selectedCategory;

    if (matchesSearch && matchesCategory) {
      ticket.style.display = "";
      visibleTickets++;
    } else {
      ticket.style.display = "none";
    }
  });
  noResults.style.display = visibleTickets === 0 ? "block" : "none";
  resultsCount.textContent = `Showing ${visibleTickets} of ${ticketCards.length} tickets`;
}

searchInput.addEventListener("input", filterTickets);
categoryFilter.addEventListener("change", filterTickets);

filterTickets();
