const student = {
    name : "yousef",
    age : 21, 
    grades : [80,90,100],
    xp : 50
};

const { name , grades, ...details} = student;

console.log(name);
console.log(grades);
console.log(details);

// const [ first, second, third] = grades;

// console.log(first);
// console.log(second);
// console.log(third);

// const calculateAverage = (...numbers) => {
//     let total = 0;
//     for (let number of numbers){
//         total += number;
//     }
//         return total / numbers.length;
// };

// const average = calculateAverage(...grades);
// console.log(average)

// const checkStatus = grade => grade >= 60 ? "Passed" : "Failed";
// const status = checkStatus(average);

// console.log(status);

// const updatedStudent = {
//     ...student,
//     average,
//     status,
//     xp: student.xp + 100
// };

// console.log(updatedStudent);
// console.log(student);

// const displayStudent = ({ name, average, status }) => {
//     console.log(`${name} scored ${average} and ${status}`);
// };

// displayStudent(updatedStudent);

// const employee = {
//     name: 'Elon',
//     age: 47,
//     company: 'Tesla'
// }
// const { name: otherName } = employee;
// //Predict the output
// // console.log(name);
// console.log(otherName);

// const cars = ['Tesla', 'Mercedes', 'Honda']
// const [ randomCar ] = cars
// const [ ,otherRandomCar ] = cars
// //Predict the output
// console.log(randomCar)
// console.log(otherRandomCar)

// const person = {
//     name: 'Phil Smith',
//     age: 47,
//     height: '6 feet'
// }
// const password = '12345';
// const { password: hashedPassword } = person;
// //Predict the output
// console.log(password);
// console.log(hashedPassword);

// const numbers = [8, 2, 3, 5, 6, 1, 67, 12, 2];
// const [,first] = numbers;
// const [,,,second] = numbers;
// const [,,,,,,,,third] = numbers;
// //Predict the output
// console.log(first == second);
// console.log(first == third);

// const lastTest = {
//     key: 'value',
//     secondKey: [1, 5, 1, 8, 3, 3]
// }
// const { key } = lastTest;
// const { secondKey } = lastTest;
// const [ ,willThisWork] = secondKey;
// //Predict the output
// console.log(key);
// console.log(secondKey);
// console.log(secondKey[0]);
// console.log(willThisWork);

// const user1 = {
//     name: "Kermit",
//     email: "kermit@sesame.org",
//     friend: {
//         name: "Miss Piggy",
//         email: "piggy@sesame.org"
//     }
// }

// console.log(user1.friend.name);

// class Vehicle {
//   constructor(manufacturer, model, color) {
//     this.miles = 0;
//     this.manufacturer = manufacturer;
//     this.model = model;
//     this.color = color;
//   }

//   drive() {
//     this.miles += 20;
//      console.log(`You drove your ${ this.constructor.name } and it now has ${this.miles} miles on it.`);
//   }

//   parentFunction() {
//         return "This is coming from the parent!";
//     }
// }

// class GT63 extends Vehicle {
//     constructor(color) {
//         super("Mercedes", "C63", color);
//     }
//     // simple function in the child class
//     childFunction() {
//         // by using super, we can call the parent method
//         const message = super.parentFunction();
//         console.log(message);
//     }
// }
// const gt63 = new GT63("Blue");
// gt63.childFunction();
// console.log(gt63);

// const car = new Vehicle("Mercedes", "GT63", "Matt Black");
// car.drive();
// console.log(car.miles); // 20
// console.log(car);