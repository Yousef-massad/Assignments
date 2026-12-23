import { useState } from 'react'
import heroImg from './assets/hero.png'
import reactLogo from './assets/react.svg'
import viteLogo from './assets/vite.svg'
// import './App.css'
import PersonCard from "./PersonCard"

function App() {


  return (
    <>
      <PersonCard firstName="Jane" lastName="Doe" age={45} hairColor="Black" />
      <PersonCard firstName="Smith" lastName="John" age={88} hairColor="Brown" />
      <PersonCard firstName="Fillmord" lastName="Millard" age={50} hairColor="Black" />
      <PersonCard firstName="Smith" lastName="Maria" age={62} hairColor="Black" />
      
    </>
  );
}

export default App
