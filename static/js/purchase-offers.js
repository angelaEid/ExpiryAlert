const purchaseForm = document.querySelector(".purchase-form");
const supplier = purchaseForm.elements.namedItem("supplier_id");
const productFields = purchaseForm.querySelectorAll('select[name="product_id"]');
const offers = JSON.parse(document.querySelector("#supplier-offers").textContent);

function updateProducts(restoreSubmitted) {
  const available = offers.filter((offer) => String(offer.supplier_id) === supplier.value);
  const placeholder = !supplier.value
    ? "Choose a supplier first"
    : available.length ? "Choose a product" : "No products linked to this supplier";

  for (const field of productFields) {
    const selected = restoreSubmitted ? field.dataset.submittedProduct : field.value;
    field.replaceChildren(new Option(placeholder, ""));
    for (const offer of available) {
      field.add(new Option(offer.product_name, offer.product_id));
    }
    field.value = available.some((offer) => String(offer.product_id) === selected)
      ? selected : "";
  }
}

supplier.addEventListener("change", () => updateProducts(false));
updateProducts(true);
