// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

// Importation des contrats OpenZeppelin nécessaires.
// Non reconnu sous visual studio code, il faut utiliser l'IDE Remix.io pour compiler ce code.
// https://remix.ethereum.org/

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

/** 
@dev Nebula42 (N42) - Token ERC20 sécurisé avec fonctions admin basiques.
Utilise OpenZeppelin pour la sécurité (ERC20, Ownable) et la conformité aux standards.*/
contract Nebula42 is ERC20, Ownable(msg.sender)
{
    uint8 private constant _DECIMALS = 18;
    uint256 private constant _TOTAL_SUPPLY = 1_000_000 * (10**_DECIMALS); // 1M tokens

    constructor() ERC20("Nebula42", "N42") 
    {
        _mint(msg.sender, _TOTAL_SUPPLY);
    }

/**   
@dev Mint des nouveaux tokens (réservé à l'owner).
@param to Adresse du destinataire.
@param amount Montant à minter (en unités de base, ex: 1 N42 = 10^18).*/
function mint(address to, uint256 amount) public onlyOwner 
{
    _mint(to, amount);
}

/**   
@dev Brûle des tokens (réduit l'offre totale).
@param amount Montant à brûler.*/
function burn(uint256 amount) public 
{
    _burn(msg.sender, amount);
}

/**   
@dev Renvoie le nombre de décimales du token (cf _DECIMALS).*/
  function decimals() public pure override returns (uint8) 
  {
      return _DECIMALS;
  }
}