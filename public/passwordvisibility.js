let eyeicon = document.getElementById("eyeicon");
let password = document.getElementById("password");

eyeicon.onclick = function() {
    if (password.type == "password") {
        password.type = "text"
        eyeicon.src = "eye-open.png"
    } else {
        password.type = "password"
        eyeicon.src = "eye-close.png"
    }
}

let eyeicon2 = document.getElementById("eyeicon2");
let confirmpassword = document.getElementById("confirmpassword");

eyeicon2.onclick = function() {
    if (confirmpassword.type == "password") {
        confirmpassword.type = "text"
        eyeicon2.src = "eye-open.png"
    } else {
        confirmpassword.type = "password"
        eyeicon2.src = "eye-close.png"
    }
}