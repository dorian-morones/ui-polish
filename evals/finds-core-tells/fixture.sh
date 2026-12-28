mkdir -p src && cat > src/Landing.tsx <<'E'
export function Landing() {
  return (
    <main>
      <p className="uppercase tracking-widest text-xs text-purple-500">Budgeting, reimagined</p>
      <h1 className="bg-gradient-to-r from-purple-500 to-pink-500 bg-clip-text text-transparent">
        Supercharge your money
      </h1>
      <a href="/signup" className="btn-primary">Get started →</a>
      <section>
        <div><span>01</span><h3>Shared budgets</h3></div>
        <div><span>02</span><h3>Bank import</h3></div>
        <div><span>03</span><h3>Bill reminders</h3></div>
      </section>
    </main>
  );
}
E
