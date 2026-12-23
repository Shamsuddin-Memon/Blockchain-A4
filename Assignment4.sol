
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract StudentManagement {

    // Define Student Structure
    struct Student {
        uint id;
        string name;
        uint age;
        string department;
    }

    // Store student information using student ID
    mapping(uint => Student) private students;

    // Track whether a student exists
    mapping(uint => bool) private studentExists;

    // Function to add a new student
    function addStudent(
        uint _id,
        string memory _name,
        uint _age,
        string memory _department
    ) public {

        require(!studentExists[_id], "Student already exists");

        students[_id] = Student(
            _id,
            _name,
            _age,
            _department
        );

        studentExists[_id] = true;
    }

    // Function to update an existing student
    function updateStudent(
        uint _id,
        string memory _name,
        uint _age,
        string memory _department
    ) public {

        require(studentExists[_id], "Student does not exist");

        students[_id].name = _name;
        students[_id].age = _age;
        students[_id].department = _department;
    }

    // Function to retrieve student information
    function getStudent(uint _id)
        public
        view
        returns (
            uint,
            string memory,
            uint,
            string memory
        )
    {
        require(studentExists[_id], "Student does not exist");

        Student memory student = students[_id];

        return (
            student.id,
            student.name,
            student.age,
            student.department
        );
    }
}
