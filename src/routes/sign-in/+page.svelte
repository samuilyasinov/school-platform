<script lang="ts">
    import { enhance } from "$app/forms";
</script>

<a href="/">Home</a>

<h1>Sign-In</h1>

<form method="POST" use:enhance>
    <label>
        <span>Email address</span>
        <input type="email" name="emailAddress" required />
    </label>

    <label>
        <span>Password</span>
        <input type="password" name="password" required />
    </label>

    <a href="/forgot-password">Forgot password?</a>

    <button>Sign in</button>

    <a href="/sign-up">Don't have an account?</a>
</form>
