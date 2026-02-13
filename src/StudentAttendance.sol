// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract StudentAttendance {

    // 1. Define Student struct
    struct Student {
        string name;
        uint256 age;
        bool present;
    }

    // 2. State variable: array of students
    Student[] public students;

    // 3. Events
    event StudentAdded(uint256 indexed studentId, string name, uint256 age);
    event AttendanceUpdated(uint256 indexed studentId, bool present);

    // 4. Add new student
    function addStudent(string memory _name, uint256 _age) public {
        students.push(Student({
            name: _name,
            age: _age,
            present: false
        }));

        uint256 studentId = students.length - 1;

        emit StudentAdded(studentId, _name, _age);
    }

    // 5. Update attendance
    function updateAttendance(uint256 _studentId, bool _present) public {
        require(_studentId < students.length, "Student does not exist");

        students[_studentId].present = _present;

        emit AttendanceUpdated(_studentId, _present);
    }
}
