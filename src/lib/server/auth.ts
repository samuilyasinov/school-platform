import z, { ZodType } from "zod";
import { pool } from "./db";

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

const createUser = pool.query(`
    INSERT INTO users (display_name, handle, email_address, password_hash)
    VALUES ($1, $2, $3, $4)`);

const createPerson = pool.query(`
    INSERT INTO persons (first_name, last_name, birthday, phone_number, address_id, user_id)
    VALUES ($1, $2, $3, $4, $5, $6)`);

const createAddress = pool.query(`
    INSERT INTO addresses (street, house_number, locality_id)
    VALUES ($1, $2, $3)`);

const createLocality = pool.query(`
    INSERT INTO localities (postal_code, name)
    VALUES ($1, $2)`);

export async function signUp(input: unknown) {
    const v = validate(input, SignUp);
    if (!v.ok) return v;

    const existingUser = pool.query(
        `SELECT id FROM users WHERE email_address = $1 OR handle = $2`,
        [v.data.emailAddress, v.data.handle],
    );
}
