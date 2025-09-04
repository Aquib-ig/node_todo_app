const express = require("express");
const app = express();
const PORT = 3000;

//Middleware to parse json
app.use(express.json());

//Temporary in-memory storage (restart will reset this)
let todos = [
  { id: 1, title: "Learn Node.js", completed: false },
  { id: 2, title: "Build API", completed: false },
];
let nextId = 3;

//Routes

// app.get("/", (req,res)=>{
//     res.send("Todo API")
// });

//GET all todos
app.get("/todos", (req, res) => {
  res.json(todos);
});

//GET one todo
app.get("/todos/:id", (req, res) => {
  const id = parseInt(req.params.id);
  const todo = todos.find((t) => t.id === id);

  if (!todo) {
    return res.status(404).json({ message: "Todo not found" });
  }

  res.json(todo);
});

//CREATE a new todo
app.post("/todos", (req, res) => {
  const { title } = req.body;
  if (!title) {
    return res.status(400).json({ message: "Title is required" });
  }
  const newTodo = {
    id: nextId++,
    title: title,
    completed: false,
  };
  todos.push(newTodo);
  res.status(201).json(newTodo);
});

//UPDATE a todo (mark as completed)
app.put("/todos/:id", (req, res) => {
  const id = parseInt(req.params.id);
  const { title, completed } = req.body || {}; // Add fallback

  const todoIndex = todos.findIndex((t) => t.id === id);

  if (todoIndex === -1) {
    return res.status(404).json({ message: "Todo not found" });
  }

  if (title) todos[todoIndex].title = title;
  if (completed !== undefined) todos[todoIndex].completed = completed;

  res.json(todos[todoIndex]);
});

app.delete("/todos/:id", (req, res) => {
  const id = parseInt(req.params.id);
  const todoIndex = todos.findIndex((t) => t.id === id);

  if (todoIndex === -1) {
    return res.status(404).json({ message: "Todo not found" });
  }
  todos.splice(todoIndex, 1);
  res.json({ message: "Todo deleted successfully" });
});

//Start Server
app.listen(PORT, "0.0.0.0", () => {
  console.log(`Server running on http://0.0.0.0:${PORT}`);
  console.log(`Access from phone: http://YOUR_IP:${PORT}`);
});
