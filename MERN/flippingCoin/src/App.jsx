function tossCoin() {
  return Math.random() > 0.5 ? "heads" : "tails";
}

function fiveHeadsSync() {
  let headsCount = 0;
  let attempts = 0;

  while (headsCount < 5) {
    attempts++;
    const result = tossCoin();
    console.log(result + " was flipped");
    if (result === "heads") {
      headsCount++;
    } else {
      headsCount = 0;
    }
  }
  return "It took " + attempts + " tries to flip five heads in a row.";
}

function fiveHeads() {
  return new Promise((resolve, reject) => {
    let headsCount = 0;
    let attempts = 0;

    function flip() {
      attempts++;
      const result = tossCoin();
      console.log(result + " was flipped");
      if (result === "heads") {
        headsCount++;
      } else {
        headsCount = 0;
      }

      if (headsCount === 5) {
        resolve("Five heads in a row after " + attempts + " tries!");
      } else if (attempts >= 100) {
        reject("No five heads in a row after 100 tries.");
      } else {
        setTimeout(flip, 0);
      }
    }

    setTimeout(flip, 0);
  });
}

async function runFiveHeads() {
  try {
    const res = await fiveHeads();
    console.log(res);
  } catch (err) {
    console.log(err);
  }
}

// Run once when the module loads, outside React's render function.
console.log(fiveHeadsSync());
console.log("This runs after fiveHeadsSync completes.");

fiveHeads()
  .then((res) => console.log(res))
  .catch((err) => console.log(err))
  .finally(() => {
    // Start the second example after the first so the logs stay separate.
    runFiveHeads();
    console.log("This runs before the async/await result.");
  });
console.log("This runs before the Promise result.");

function App() {
  return <p>Open the browser console (F12) to see the coin flips.</p>;
}

export default App;
