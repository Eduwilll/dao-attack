// SPDX-License-Identifier: MIT
pragma solidity ^0.8.13;

/// @notice Minimal vulnerable DAO-like contract used for reproducing reentrancy
contract VulnerableDAO {
    mapping(address => uint256) public balances;
    event WithdrawCalled(address who, uint256 bal);

    /// @notice donate Ether and get internal balance
    function donate() external payable {
        require(msg.value > 0, "no value");
        balances[msg.sender] += msg.value;
    }

    /// @notice Flawed withdraw: sends funds before zeroing the balance
    function withdraw() external {
        uint256 bal = balances[msg.sender];
        require(bal > 0, "no balance");

        emit WithdrawCalled(msg.sender, bal);

        // Vulnerable ordering: external call before state update
        (bool ok, ) = msg.sender.call{value: bal}("");
        require(ok, "send failed");

        // State update after the external call enables reentrancy
        balances[msg.sender] = 0;
    }

    // Helper to read contract balance
    function totalBalance() external view returns (uint256) {
        return address(this).balance;
    }
}
