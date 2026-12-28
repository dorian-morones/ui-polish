mkdir -p src && cat > src/Hero.tsx <<'E'
export function Hero() {
  return (
    <header>
      <span className="pill">✨ New era of invoicing</span>
      <h1>Invoices for freelancers</h1>
      <p>Send an invoice and get paid by card or bank transfer.</p>
      <a href="/signup" className="btn-primary">Create an invoice →</a>
      <p>Trusted by 10,000+ freelancers</p>
    </header>
  );
}
E
