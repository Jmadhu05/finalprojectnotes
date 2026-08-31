import { useState } from "react";

export default function App(){
  const[student,setstudent]=useState([])
  const[name,setname]=useState("")

  function addstudent(){
    if (name=== "") return 
    const newstudent={
      id :Date.now(),
      name:name
    }

    setstudent([...student,newstudent])
    setname("")



    function editstudent(student){
      setname(student.name)
    }
  }
  return (
    <>
     <h1>Create</h1>
     <input type="text" 
     placeholder="Enter your name "
     value={name}
     onChange={(e)=>setname(e.target.value)}/>

     <button onClick={addstudent}>Add Name</button>

     <ul>
      {student.map((student) =>(
        <li key={student.id}> {student.name}
        <button onClick={()=>editstudent(student)}>Edit</button>
        </li>

      ))}
     </ul>
    </>
  )
}