const form = document.querySelector('#loginForm');
const feedback = document.querySelector('#formFeedback');
const password = document.querySelector('#password');
const toggle = document.querySelector('.password-toggle');

toggle.addEventListener('click', () => {
  const showing = password.type === 'text';
  password.type = showing ? 'password' : 'text';
  toggle.textContent = showing ? 'Show' : 'Hide';
  toggle.setAttribute('aria-label', showing ? 'Show password' : 'Hide password');
  toggle.setAttribute('aria-pressed', String(!showing));
});

form.addEventListener('submit', event => {
  event.preventDefault();
  if (!form.checkValidity()) {
    feedback.textContent = 'Please enter a valid email address and a password with at least 6 characters.';
    feedback.className = 'form-feedback error';
    form.reportValidity();
    return;
  }
  feedback.textContent = 'Demo sign-in successful. Your account dashboard will be ready with the backend connection.';
  feedback.className = 'form-feedback success';
});

function comingSoon(event, message) {
  event.preventDefault();
  feedback.textContent = message;
  feedback.className = 'form-feedback';
}
document.querySelector('#googleBtn').addEventListener('click', event => comingSoon(event, 'Google sign-in will be available when authentication is connected.'));
document.querySelector('#resetLink').addEventListener('click', event => comingSoon(event, 'Password reset will be available once email delivery is configured.'));
document.querySelector('#signupLink').addEventListener('click', event => comingSoon(event, 'Account registration is the next authentication screen to add.'));
