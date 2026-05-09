async function getUserDetails() {

    // fetch() method internally return a promise 

    const users = await fetch('https://jsonplaceholder.typicode.com/users')
        .then(response => response.json())
        .then(data => {
            console.log(data);
        })
        .catch(error => {
            console.error('Error fetching user details:', error);
        });
}

getUserDetails();


// var users = 