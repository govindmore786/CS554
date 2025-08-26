// SPDX-License-Identifier: MIT
pragma solidity >=0.8.2 <0.9.0;

contract EthTransfer {
    address public owner;

    constructor() {
        owner = msg.sender; // Contract deployer becomes the owner
    }

    // Function to deposit ETH into the contract
    receive() external payable {}

    // Check contract balance
    function getBalance() public view returns (uint) {
        return address(this).balance;
    }

    // Function to transfer ETH from contract to a given address
    function transferEth(address payable _to, uint _amount) public {
        require(msg.sender == owner, "Illegal access");
        require(address(this).balance >= _amount, "Insufficient amount");

        (bool success, ) = _to.call{value: _amount}("");
        require(success, "Transfer failed");
    }
}
