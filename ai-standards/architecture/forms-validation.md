# Forms and validation

- Use the project's form library (React Hook Form, Formik, etc.) and validation schema (Zod, Yup, etc.). Don't add one (L2). With none, use controlled inputs and plain functions.
- Reuse existing form field components and validators; shared rules live in one place.
- Validation rules come from requirements/API contract. If unclear (limits, formats, required fields), ask.
- Client validation is for UX only; the server remains authoritative. Show server errors on the relevant fields.
- Every input has a visible `<label>` (or accessible name), correct `type`, `autocomplete`, and `inputmode`.
- Errors: shown next to the field, linked with `aria-describedby`, `aria-invalid` set; move focus to the first error on submit.
- Validate on blur/submit by default, not on every keystroke, unless the design says otherwise.
- Disable/guard submit while submitting to prevent double posts; show progress and success/failure.
- Preserve user input on error. Don't clear the form unless submit succeeded.
- Labels, placeholders, helper text and validation messages come from the project's strings source, never hardcoded.
- Don't store sensitive fields (passwords, card data) in Redux or logs.
