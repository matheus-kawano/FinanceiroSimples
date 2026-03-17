function login() {
  const email = document.getElementById("email").value;
  const senha = document.getElementById("senha").value;
  const erro = document.getElementById("erro");

  erro.textContent = "";

  if (!email || !senha) {
    erro.textContent = "Preencha todos os campos.";
    return;
  }

  // simulação
  localStorage.setItem("usuario", email);

  window.location.href = "../dashboard/dashboard.html";
}