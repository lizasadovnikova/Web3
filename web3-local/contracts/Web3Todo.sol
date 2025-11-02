// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract Web3Todo {
    struct Task {
        uint256 id;
        string title;
        bool done;
        address owner;
    }

    uint256 public nextId;
    mapping(uint256 => Task) public tasks;
    uint256[] private taskIds;

    event TaskCreated(uint256 id, string title, address owner);
    event TaskToggled(uint256 id, bool done);
    event TaskDeleted(uint256 id);

    function createTask(string calldata title) external {
        require(bytes(title).length > 0, "Empty title");
        uint256 id = ++nextId;
        tasks[id] = Task(id, title, false, msg.sender);
        taskIds.push(id);
        emit TaskCreated(id, title, msg.sender);
    }

    function toggleTask(uint256 id) external {
        Task storage t = tasks[id];
        require(t.id != 0, "No task");
        require(t.owner == msg.sender, "Not your task");
        t.done = !t.done;
        emit TaskToggled(id, t.done);
    }

    function deleteTask(uint256 id) external {
        Task storage t = tasks[id];
        require(t.id != 0, "No task");
        require(t.owner == msg.sender, "Not your task");
        delete tasks[id];
        for (uint256 i = 0; i < taskIds.length; i++) {
            if (taskIds[i] == id) {
                taskIds[i] = taskIds[taskIds.length - 1];
                taskIds.pop();
                break;
            }
        }
        emit TaskDeleted(id);
    }

    function getAllTasks() external view returns (Task[] memory) {
        Task[] memory list = new Task[](taskIds.length);
        for (uint256 i = 0; i < taskIds.length; i++) {
            list[i] = tasks[taskIds[i]];
        }
        return list;
    }
}
