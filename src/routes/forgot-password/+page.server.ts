import { forgotPassword } from "#lib/server/auth.ts";
import { fail, redirect } from "@sveltejs/kit";
import type { Actions } from "./$types";

export const actions: Actions = {
    default: async ({ request }) => {
        const formData = await request.formData();
        const res = await forgotPassword(String(formData.get("emailAddress")));

        if (!res?.ok) return fail(400, { errors: res?.errors });

        redirect(303, "/");
    },
};
