mkdir -p src && cat > src/Members.tsx <<'E'
import { Button, Page, Table } from "./ui";

type Member = { id: string; name: string; email: string; role: string };

export function Members({ members, onInvite }: { members: Member[]; onInvite: () => void }) {
  return (
    <Page title="Members" action={<Button variant="primary" onClick={onInvite}>Invite member</Button>}>
      {members.length === 0 ? (
        <p>No members yet. Invite someone to share this workspace.</p>
      ) : (
        <Table
          columns={["Name", "Email", "Role"]}
          rows={members.map((m) => ({ key: m.id, href: `/members/${m.id}`, cells: [m.name, m.email, m.role] }))}
        />
      )}
    </Page>
  );
}
E
