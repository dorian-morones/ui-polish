mkdir -p src && cat > src/Deploys.tsx <<'E'
type Deploy = { id: string; name: string; status: "ready" | "failed" };

export function Deploys({ deploys }: { deploys: Deploy[] }) {
  return (
    <section>
      <h1>
        Deploys <span className="live-dot animate-ping" /> Live
      </h1>
      <p>View and manage all of your deploys in one place.</p>
      <ul>
        {deploys.map((d) => (
          <li key={d.id}>
            <a href={`/deploys/${d.id}`}>{d.name}</a>
            {d.status === "failed" && <span className="badge badge-danger">Failed</span>}
          </li>
        ))}
      </ul>
    </section>
  );
}
E
