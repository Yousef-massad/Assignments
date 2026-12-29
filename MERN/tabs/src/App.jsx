import Tabs from "./components/Tabs";

function App() {

  const tabs = [
    {
        label: "Tab 1",
        content: "This is the content of Tab 1"
    },
    {
        label: "Tab2",
        content: "This is the content of Tab 2"
    },
    {
        label: "Tab 3",
        content: "This is the content of Tab 3"
    }
];


  return (
    <>
      <Tabs tabs={tabs} />
    </>
  )
}

export default App
