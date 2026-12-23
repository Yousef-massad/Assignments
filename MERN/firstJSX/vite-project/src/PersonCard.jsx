const PersonCard = (props) => {
    return (
        <div>
            <h1>
                my name is {props.firstName} {props.lastName}
            </h1>
            <p>Age: {props.age}</p>
            <p>Hair Color: {props.hairColor}</p>
        </div>
    )
}

export default PersonCard
