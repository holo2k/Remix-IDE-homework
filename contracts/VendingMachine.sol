// SPDX-License-Identifier: GPL-3.0
pragma solidity >=0.7.0 <0.9.0;

contract VendingMachine {
    address public owner;
    uint public itemCount;
    mapping(uint => uint) public itemPrices;

    constructor() {
        owner = msg.sender;
        itemCount = 100;
    }

    function getVendingMachineBalance() public view returns (uint) {
        return itemCount;
    }

    function purchase(uint quantity, uint itemIndex) public payable {
        require(quantity <= itemCount, "Not enough items");
        require(msg.value >= itemPrices[itemIndex] * quantity, "Not enough ether");
        itemCount -= quantity;
    }

    function refill(uint quantity) public {
        require(msg.sender == owner, "Only owner can refill");
        itemCount += quantity;
    }
}