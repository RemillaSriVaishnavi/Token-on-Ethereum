// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

/// @title Simple ERC-20 style token (state variables + constructor)
contract MyToken {
    // --- Token metadata ---
    string public name = "MyToken";    // token name, readable by everyone
    string public symbol = "MTK";      // token symbol
    uint8 public decimals = 18;        // number of decimals (commonly 18)
    uint256 public totalSupply;        // total supply (including decimals)

    // --- Balances mapping ---
    // Use a private mapping for storage, and expose a public getter function.
    // This follows common ERC-20 practice and avoids accidental direct writes.
    mapping(address => uint256) private _balances;

    // If you prefer a public mapping (auto getter), you could do:
    // mapping(address => uint256) public balanceOf;
    // But using a private mapping + public function is more flexible (and standard).

    // --- Allowance mapping (owner => (spender => amount)) ---
    mapping(address => mapping(address => uint256)) private _allowances;

    // Note: If you declared `mapping(address => mapping(address => uint256)) public allowance;`
    // the compiler would create a getter named `allowance(owner, spender)` automatically.
    // Using private mapping + function allows you to name the function `allowance` too.

    // --- Events (declared here because they relate to state changes later) ---
    event Transfer(address indexed from, address indexed to, uint256 value);
    event Approval(address indexed owner, address indexed spender, uint256 value);

    /// @notice Constructor: set total supply and assign entire supply to deployer
    /// @param _initialSupply The "human" initial total before applying decimals (e.g., 1_000_000)
    constructor(uint256 _initialSupply) {
        // Multiply by 10 ** decimals so `_initialSupply` is in token units (with decimals)
        totalSupply = _initialSupply * (10 ** uint256(decimals));

        // Assign all tokens to the deployer
        _balances[msg.sender] = totalSupply;

        // Emit a transfer event from zero address to indicate minting
        emit Transfer(address(0), msg.sender, totalSupply);
    }

    // --- Public getter to read a balance (standard ERC-20 signature) ---
    function balanceOf(address account) external view returns (uint256) {
        return _balances[account];
    }

    // --- Public getter for allowance (standard ERC-20 signature) ---
    function allowance(address owner, address spender) external view returns (uint256) {
        return _allowances[owner][spender];
    }

    // (Transfer / approve / transferFrom functions would come next.)
    function transfer(address to, uint256 amount) external returns (bool) {
    require(_balances[msg.sender] >= amount, "Not enough balance");
    require(to != address(0), "Cannot transfer to zero address");

    // Step 1: Update balances
    _balances[msg.sender] -= amount;
    _balances[to] += amount;

    // Step 2: Emit Transfer event
    emit Transfer(msg.sender, to, amount);

    return true;
    }
    function approve(address spender, uint256 amount) external returns (bool) {
    _allowances[msg.sender][spender] = amount;

    // Emit Approval event
    emit Approval(msg.sender, spender, amount);

    return true;
    }
    function transferFrom(address from, address to, uint256 amount) external returns (bool) {
    require(to != address(0), "Cannot transfer to zero address");        // Step 1: Validate recipient
    require(_balances[from] >= amount, "Insufficient balance");          // Step 2: Validate owner balance
    require(_allowances[from][msg.sender] >= amount, "Allowance exceeded"); // Step 3: Validate allowance

    _balances[from] -= amount;       // Step 4: Subtract from owner
    _balances[to] += amount;         // Step 5: Add to recipient
    _allowances[from][msg.sender] -= amount; // Step 6: Decrease allowance

    emit Transfer(from, to, amount); // Step 7: Emit event

    return true;                     // Step 8: Return success
    }

    // Optional helper: explicit getter for total supply
function getTotalSupply() public view returns (uint256) {
    return totalSupply;
}

// Optional helper: return token metadata in a single call
function getTokenInfo() public view returns (string memory, string memory, uint8, uint256) {
    return (name, symbol, decimals, totalSupply);
}

}
