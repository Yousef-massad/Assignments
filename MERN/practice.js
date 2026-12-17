// const student = {
//     name : "yousef",
//     age : 21, 
//     grades : [80,90,100],
//     xp : 50
// };

// const { name , grades, ...details} = student;

// console.log(name);
// console.log(grades);
// console.log(details);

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

const employee = {
    name: 'Elon',
    age: 47,
    company: 'Tesla'
}
const { name: otherName } = employee;
//Predict the output
// console.log(name);
console.log(otherName);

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