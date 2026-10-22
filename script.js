const listings = [
  { id: 1, title: "The Cedar House", type: "PG", audience: "girls", area: "Vesu, Surat", rent: 8500, room: "Twin sharing", info: "Meals included", image: "https://images.unsplash.com/photo-1600607687939-ce8a6c25118c?auto=format&fit=crop&w=800&q=85", description: "A warm, thoughtfully managed space with airy rooms, daily meals and a quiet study corner." },
  { id: 2, title: "Saanvi Residency", type: "Flat", audience: "all", area: "City Light, Surat", rent: 18000, room: "2 BHK", info: "Semi-furnished", image: "https://images.unsplash.com/photo-1600210492486-724fe5c67fb0?auto=format&fit=crop&w=800&q=85", description: "A calm two-bedroom flat close to everyday essentials, with plenty of natural light and a balcony." },
  { id: 3, title: "Olive Nest PG", type: "PG", audience: "boys", area: "Adajan, Surat", rent: 7200, room: "Triple sharing", info: "Wi-Fi & laundry", image: "https://images.unsplash.com/photo-1600607687920-4e2a09cf159d?auto=format&fit=crop&w=800&q=85", description: "An easygoing shared home with practical amenities, friendly common areas and flexible move-in dates." },
  { id: 4, title: "Terrace View Studio", type: "Flat", audience: "all", area: "Piplod, Surat", rent: 14000, room: "Studio", info: "Fully furnished", image: "https://images.unsplash.com/photo-1600585152915-d208bec867a1?auto=format&fit=crop&w=800&q=85", description: "A compact furnished studio for independent living, complete with a bright terrace-facing corner." },
  { id: 5, title: "The Haven PG", type: "PG", audience: "girls", area: "Athwa, Surat", rent: 9500, room: "Single sharing", info: "Near university", image: "https://images.unsplash.com/photo-1600566753190-17f0baa2a6c3?auto=format&fit=crop&w=800&q=85", description: "A peaceful women-only PG designed around safety, comfort and a welcoming community." },
  { id: 6, title: "Maple Heights", type: "Flat", audience: "all", area: "Althan, Surat", rent: 19500, room: "2 BHK", info: "Parking included", image: "https://images.unsplash.com/photo-1600573472592-401b489a3cdc?auto=format&fit=crop&w=800&q=85", description: "A modern, spacious flat with a flexible layout and convenient access to the city." }
];

const grid = document.querySelector('#listingGrid');
const note = document.querySelector('#resultsNote');
let currentFilter = 'all';

function card(item) {
  return `<article class="listing-card">
    <div class="listing-image-wrap"><img class="listing-image" src="${item.image}" alt="${item.title}" /><span class="tag">${item.type}</span><button class="heart" aria-label="Save ${item.title}" data-heart="${item.id}">♡</button></div>
    <div class="listing-body"><div class="listing-topline"><h3 class="listing-title">${item.title}</h3><div class="rent">₹${item.rent.toLocaleString('en-IN')} <span>/ mo</span></div></div>
    <p class="listing-location">⌖ ${item.area}</p><div class="listing-meta"><span>${item.room}</span><span>${item.info}</span></div><button class="details-button" data-details="${item.id}">View details →</button></div>
  </article>`;
}
function render(items = listings) {
  grid.innerHTML = items.map(card).join('') || '<p class="empty-state">No stays match that search just yet. Try widening your filters.</p>';
}
function applyFilters() {
  const location = document.querySelector('#locationInput').value.trim().toLowerCase();
  const type = document.querySelector('#typeSelect').value;
  const budget = document.querySelector('#budgetSelect').value;
  const filtered = listings.filter(item => (currentFilter === 'all' || item.type === currentFilter || item.audience === currentFilter) && (!location || `${item.area} ${item.title}`.toLowerCase().includes(location)) && (type === 'all' || item.type === type) && (budget === 'all' || item.rent <= Number(budget)));
  note.textContent = filtered.length ? `${filtered.length} stay${filtered.length === 1 ? '' : 's'} found for you` : 'No stays found — try a different search';
  render(filtered);
  document.querySelector('#listings').scrollIntoView({ behavior: 'smooth', block: 'start' });
}

render();
document.querySelector('#searchForm').addEventListener('submit', event => { event.preventDefault(); currentFilter = 'all'; document.querySelectorAll('.filter').forEach(button => button.classList.toggle('active', button.dataset.filter === 'all')); applyFilters(); });
document.querySelectorAll('.filter').forEach(button => button.addEventListener('click', () => { currentFilter = button.dataset.filter; document.querySelectorAll('.filter').forEach(item => item.classList.toggle('active', item === button)); applyFilters(); }));
document.querySelector('#viewAllBtn').addEventListener('click', () => { currentFilter = 'all'; document.querySelector('#locationInput').value = ''; document.querySelector('#typeSelect').value = 'all'; document.querySelector('#budgetSelect').value = 'all'; document.querySelectorAll('.filter').forEach(button => button.classList.toggle('active', button.dataset.filter === 'all')); note.textContent = 'Showing all available stays'; render(); });

const propertyDialog = document.querySelector('#propertyDialog');
grid.addEventListener('click', event => {
  const heart = event.target.closest('[data-heart]');
  if (heart) { heart.classList.toggle('liked'); heart.textContent = heart.classList.contains('liked') ? '♥' : '♡'; return; }
  const trigger = event.target.closest('[data-details]');
  if (!trigger) return;
  const item = listings.find(listing => listing.id === Number(trigger.dataset.details));
  document.querySelector('#dialogContent').innerHTML = `<img class="dialog-image" src="${item.image}" alt="${item.title}" /><div class="dialog-copy"><p class="eyebrow">${item.type} · ${item.room}</p><h2>${item.title}</h2><p class="dialog-location">⌖ ${item.area} &nbsp; · &nbsp; ₹${item.rent.toLocaleString('en-IN')} / month</p><div class="dialog-facts"><span>${item.info}</span><span>Available now</span><span>Inquiry supported</span></div><p>${item.description}</p><button class="button inquiry-button">Send an inquiry</button></div>`;
  propertyDialog.showModal();
});

const messageDialog = document.querySelector('#messageDialog');
function showMessage(title, body) { document.querySelector('#messageTitle').textContent = title; document.querySelector('#messageBody').textContent = body; messageDialog.showModal(); }
document.querySelector('#loginBtn').addEventListener('click', () => showMessage('Welcome back', 'Account access will let you save favourites and manage your inquiries.'));
document.querySelector('#listBtn').addEventListener('click', () => showMessage('List with RentEase', 'Create a clear listing and reach renters who are ready to move.'));
document.querySelector('#ownerCta').addEventListener('click', () => showMessage('Your next renter could be here', 'Start your property listing with RentEase today.'));
document.addEventListener('click', event => { if (event.target.closest('.close-dialog')) event.target.closest('dialog').close(); if (event.target.closest('.close-message')) messageDialog.close(); if (event.target.closest('.inquiry-button')) { propertyDialog.close(); showMessage('Inquiry ready to send', 'Sign in to ask the owner about availability, visits and move-in dates.'); } });
