// proteção
const usuario = localStorage.getItem("usuario");

if (!usuario) {
  window.location.href = "../login/login.html";
}

// DADOS FAKE
const transacoes = [
  { nome: "Salário", valor: 6000 },
  { nome: "Aluguel", valor: -1500 },
  { nome: "Mercado", valor: -500 },
  { nome: "Freelance", valor: 1200 }
];

// calcular totais
let receitas = 0;
let despesas = 0;

transacoes.forEach(t => {
  if (t.valor > 0) receitas += t.valor;
  else despesas += t.valor;
});

const saldo = receitas + despesas;

// formatar
function formatar(valor) {
  return valor.toLocaleString("pt-BR", {
    style: "currency",
    currency: "BRL"
  });
}

// preencher
document.getElementById("saldo").textContent = formatar(saldo);
document.getElementById("receitas").textContent = formatar(receitas);
document.getElementById("despesas").textContent = formatar(despesas);

// lista
const lista = document.getElementById("lista-transacoes");

transacoes.forEach(t => {
  const div = document.createElement("div");
  div.classList.add("item");

  div.innerHTML = `
    <strong>${t.nome}</strong>
    <span>${formatar(t.valor)}</span>
  `;

  lista.appendChild(div);
});

// logout
function logout() {
  localStorage.removeItem("usuario");
  window.location.href = "../index/index.html";
}