<div id="consentPopup"
    style="display:none;position: fixed; bottom: 0; left: 0; background-color: rgba(0, 0, 0, 0.7); align-items: center; justify-content: center; z-index: 50; width: 100%; height: auto; padding: 24px;">
    <div
        style="background-color: rgba(0, 0, 0, 0.9); padding: 24px; border-radius: 12px; box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1); max-width: 600px; width: 100%; text-align: center;">
        <h2 style="font-size: 24px; font-weight: bold; margin-bottom: 16px; color: #2563eb;">Cookies Settings</h2>
        <p style="color: #d1d5db; margin-bottom: 16px;">
            We use cookies to collect data to improve your experience and personalize ads. Do you consent to sharing
            your data?
        </p>
        <div style="display: flex; justify-content: center; gap: 16px;">

            <button id="rejectConsent"
                style="background-color: #dc2626; visibility: hidden; color: white; padding: 8px 16px; border-radius: 8px; cursor: pointer; border: none; transition: background-color 0.3s;">
                Reject cookies
            </button>
            <button id="acceptConsent"
                style="background-color: #16a34a; color: white; padding: 8px 16px; border-radius: 8px; cursor: pointer; border: none; transition: background-color 0.3s;">
                Accept cookies
            </button>
        </div>
    </div>
</div>




<script>
    setTimeout(() => {
        const consentPopup = document.getElementById('consentPopup');
        const acceptButton = document.getElementById('acceptConsent');
        const rejectButton = document.getElementById('rejectConsent');

        // تحقق من وجود موافقة مسبقة في localStorage
        if (!localStorage.getItem('userConsent')) {
            consentPopup.style.display = 'flex';
        }

        // عند الضغط على "أوافق"
        acceptButton.addEventListener('click', () => {
            localStorage.setItem('userConsent', 'granted');
            consentPopup.style.display = 'none';
        });

        // عند الضغط على "لا أوافق"
        rejectButton.addEventListener('click', () => {
            localStorage.setItem('userConsent', 'denied');
            consentPopup.style.display = 'none';
        });
    }, 5000);
</script>
