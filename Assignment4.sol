// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract StudentRecord {

    struct Student {
        uint id;
        string name;
        uint age;
        string department;
    }

    mapping(uint => Student) public studentList;

    // Add a new student
    function addStudent(
        uint id,
        string memory name,
        uint age,
        string memory department
    ) public {
        require(studentList[id].id == 0, "Student already registered");

        studentList[id] = Student(
            id,
            name,
            age,
            department
        );
    }

    // Modify student details
    function editStudent(
        uint id,
        string memory name,
        uint age,
        string memory department
    ) public {
        require(studentList[id].id != 0, "Student not found");

        studentList[id].name = name;
        studentList[id].age = age;
        studentList[id].department = department;
    }

    // Get student details
    function viewStudent(uint id)
        public
        view
        returns (uint, string memory, uint, string memory)
    {
        require(studentList[id].id != 0, "Student not found");

        Student memory s = studentList[id];

        return (
            s.id,
            s.name,
            s.age,
            s.department
        );
    }
}