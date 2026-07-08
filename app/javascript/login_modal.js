document.addEventListener("turbo:load", function() {
  const modalEl = document.getElementById('loginModal');
  if (modalEl) {
    const modal = new bootstrap.Modal(modalEl);
    modal.show();
  }
});