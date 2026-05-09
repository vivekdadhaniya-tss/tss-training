// alert("Hello");

// console.log("Hello! JavaScript")

// age = 25;

// console.log(age)
// console.log(typeof(age))


// age = "age"

// console.log(age)
// console.log(typeof(age))

// console.log(number1)
// // console.log(number2)

// var number1 = 20;
// let number2 = 30;

// const number3 = 40;

// var number4;
// console.log(number4)

// var number5 = null;
// console.log(number5)

// Error: Identifier 'a' has already been declared
// let a = 10;
// {
//     var = 10;
//     console.log(a);
    
// }


// var a = 10;
// {
//     var a = 20;
//     console.log(a);
// }
// console.log(a)


// STRING

// let firstName = "Vivek";
// let lastName = "Dadhaniya";

// console.log(firstName + " " + lastName)

// console.log(firstName[1])
// console.log(firstName.length)
// console.log(firstName.toUpperCase())
// console.log(firstName.toLowerCase())
// console.log(firstName.indexOf('v'));

// console.log(firstName.slice(0, 3))
// console.log(firstName.substring(0, 3))
// console.log(firstName.split('v'))

// console.log(firstName.replace('V', 'P'))


// let fullName = `${firstName} ${lastName}`;
// console.log(fullName)


// String concatenation and literal
// const title = "Programming in Java";
// const author = "Vivek";

// let description = title + " is a book written by " + author + ".";
// console.log(description)

// // `${title} is a book written by ${author}.` template literal
// description = `${title} is a book written by ${author}.`;
// console.log(description)


// ARRAY

// let players = ["Virat", "Rohit", "Dhoni", "Kohli"];
// console.log(players)
// console.log(players[0])
// console.log(players.length)
// console.log(players.indexOf("Rohit"));
// console.log(players.join("-"));

// players.push("Pant");
// console.log(players)

// players.pop();
// console.log(players)

// players.unshift("Pant");
// console.log(players)


// == and ===
// == loose equality operator   , check value only
// === strict equality operator , check value and type both
// let number = 25;
// console.log(number == 25) // true
// console.log(number == "25") // true
// console.log(number === 25) // true
// console.log(number === "25") // false



// FUNCTIONS

// Hosting: Function declarations are hoisted, meaning they can be called before they are defined in the code. Function expressions and arrow functions are not hoisted, so they cannot be called before they are defined.

// function hello() {
//     console.log("Hello, World!")
// }

// hello();

// function hello() {
//     console.log("Hello, World!")
// }

// Function expression
// const hello = function() {
//     console.log("Hello, World!")
// }

// Arrow function
// const hello = () => {
//     console.log("Hello, World!")
// }



// FUNCTION TO CHECK PRIME NUMBER

// let n = 10;
// function prime(n) {
//     if (n <= 1) {
//         return false;
//     }
//     for (let i = 2; i <= Math.sqrt(n); i++) {
//         if (n % i === 0) {
//             return false;
//         }
//     }
//     return true;
// }
// console.log(prime(n));


// const isPrime = (n) => {
//     if (n <= 1) {
//         return false;
//     }
//     for (let i = 2; i <= Math.sqrt(n); i++) {
//         if (n % i === 0) {
//             return false;
//         }
//     }
//     return true;
// }
// console.log(isPrime(n));

// const checkPrime = function(n) {
//     if (n <= 1) {
//         return false;
//     }
//     for (let i = 2; i <= Math.sqrt(n); i++) {
//         if (n % i === 0) {
//             return false;
//         }   
//     }
//     return true;
// }
// console.log(checkPrime(n));

// let input  = prompt("Enter a number:");
// let numberInput = parseInt(input);


// const speak =  function(name = "Neel") {
//     console.log("Good day, " + name);
// }

// speak("Vivek");
// speak("Raju", "Goli");





// CALLBACK FUNCTION
// const myFunc = (callBackFunction) => {

//     console.log(callBackFunction);

//     let value = 20;
//     callBackFunction(value);
// }

// myFunc(function(value) {
//         console.log(value);
// });

// myFunc((value) => {
//     console.log(value);
// });





// let players = ["Virat", "Rohit", "Dhoni", "Kohli"];
// console.log(players)
// console.log(players[0])
// console.log(players.length)
// console.log(players.indexOf("Rohit"));
// console.log(players.join("-"));

// players.forEach((value) => console.log(value));
// players.forEach((value, index) => console.log(index + ": " + value));

// players = players.filter((value) => value !== "Dhoni");
// console.log(players);



// OBJECTS

// let user = {
//     name: "Vivek",
//     age: 25,
//     email: "vivek@gmail.com",
//     blogs: [{
//         title: "Rust",
//         likes: 100

//     }, {
//         title: "Go",
//         likes: 150
//     }, {
//         title: "Java",
//         likes: 200
//     }, {
//         title: "Python",
//         likes: 250,
//         dislikes: 50
//     }],
//     location: "Gift City",
//     login: function() {
//         console.log(this.name + " logged in");
//     },
//     printBlogs: function() {
//         console.log(this.blogs);
//     },
//     logout: () => {
//         console.log(user.name + " logged out"); // here, 'this' will not refer to the user object, but to the global object, so we need to use 'user.name' instead of 'this.name'
//     }
// }

// console.log(user);
// console.log(user.name)

// user.pincode = 123456;
// console.log(user.pincode);

// const key = 'location';

// user.login();
// user.logout();

// console.log(Object.keys(user));
// console.log(user[key]);


// var -  declaration and initialization get hosted, can be re-declared and updated
// let , const - only declaration gets hosted, the area bw start of js file and variable initialization is termed as temporal dead zone(TDZ) and will get undefined if accessed in TDZ




// CALL BACK FUNCTION
// A callback function is a function that is passed as an argument to another function and is executed after some operation has been completed. It allows you to handle asynchronous operations, such as API calls or event handling, without blocking the main thread of execution.

const func1 = (callback) => {
    console.log("Inside function 1");
    callback();
}

// const func2 = () => {
//     console.log("Inside function 2");
// }

// func1(func2);


// func1(() => {
//     console.log("Inside function 2");
// });



// console.log("first");

// setTimeout(() => {
//     console.log("second");
// }, 2000);

// console.log("third");



// const loginUser = (email, password, cb) => {
//     setTimeout(() => {
//         cb(email);
//     }, 5000);
// }

// const getVideos = (email) => {
//     setTimeout(() => {
//         return ["video1", "video2", "video3"];
//     }, 5000);
// }

// const email = loginUser("vivek@gmail.com", "123456", (email) => {
//     console.log(email);
//     const videos = getVideos(email);
//     console.log(videos);
// });



// External API CALL
// async function fetchData() {
//     try {
//         const response = await fetch("https://randomuser.me/api/");
//         const data = await response.json();
//         console.log(data);
//     } catch (error) {
//         console.error("Error fetching data:", error);
//     }
// }

// fetchData();



// CALLBACK HELL
// const getVideos = (email, cb) => {
//     setTimeout(() => {
//         cb(["video1", "video2", "video3"]);
//     }, 5000);
// }

// const getActor = (video, cb) => {
//     setTimeout(() => {
//         cb("Actor name: John Wick");
//     }, 5000);
// }

// const email = loginUser("vivek@gmail.com", "123456", (email) => {
//     console.log(email);
//     const videos = getVideos(email, (videos) => {
//         console.log(videos);
//         const actor = getActor(videos[0], (actor) => {
//             console.log(actor);
//         });
//     });
// });




// PROMISES

// A Promise is an object that represents the eventual completion (or failure) of an asynchronous operation and its resulting value. 
// It allows you to handle asynchronous operations in a more manageable way, 
// avoiding callback hell and making your code easier to read and maintain.

// states: pending, fulfilled, rejected
// instance methods: then, catch, finally
// static methods: Promise.all, Promise.race, Promise.allSettled, Promise.any


// const myPromise = () => {
//     return new Promise((resolve, reject) => {
//         let marks = 85;
//         if (marks >= 80) {
//             resolve("Car");
//         } else {
//             reject("Better luck next time");
//         }
//     });
// }

// myPromise()
//     .then((result) => console.log("Congratulations! You won a " + result))
//     .catch((error) => console.log(error))
//     .finally(() => console.log("Promise is settled"));

// const myPromise = new Promise((resolve, reject) => {
//         let marks = 85;
//         if (marks >= 80) {
//             resolve("Car");
//         } else {
//             reject("Better luck next time");
//         }
//     });

// myPromise
//     .then((result) => console.log("Congratulations! You won a " + result))
//     .catch((error) => console.log(error))
//     .finally(() => console.log("Promise is settled"));



const loginUser = (email, password) => {
    return new Promise((resolve, reject) => {
        setTimeout(() => {
            if (email === "vivek@gmail.com" && password === "123456") {
                resolve(email);
            } else {
                reject("Invalid email or password");
            }
        }, 5000);
    });
}

const getVideos = (email) => {
    return new Promise((resolve, reject) => {
        setTimeout(() => {
            if (email) {
                resolve(["video1", "video2", "video3"]);
            } else {
                reject("Email not found");
            }
        }, 5000);
    });
}

const getActor = (video) => {
    return new Promise((resolve, reject) => {
        setTimeout(() => {  
            resolve("John Wick");
        }, 5000);
    });
}

// loginUser("vivek@gmail.com", "123456")
//     .then((email) => {
//         console.log(email);
//         return getVideos(email);
//     })
//     .then((videos) => {
//         console.log(videos);
//         return getActor(videos[0]);
//     })
//     .then((actor) => {
//         console.log(actor);
//     })
//     .catch((error) => {
//         console.error(error);
//     })
//     .finally(() => {
//         console.log("All promises are settled");
//     }); 

const getUserDetails = async () => {
    try {
        const email = await loginUser("vivek@gmail.com", "123456");
        console.log(email);
        const videos = await getVideos(email);
        console.log(videos);
        const actor = await getActor(videos[0]);
        console.log(actor);
    } catch (error) {
        console.error(error);
    } finally {
        console.log("All promises are settled");
    }
};

getUserDetails();