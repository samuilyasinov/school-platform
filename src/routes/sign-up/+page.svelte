<script lang="ts">
    import { enhance } from "$app/forms";

    const inputs = [
        {
            label: "First name",
            name: "firstName",
            type: "text",
            required: true,
        },
        {
            label: "Last name",
            name: "lastName",
            type: "text",
            required: true,
        },
        {
            label: "Birthday",
            name: "birthday",
            type: "date",
            required: true,
        },
        {
            label: "Phone number",
            name: "phoneNumber",
            type: "text",
            required: true,
        },
        {
            label: "Postal code",
            name: "postalCode",
            type: "text",
            required: true,
        },
        {
            label: "Locality",
            name: "locality",
            type: "text",
            required: true,
        },
        {
            label: "Street",
            name: "street",
            type: "text",
            required: true,
        },
        {
            label: "House number",
            name: "houseNumber",
            type: "text",
            required: true,
        },
        {
            label: "Email address",
            name: "emailAddress",
            type: "email",
            required: true,
        },
        {
            label: "Password",
            name: "password",
            type: "password",
            required: true,
        },
        {
            label: "Confirm password",
            name: "confirmPassword",
            type: "password",
            required: true,
        },
    ];
</script>

<a href="/">Home</a>

<h1>Sign-Up</h1>

<form method="POST" use:enhance>
    {#each inputs as input}
        <label>
            <span>{input.label}</span>
            <input
                type={input.type}
                name={input.name}
                required={input.required}
            />
        </label>
    {/each}

    <button>Sign up</button>

    <a href="/sign-in">Already have an account?</a>
</form>
