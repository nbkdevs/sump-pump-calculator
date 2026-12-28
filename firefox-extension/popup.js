function calcSumpPump({ inflowGpm, verticalLiftFt, horizontalRunFt, elbows, batteryAh }) {
  const frictionHeadFt = (horizontalRunFt / 10) * 0.4 + elbows * 0.5;
  const totalHeadFt = Number((verticalLiftFt + frictionHeadFt).toFixed(1));
  const requiredGph = Math.ceil(inflowGpm * 60 * 1.25);
  let hp = "1/3 HP submersible", ratedGph = 2600;
  if (requiredGph > 3800 || totalHeadFt > 16) { hp = "3/4 HP or 1 HP cast-iron submersible"; ratedGph = 4800; }
  else if (requiredGph > 2200 || totalHeadFt > 11) { hp = "1/2 HP cast-iron submersible"; ratedGph = 3600; }
  // Backup pump draws ~10A average on 12V DC at 50% duty cycle during heavy rain
  const usableAh = batteryAh * 0.75;
  const continuousHrs = usableAh / 11;
  const dutyCycle = Math.min(0.95, Math.max(0.15, (inflowGpm * 60) / 1400));
  const backupRuntimeHrs = Number((continuousHrs / dutyCycle).toFixed(1));
  return { totalHeadFt, requiredGph, recommendedHp: hp, ratedGph, backupRuntimeHrs };
}

function u() {
  const r = calcSumpPump({
    inflowGpm: Number(document.getElementById("inflow").value) || 10,
    verticalLiftFt: Number(document.getElementById("lift").value) || 8,
    horizontalRunFt: Number(document.getElementById("horiz").value) || 15,
    elbows: Number(document.getElementById("elbows").value) || 2,
    batteryAh: Number(document.getElementById("ah").value) || 100
  });
  document.getElementById("gph").textContent = r.requiredGph.toLocaleString() + " GPH";
  document.getElementById("tdh").textContent = r.totalHeadFt + " ft";
  document.getElementById("rt").textContent = r.backupRuntimeHrs + " hrs";
  document.getElementById("hp").textContent = r.recommendedHp;
}
["inflow","lift","horiz","elbows","ah"].forEach(id => document.getElementById(id).addEventListener("input", u));
u();
