import { useEffect, useState } from "react";

export default function App() {
  const [products, setProducts] = useState([]);
  const [cart, setCart] = useState({});
  const [message, setMessage] = useState("");

  useEffect(() => {
    fetch("/api/products")
      .then((r) => r.json())
      .then(setProducts)
      .catch(() => setMessage("Could not load products"));
  }, []);

  async function placeOrder() {
    const items = Object.entries(cart)
      .filter(([, qty]) => qty > 0)
      .map(([id, qty]) => ({ productId: Number(id), qty }));
    if (items.length === 0) return setMessage("Pick at least one product");

    const r = await fetch("/api/orders", {
      method: "POST",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify({ items }),
    });
    const body = await r.json();
    setMessage(
      r.ok ? `Order #${body.id} placed, total ₹${body.total}` : `Error: ${body.detail ?? body.title}`,
    );
  }

  return (
    <main style={{ fontFamily: "sans-serif", maxWidth: 520, margin: "40px auto" }}>
      <h1>ProdFlow Shop</h1>
      <table width="100%">
        <tbody>
          {products.map((p) => (
            <tr key={p.id}>
              <td>{p.name}</td>
              <td>₹{p.price}</td>
              <td>
                <input
                  type="number"
                  min="0"
                  max="100"
                  value={cart[p.id] ?? 0}
                  onChange={(e) => setCart({ ...cart, [p.id]: Number(e.target.value) })}
                />
              </td>
            </tr>
          ))}
        </tbody>
      </table>
      <button onClick={placeOrder}>Place order</button>
      <p>{message}</p>
    </main>
  );
}
