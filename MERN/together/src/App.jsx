import PersonCard from "./components/PersonCard";
import "./App.css";

function App() {
  return (
    <div>
      <PersonCard name="Yousef" age={18} hairColor="Black" city="Ramallah">
        <p>Software Developer</p>
      </PersonCard>
      <PersonCard name="Emil" age={30} hairColor="White" city="Jerusalem" />
      <PersonCard name="Bashar" age={27} hairColor="Blonde" city="Nablus" />
      <PersonCard name="Mohammad" age={27} hairColor="Brown" city="Bethlehem" />
    </div>
    
  );
}

export default App;
