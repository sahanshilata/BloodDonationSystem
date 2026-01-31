/* ===== Form Validation ===== */
function validateDonorForm() {
    const name = document.getElementById("name").value.trim();
    const bloodGroup = document.getElementById("bloodGroup").value.trim();
    const phone = document.getElementById("phone").value.trim();
    const city = document.getElementById("city").value.trim();

    if (name === "" || bloodGroup === "" || phone === "" || city === "") {
        alert("All fields are required!");
        return false;
    }

    if (phone.length < 10) {
        alert("Phone number must be at least 10 digits.");
        return false;
    }

    return true;
}

/* ===== Login Validation ===== */
function validateLoginForm() {
    const email = document.getElementById("email").value.trim();
    const password = document.getElementById("password").value.trim();

    if (email === "" || password === "") {
        alert("Please enter email and password.");
        return false;
    }
    return true;
}

/* ===== Confirm Delete ===== */
function confirmDelete() {
    return confirm("Are you sure you want to delete this donor?");
}

/* ===== Welcome Message ===== */
window.onload = function () {
    console.log("Blood Donation System loaded successfully");
};

document.getElementById("searchInput").addEventListener("keyup", function () {
    let filter = this.value.toLowerCase();
    let rows = document.querySelectorAll("table tr");

    for (let i = 1; i < rows.length; i++) {
        let rowText = rows[i].innerText.toLowerCase();
        rows[i].style.display = rowText.includes(filter) ? "" : "none";
    }
});
