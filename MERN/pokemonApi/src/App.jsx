import  Button  from "./components/Button";
import { useState } from "react";


function App() {
  const [pokemon, setPokemon] = useState([]);
  function render(){
    fetch("https://pokeapi.co/api/v2/pokemon?limit=1351")
      .then(response => response.json())
      .then(data => {
        setPokemon(data.results)
        console.log(data.count);
console.log(data.results.length);
      });
    console.log("clicked")
  }
  return (
  <>
  <Button onClick={render}/>
  <ul>
    {pokemon.map((item, index) => {
      return <li key={index}>{item.name}</li>
    })}
</ul>
    </>
)}

export default App;
