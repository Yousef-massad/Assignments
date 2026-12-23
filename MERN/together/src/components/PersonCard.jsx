import { useState } from "react";

function PersonCard({ name, age, hairColor, city, children }) {
  const [currentAge, setCurrentAge] = useState(age);
  const buttonStyle = {
    color: "white",
    padding: "10px",
    borderRadius: "5px",
  };

  return (
    <div className="container">
      {" "}
      <h2 style={{ color: "blue", fontSize: "24px" }}>{name}</h2>{" "}
      <p style={{ color: currentAge >= 18 ? "green" : "red" }}>
        Age: {currentAge}
      </p>
      <p>
        {currentAge >= 18 ? "Adult" : "Minor"}
      </p>
      <p>Hair Color: {hairColor}</p>
      <p>City: {city}</p>
      {children}
      <button
        onClick={() => setCurrentAge((prevAge) => prevAge + 1)}
        style={{...buttonStyle, backgroundColor: "green"}} 
      >
        Birthday Button for {name}
      </button>
      <button
        onClick={() => setCurrentAge((prevAge) => prevAge - 1)}
        style={{...buttonStyle, backgroundColor: "red"}}
      >
        Decrease Age {name}
      </button>

      <button
        onClick={() => setCurrentAge(age)}
        style={{...buttonStyle, backgroundColor: "blue"}}
      >
        Reset Age For{name}
      </button>
    </div>
  );
}

export default PersonCard;
