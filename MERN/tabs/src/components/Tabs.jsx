import { useState } from "react";

function Tabs(props) {
  const [activeTab, setActiveTab] = useState(0);

  return (
    <>
      {props.tabs.map((item, index) => {
        return (
          <button
            key={index}
            onClick={() => setActiveTab(index)}
            style={{
              backgroundColor: activeTab === index ? "black" : "white",
              color: activeTab === index ? "white" : "black",
            }}
          >
            {item.label}
          </button>
        );
      })}
      <p>{props.tabs[activeTab].content}</p>
    </>
  );
}

export default Tabs;
