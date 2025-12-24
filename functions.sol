// SPDX-License-Identifier: MIT

pragma solidity ^0.8.18;

contract SimpleStorage{
    // favouriteNumber gets initialized to 0 if no value is assigned to it
    uint256 public favouriteNumber; //0
        uint256 testVar=5;

    function store (uint256 _favouriteNumber) public{
        favouriteNumber = _favouriteNumber;
    }
    struct Person{
        uint256 favouriteNumber;
        string name;
    }
    // i/p - 0x6080604052348015600e575f5ffd5b5060d980601a5f395ff3fe6080604052348015600e575f5ffd5b50600436106026575f3560e01c80636057361d14602a575b5f5ffd5b60406004803603810190603c9190607d565b6042565b005b805f8190555050565b5f5ffd5b5f819050919050565b605f81604f565b81146068575f5ffd5b50565b5f813590506077816058565b92915050565b5f60208284031215608f57608e604b565b5b5f609a84828501606b565b9150509291505056fea2646970667358221220bf0171fbed94f15c029a6aa79f0dcc7194ea6e8608826570a2d9f9da50c1778764736f6c634300081e0033
    function something () public{ 
        
        favouriteNumber =9;
    }
    
    //dynammic array
    Person[] public listOfPeople;
    //static array
    Person[7] public staticListOfPeople;
    function retrieve() public view returns (uint256){
        return favouriteNumber;
    }
    
    // when we use view and pure we don't need to spend gas
    // we can call these up without having the need to spend transactions
    // store can is sending the transaction 
    // retrieve is actually making a call but not sending the transaction 

}