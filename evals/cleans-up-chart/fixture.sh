mkdir -p src && cat > src/RevenueChart.tsx <<'E'
import { CartesianGrid, Legend, Line, LineChart, Tooltip, XAxis, YAxis } from "recharts";

type Point = { day: string; revenue: number | null };

/** Daily revenue in USD for the last 30 days. */
export function RevenueChart({ data }: { data: Point[] }) {
  return (
    <figure aria-label="Daily revenue in USD, last 30 days">
      <h2>Revenue Line Chart</h2>
      <p>Hover over the line to see the value for each day. Higher is better.</p>
      <LineChart width={640} height={240} data={data}>
        <CartesianGrid stroke="#999" strokeWidth={2} />
        <XAxis dataKey="day" />
        <YAxis />
        <Tooltip />
        <Legend />
        <Line type="natural" dataKey="revenue" stroke="#2563eb" />
      </LineChart>
    </figure>
  );
}
E
