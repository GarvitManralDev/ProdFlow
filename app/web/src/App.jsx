import { useState } from "react";

export default function App() {
  const [name, setName] = useState("");
  const [price, setPrice] = useState("");
  const [lookupId, setLookupId] = useState("");
  const [message, setMessage] = useState("");

  async function addProduct(e) {
    e.preventDefault();
    const r = await fetch("/api/products", {
      method: "POST",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify({ name, price: Number(price) }),
    });
    const body = await r.json();
    setMessage(r.ok ? `Created product #${body.id}` : `Error: ${body.detail ?? body.title}`);
  }

  async function getProduct(e) {
    e.preventDefault();
    const r = await fetch(`/api/products/${lookupId}`);
    const body = await r.json();
    setMessage(r.ok ? `#${body.id}: ${body.name}, ₹${body.price}` : `Error: ${body.detail ?? body.title}`);
  }

  return (
    <main style={{ fontFamily: "sans-serif", maxWidth: 520, margin: "40px auto" }}>
      <h1>ProdFlow</h1>

      <form onSubmit={addProduct}>
        <h3>Add a product</h3>
        <input placeholder="name" value={name} onChange={(e) => setName(e.target.value)} />
        <input placeholder="price" type="number" step="0.01" value={price} onChange={(e) => setPrice(e.target.value)} />
        <button type="submit">Add</button>
      </form>

      <form onSubmit={getProduct}>
        <h3>Get a product</h3>
        <input placeholder="id" type="number" value={lookupId} onChange={(e) => setLookupId(e.target.value)} />
        <button type="submit">Get</button>
      </form>

      <p>{message}</p>
    </main>
  );
}
