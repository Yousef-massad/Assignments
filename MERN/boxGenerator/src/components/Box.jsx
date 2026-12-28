import { useState } from "react";

function Box() {
  const [color, setColor] = useState("");
  const [boxes, setBoxes] = useState([]);

  const createBox = (e) => {
    e.preventDefault();
    // setColor2(document.getElementById("change").value);
    setBoxes([...boxes, color]);
    setColor("");
  };

  return (
    <form onSubmit={createBox}>
      <label>Color: </label>
      <input
        type="text"
        value={color}
        onChange={(e) => setColor(e.target.value)}
      />
      <input type="submit" value="add" />

      <div
        style={{
          display: "flex",
          flexWrap: "wrap",
          padding: "20px",
          gap: "20px",
        }}
      >
        {boxes.map((value) => {
          return (
            <div
              style={{
                width: "150px",
                height: "150px",
                backgroundColor: value,
              }}
            ></div>
          );
        })}
      </div>
    </form>
  );
}

export default Box;
