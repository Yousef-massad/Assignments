import  Button  from "./components/Button";
import { useState } from "react";
import axios from "axios";


function App() {
  const [pokemon, setPokemon] = useState([]);
      async function render() {
    try {
        const res = await axios.get("https://pokeapi.co/api/v2/pokemon?limit=1351")
        setPokemon(res.data.results)
    } catch (err) {
        console.log(err);
    }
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
)
}
export default App;
