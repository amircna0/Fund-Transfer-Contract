// SPDX-License-Identifier: MIT

pragma solidity ^0.8.18 ;

contract fundme{
    receive() external payable { }
    
    fallback() external payable{ }

    function getbalance () public view returns(uint256){
        return address(this).balance ;
    } 
    function seneth () public payable  {
        uint256 x ; 
        x++;
    }
    function transfer(address payable to , uint256 amount) public returns(bool){
        if (amount <= getbalance()){
            to.transfer(amount); 
            return true; 
        }else {
            return false ;
        }
    }
}