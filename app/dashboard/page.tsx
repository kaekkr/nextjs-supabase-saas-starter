import { supabaseServer } from "@/lib/supabaseServer";

export default async function Dashboard() {
  const supabase = await supabaseServer();

  const {
    data: { user },
  } = await supabase.auth.getUser();

  console.log(await supabase.auth.getUser());

  if (!user) return <div>Not authenticated</div>;

  return (
    <div className="p-6">
      <h1 className="text-2xl font-semibold">Dashboard</h1>
      <p>Welcome, {user.email}</p>
    </div>
  );
}
