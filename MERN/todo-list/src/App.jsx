import { useState } from "react";

function App() {
  const [task, setTask] = useState("");
  const [tasks, setTasks] = useState([]);

  const addTask = (e) => {
    e.preventDefault();

    const newTask = {
      text: task,
      completed: false,
    };

    setTasks([...tasks, newTask]);
    setTask("");
  };

  const deleteTask = (indexToDelete) => {
    const updatedTasks = tasks.filter((item, index) => {
      return index !== indexToDelete;
    });

    setTasks(updatedTasks);
  };

  const toggleTask = (indexToToggle) => {
    const updatedTasks = tasks.map((item, index) => {
      if (index === indexToToggle) {
        return {
          ...item,
          completed: !item.completed,
        };
      }

      return item;
    });

    setTasks(updatedTasks);
  };

  console.log(tasks);

  return (
    <>
      <form onSubmit={addTask}>
        <div>
          <input
            type="text"
            value={task}
            onChange={(e) => setTask(e.target.value)}
          />
          <button type="submit">add</button>
        </div>
      </form>
      <ul>
        {tasks.map((item, index) => {
          return (
            <li key={index}>
              <input
                type="checkbox"
                checked={item.completed}
                onChange={() => toggleTask(index)}
              />
              <span
                style={{
                  textDecoration: item.completed ? "line-through" : "none",
                }}
              >
                {item.text}
              </span>
              <button onClick={() => deleteTask(index)}>Delete</button>
            </li>
          );
        })}
      </ul>
    </>
  );
}

export default App;
