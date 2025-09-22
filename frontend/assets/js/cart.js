let cart = [];

function addToCart(itemName, price) {
  let item = cart.find(i => i.name === itemName);
  if (item) {
    item.qty++;
  } else {
    cart.push({ name: itemName, price: price, qty: 1 });
  }
  renderCart();
}

function renderCart() {
  let table = document.getElementById("cart-items");
  if (!table) return;
  table.innerHTML = "";
  let total = 0;
  cart.forEach((item, index) => {
    let row = `<tr>
      <td>${item.name}</td>
      <td>${item.qty}</td>
      <td>${item.price}</td>
      <td>${item.price * item.qty}</td>
      <td><button onclick="removeItem(${index})" class="btn btn-sm btn-danger">X</button></td>
    </tr>`;
    table.innerHTML += row;
    total += item.price * item.qty;
  });
  document.getElementById("cart-total").innerText = total;
}

function removeItem(index) {
  cart.splice(index, 1);
  renderCart();
}
