<script lang="ts">
    import { enhance } from "$app/forms";
</script>

<h1>Reset Password</h1>

<form method="POST" use:enhance>
    <label>
        <span>New password</span>
        <input type="password" name="newPassword" required />
    </label>

    <label>
        <span>Confirm password</span>
        <input type="password" name="confirmPassword" required />
    </label>

    <button>Send email</button>
</form>
