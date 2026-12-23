renderGrades(); // show grades
// Student Management System: a tiny page, no server needed.
const students = [
  { roll: "CS001", name: "Priya Sharma", email: "priya@college.edu" },
  { roll: "CS002", name: "Arjun Mehta", email: "arjun@college.edu" },
  { roll: "CS003", name: "Neha Iyer", email: "neha@college.edu" },
];

function renderStudents() {
  const body = document.querySelector("#student-table tbody");
  body.innerHTML = "";
  students.forEach((s) => {
    const row = document.createElement("tr");
    row.innerHTML = `<td>${s.roll}</td><td>${s.name}</td><td>${s.email}</td>`;
    body.appendChild(row);
  });
}

document.querySelector("#student-form").addEventListener("submit", (event) => {
  event.preventDefault();
  students.push({
    roll: document.querySelector("#roll").value,
    name: document.querySelector("#name").value,
    email: document.querySelector("#email").value,
  });
  event.target.reset();
  renderStudents();
});

renderStudents();

document.querySelector("#count").textContent = "Total students: " + students.length;

// Search students by name
function searchStudents(text) {
  return students.filter((s) => s.name.toLowerCase().includes(text.toLowerCase()));
}
