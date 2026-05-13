import { supabaseServer } from "@/lib/supabaseServer";

export async function GET() {
  const supabase = await supabaseServer();
  const { data, error } = await supabase.from("projects").select("*");
  return Response.json({ data, error });
}
