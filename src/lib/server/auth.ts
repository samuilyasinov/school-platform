import z, { ZodType } from "zod";
import { db } from "./db";

const ForgotPassword = z.object({
    emailAddress: z.email(),
});

const ResetPassword = z
    .object({
        newPassword: z.string().min(8),
        confirmPassword: z.string(),
    })
    .refine((data) => data.newPassword === data.confirmPassword, {
        path: ["confirmPassword"],
        error: "Passwords do not match",
    });

const SignIn = z.object({
    emailAddress: z.email(),
    password: z.string().min(1),
});

const SignUp = z
    .object({
        firstName: z.string().min(1),
        lastName: z.string().min(1),
        birthday: z.date(),
        postalCode: z.string().min(1),
        locality: z.string().min(1),
        street: z.string().min(1),
        houseNumber: z.string().min(1),
        emailAddress: z.email(),
        handle: z.string().min(1),
        password: z.string().min(8),
        confirmPassword: z.string().min(8),
    })
    .refine((d) => d.password === d.confirmPassword, {
        path: ["confirmPassword"],
        error: "Passwords do not match",
    });

function validate<S extends ZodType>(input: unknown, schema: S) {
    const parsed = schema.safeParse(input);

    if (!parsed.success) {
        return {
            ok: false as const,
            errors: z.flattenError(parsed.error).fieldErrors,
        };
    }

    return { ok: true as const, data: parsed.data as z.infer<S> };
}

export async function forgotPassword(input: unknown) {
    validate(input, ForgotPassword);
    const v = validate(input, SignUp);
    if (!v.ok) return v;
}

export async function resetPassword(input: unknown) {
    validate(input, ResetPassword);
    const v = validate(input, SignUp);
    if (!v.ok) return v;
}

export async function signIn(input: unknown) {
    const v = validate(input, SignIn);
    if (!v.ok) return v;
}

const createUser = db.prepare(`
    INSERT INTO users (display_name, handle, email_address, password_hash)
    VALUES (?, ?, ?, ?)`);

const createPerson = db.prepare(`
    INSERT INTO persons (first_name, last_name, birthday, phone_number, address_id, user_id)
    VALUES (?, ?, ?, ?, ?, ?)`);

const createAddress = db.prepare(`
    INSERT INTO addresses (street, house_number, locality_id)
    VALUES (?, ?, ?)`);

const createLocality = db.prepare(`
    INSERT INTO localities (postal_code, name)
    VALUES (?, ?)`);

export async function signUp(input: unknown) {
    const v = validate(input, SignUp);
    if (!v.ok) return v;

    const existingUser = db
        .prepare(`SELECT id FROM users WHERE email_address = ? OR handle = ?`)
        .run(v.data.emailAddress, v.data.handle);

    const signUpTx = db.transaction(() => {});
}
