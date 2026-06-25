/* Prototype interactivity — chỉ phục vụ DEMO tĩnh (mở modal, format tiền, toast).
   apps/web thật sẽ thay bằng React state + gọi REST API. */

// Mở / đóng modal theo data-attribute
function openModal(id) {
  const el = document.getElementById(id);
  if (el) el.style.display = "grid";
}
function closeModal(id) {
  const el = document.getElementById(id);
  if (el) el.style.display = "none";
}
document.addEventListener("click", (e) => {
  const opener = e.target.closest("[data-open]");
  if (opener) { openModal(opener.getAttribute("data-open")); }
  const closer = e.target.closest("[data-close]");
  if (closer) { closeModal(closer.getAttribute("data-close")); }
  // click nền overlay để đóng
  if (e.target.classList && e.target.classList.contains("modal-overlay")) {
    e.target.style.display = "none";
  }
});
document.addEventListener("keydown", (e) => {
  if (e.key === "Escape") document.querySelectorAll(".modal-overlay").forEach((m) => (m.style.display = "none"));
});

// Format VND: 12000000 -> "12.000.000 ₫"
function formatVND(n) {
  return new Intl.NumberFormat("vi-VN").format(n) + " ₫";
}
window.formatVND = formatVND;

// Toast nhẹ
function toast(msg, type = "success") {
  const t = document.createElement("div");
  t.textContent = msg;
  t.style.cssText =
    "position:fixed;right:24px;bottom:24px;z-index:99;padding:12px 16px;border-radius:12px;" +
    "font-weight:600;font-size:14px;box-shadow:0 12px 30px rgba(28,35,51,.2);" +
    (type === "error" ? "background:#fdecef;color:#a01d31;" : "background:#e6f7f0;color:#08603f;");
  document.body.appendChild(t);
  setTimeout(() => { t.style.transition = "opacity .3s"; t.style.opacity = "0"; }, 1800);
  setTimeout(() => t.remove(), 2200);
}
window.toast = toast;
