// IHT Stranger front-end preview. Live chat requires a Supabase project,
// database tables, Row Level Security policies, and verified student accounts.
const roomInfo = {
  global: ["All IHT Students", "A shared space for students across Bangladesh"],
  kashiani: ["IHT Kashiani", "Institute-wise student room"],
  dhaka: ["IHT Dhaka", "Institute-wise student room"],
  rajshahi: ["IHT Rajshahi", "Institute-wise student room"]
};
document.querySelectorAll(".room").forEach(button => {
  button.addEventListener("click", () => {
    document.querySelectorAll(".room").forEach(item => item.classList.remove("active"));
    button.classList.add("active");
    const [title, subtitle] = roomInfo[button.dataset.room] || roomInfo.global;
    document.getElementById("roomTitle").textContent = title;
    document.getElementById("roomSubtitle").textContent = subtitle;
  });
});
// Messaging stays disabled until authentication and database security are configured.
