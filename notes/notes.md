# Notes for me to learn and set up

```bash
npm create vite@latest frontend
```

React > TypeScript > ESLint > No Vite Devtools
**Linter**: A tool that reads your code without running it
Vite Development Server (build tool + dev server)

installing MUI (frontend)

```bash
npm install @mui/material @emotion/react @emotion/styled @mui/icons-material
```
this is to install MUI

```bash
npm run dev
```



# Typescript:

`videos i watch`:
[TypeScript Crash Course 2027: Everything You Need to Know](https://www.youtube.com/watch?v=NNS4a9_nY44)

- adds "type" and safety type checking to JS

infernce: typescript figures out your type
annotation: you give the type to ts



```typescript
function d
```

- a `literal` type allows exactly one value
- the use of `|` allows you to combine types

```ts
type Status = 'todo' | 'done'; // this creates your own type

function setStatus(status: Status) {
    console.log(`Status is now ${status}`);
}

setStatus('done'); // this is fine
setStatus('dne'); // compiler will get angry
```

### TS: Type Alias

```typescript
type Status = 'todo' | 'done';

type Task = {
  id: number;
  title: string;
  status: Status;
  notes?: string; // optional
};

const task: Task = { id: 1, title: 'Learn TypeScript', status: 'todo' };

const tasks: Task[] = [
  task,
  { id: 2, title: 'Build app', status: 'done', notes: 'Shipped!' },
];
```

### TS: Interfaces
```typescript

type Status = 'todo' | 'done';

interface Task {
    id: number;
    title: string;
    status: Status;
    notes?: string;
}

type TaskWithDue = Task & {due : string}; // (&) intersection of types
// or i can do this:
interface TaskWithDue extends Task {due: string}

const report: TaskWithDue = {
    id: 4, title: 'Send the report', status: 'todo', due: 'Friday', // needs this
};

```


### TS: function:

```ts
function makeTask(title: string, notes?: string): Task {
    return {id: tasks.length + 1, title, status: 'todo', notes,};
}

// (___: type ___: type): returnType
```

#### function narrowing:
```ts
function formatId(id: string | number) {
  if (typeof id === 'string') {
    return id.toUpperCase();
  }
  return `#${id}`;
}
```

Types only exisits **before the code runs**
API calls: check it first

```typescript
const data: unknown = JSON.parse(text);
if (
    typeof data === 'object' && data!== null && 'title' in data
) {
    console.log(data.title);
}
else {
    console.log("That is not a task");
}
``` 
-able to use `zod` a typescript library to help check during run-time

### Type Generics

```typescript
function first<T>(items: T[]) : T | undefined {
    return items[0];
}

const firstTask = first
```

```typescript
type NewTask = Omit<Task, 'id'>; // remove the 'id' field from the structure

const changes: Partial<Task> = {status: 'done',}; // makes it optional
```



