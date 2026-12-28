import React, { useState } from 'react';

const UserForm = (props) => {
    const [firstName, setFirstName] = useState("");
    const [errorFirstName, setErrorFirstName] = useState(true);
    const [lastName, setLastName] = useState("");
    const [errorLastName, setErrorLastName] = useState(true);
    const [email, setEmail] = useState("");
    const [errorEmail, setErrorEmail] = useState(true);
    const [password, setPassword] = useState("");
    const [errorPassword, setErrorPassword] = useState(true);
    const [confirmPassword, setConfirmPassword] = useState("");
    const [errorConfirmPassword, setErrorConfirmPassword] = useState(true);

    const createUser = (e) => {
        // we must prevent the default refresh of the browser to keep our state from being reset
        e.preventDefault();

        // create a javascript object to hold all of the values
        const newUser = {
            firstName,lastName,email,password,confirmPassword
        };
        setFirstName("")
        setLastName("")
        setEmail("")
        setPassword("")
        setConfirmPassword("")
    };

    const handleFirstName = (e) => {
        setFirstName(e.target.value);
        if(e.target.value.length < 2){
            setErrorFirstName(true)
        }
        else {
            setErrorFirstName(false)
        }
    }

    const handleLastName = (e) => {
        setLastName(e.target.value);
        if(e.target.value.length < 2){
            setErrorLastName(true)
        }
        else {
            setErrorLastName(false)
        }
    }

    const handleEmail = (e) => {
        setEmail(e.target.value);
        if(e.target.value.length < 2){
            setErrorEmail(true)
        }
        else {
            setErrorEmail(false)
        }
    }

    const handlePassword = (e) => {
        setPassword(e.target.value);
        if(e.target.value.length < 8){
            setErrorPassword(true)
        }
        else {
            setErrorPassword(false)
        }
    }

    const handleConfirmPassword = (e) => {
        setConfirmPassword(e.target.value);
        if(e.target.value != password){
            setErrorConfirmPassword(true)
        }
        else {
            setErrorConfirmPassword(false)
        }
    }

    return(
        <>
        <form onSubmit={ createUser }>
            <div>
                <label>First Name: </label>
                <input type="text" onChange={handleFirstName} />
                <p>{errorFirstName ? "First Name must be at least 2 characters" : null}</p>
            </div>

            <div>
                <label>Last Name: </label>
                <input type="text" onChange={handleLastName} />
                <p>{errorLastName ? "Last Name must be at least 2 characters": null}</p>
            </div>

            <div>
                <label>Email Address: </label>
                <input type="text" onChange={handleEmail} />
                <p>{errorEmail ? "Email must be at least 2 characters" : null}</p>
            </div>

            <div>
                <label>Password: </label>
                <input type="password" onChange={handlePassword} />
                <p>{errorPassword ? "Password must be at least 8 characters" : null}</p>
            </div>

            <div>
                <label>Confirm Password: </label>
                <input type="password" onChange={handleConfirmPassword} />
                <p>{errorConfirmPassword ? "Passwords must match" : null}</p>
            </div>
            <input type="submit" value="Create User" />
        </form>

        <h1>Your Data:</h1>
        <p>{firstName}</p>
        <p>{lastName}</p>
        <p>{email}</p>
        <p>{password}</p>
        <p>{confirmPassword}</p>
        </>
    );
};

export default UserForm;