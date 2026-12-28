const $ = (id) => document.getElementById(id);

function compute() {
  const gpm = Math.max(1, Math.min(120, Number($("gpm").value) || 15));
  const lift = Math.max(1, Math.min(40, Number($("lift").value) || 8));
  const horiz = Math.max(0, Math.min(200, Number($("horiz").value) || 0));
  const elbows = Math.max(0, Math.min(12, Math.round(Number($("elbows").value) || 0)));
  const ah = Math.max(20, Math.min(400, Number($("ah").value) || 100));

  const tdh = Number((lift + horiz / 10 + elbows).toFixed(1));
  const reqGph = Math.ceil(gpm * 60 * 1.25);
  const hp = reqGph <= 2200 && tdh <= 12 ? "1/3 HP Cast-Iron Submersible"
    : reqGph <= 3400 && tdh <= 16 ? "1/2 HP Cast-Iron Submersible"
    : reqGph <= 4800 && tdh <= 20 ? "3/4 HP Heavy-Duty Submersible"
    : "1 HP High-Head / Dual-Pump System";
  const runtime = Number(((ah * 0.5) / (10.5 * 0.35)).toFixed(1));

  $("oHp").textContent = hp;
  $("oGph").textContent = reqGph.toLocaleString() + " GPH";
  $("oTdh").textContent = tdh + " ft TDH";
  $("oRun").textContent = "~" + runtime + " hrs";

  const notes = [
    `Match a pump curve delivering >= ${reqGph.toLocaleString()} GPH at ${tdh} ft head.`,
    "Install a silent check valve above the basin to prevent short-cycling.",
    `12V ${ah}Ah deep-cycle battery yields ~${runtime} hrs intermittent storm runtime (50% DoD).`
  ];
  const noteList = $("oNotes");
  noteList.replaceChildren(...notes.map((n) => {
    const li = document.createElement("li");
    li.textContent = n;
    return li;
  }));
  return `Sump Pump Sizing: ${reqGph} GPH @ ${tdh} ft TDH | ${hp} | 12V ${ah}Ah Backup: ~${runtime} hrs`;
}

document.querySelectorAll("input").forEach((el) => el.addEventListener("input", compute));
document.querySelectorAll(".presets button").forEach((b) => b.addEventListener("click", () => {
  const [g, l, h, e, a] = b.dataset.p.split(",");
  $("gpm").value = g; $("lift").value = l; $("horiz").value = h; $("elbows").value = e; $("ah").value = a;
  compute();
}));
$("copyBtn").addEventListener("click", async () => {
  try { await navigator.clipboard.writeText(compute()); $("copyBtn").textContent = "Copied!"; setTimeout(() => ($("copyBtn").textContent = "Copy Sizing Summary"), 1500); } catch {}
});
compute();
