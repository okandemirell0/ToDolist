
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract ToDo{
    struct todo{
        string text;
        bool completed;
    }
todo[] public todoList;
address public owner;
constructor(){
    owner = msg.sender;
}
modifier onlyOwner(){
    require(msg.sender == owner);
    _;
}
function  addText(string memory _text ) external  onlyOwner{
    todoList.push(todo(_text , false));

}
function get(uint256 _index) public  view returns (string memory text , bool completed ) {
    todo storage todos = todoList[_index];
    return (todos.text , todos.completed);
}
function toggleCompleted(uint _index) external onlyOwner{
    todoList[_index].completed = !todoList[_index].completed;
    }





















}
