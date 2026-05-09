let studentsList=[
    {
        id:101,
        firstName:"Jayesh",
        lastName:"Vichare",
        email:"jayesh@gmail.com"
    },
    {
        id:102,
        firstName:"Nitin",
        lastName:"Shinde",
        email:"nitin@gmail.com"
    },
    {
        id:103,
        firstName:"Rupesh",
        lastName:"Singh",
        email:"rupesh@gmail.com"
    },
    {
        id:104,
        firstName:"Yogi",
        lastName:"Maurya",
        email:"yogi@gmail.com"
    },
    {
        id:105,
        firstName:"Mayur",
        lastName:"Patil",
        email:"mayur@gmail.com"
    }
];
 

let tableBody = document.querySelector("#studentsTable tbody");

studentsList.forEach(student => {
   let row = `
                <tr>
                    <td>${student.id}</td>
                    <td>${student.firstName}</td>
                    <td>${student.lastName}</td>
                    <td>${student.email}</td>
                </tr>
            `;
            tableBody.innerHTML += row;
});   
 



// const tableRef = document.createElement("table");
// const headerRow = document.createElement("tr");
// const headerLabels = ["ID", "First Name", "Last Name", "Email"];
// const dataKeys = ["id", "firstName", "lastName", "email"];

// headerLabels.forEach(headerText => {
//     const th = document.createElement("th");
//     th.textContent = headerText;
//     headerRow.appendChild(th);
// });
// tableRef.appendChild(headerRow);

// studentsList.forEach(student => {
//     const row = document.createElement("tr");
//     dataKeys.forEach(field => {
//         const td = document.createElement("td");
//         td.textContent = student[field];
//         row.appendChild(td);
//     });
//     tableRef.appendChild(row);
// });

// bodyRef.appendChild(tableRef);