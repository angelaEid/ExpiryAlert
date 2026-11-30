const purchaseLine = document.querySelector("#purchase_item_id");
const storage = document.querySelector("#storage_id");
const locations = JSON.parse(document.querySelector("#branch-storage").textContent);

function updateStorage(selected) {
  const branch = purchaseLine.selectedOptions[0].dataset.branch;
  const available = locations.filter((location) => String(location.branch_id) === branch);
  const prompt = !branch ? "Choose a purchase line first"
    : available.length ? "Choose a storage location" : "No storage locations for this branch";

  storage.replaceChildren(new Option(prompt, ""));
  for (const location of available) {
    storage.add(new Option(location.storage_name, location.storage_id));
  }
  if (available.some((location) => String(location.storage_id) === selected)) {
    storage.value = selected;
  }
}

purchaseLine.addEventListener("change", () => updateStorage(storage.value));
updateStorage(storage.dataset.submittedStorage);
