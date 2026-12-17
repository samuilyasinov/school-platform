<script lang="ts">
    import { enhance } from "$app/forms";
</script>

<h1>Forgot Password?</h1>

<form method="POST" use:enhance>
    <label>
        <span>Email address</span>
        <input type="email" name="emailAddress" required />
    </label>

    <button>Send email</button>

    <a href="/sign-in">Back to Sign-in</a>
</form>
