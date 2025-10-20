## 1. Blockchain choisi

J'ai choisi la blockchain d'Ethereum pour son large choix d'outils permettant la mise en place de smart contracts.
Ethereum étant à ma connaissance la première blockchain à populariser le système de "smart contract".

## 2. Type de token choisi

J'ai opté pour la création d'un token ERC20 nommé **Nebula42 (N42)**.
Un choix purement personnel, étant déjà lancé et intéressé par la cryptomonnaie je trouvais plus intéressant de découvrir comment créer un token ERC20. 

Il est important de comprendre la nuance entre un token ERC20 et un token ERC721.

Les tokens ERC20 sont des tokens fongibles, c'est-à-dire que chaque unité de token est interchangeable avec une autre unité du même token.
Quant aux tokens ERC721, ils sont non-fongibles, chaque token est unique et ne peut pas être échangé contre un autre token de la même collection c'est le principe de "NFT".

---

## 2. Environnement utilisé

Pour réaliser le développement et le déploiement de Nebula42, j'ai utilisé les outils et langage suivants :
- Solidity : Langage de programmation pour écrire des smart contracts sur Ethereum.
- Remix IDE : Environnement de développement en ligne pour Solidity.
- MetaMask : Portefeuille numérique pour interagir avec la blockchain Ethereum.
- Réseau de test Sepolia : Réseau de test Ethereum pour déployer et tester des smart contracts.
- https://www.alchemy.com/faucets/ethereum-sepolia : Pour obtenir des ETH de test sur le réseau Sepolia.
- OpenZeppelin : Bibliothèque de contrats intelligents sécurisés et standardisés.


## 3. Structure du projet

```plaintext
/
├── contracts/
│   └── Nebula42.sol2
├── deployment/
│   └── deployment.md
├── documentation/
│   └── documentation.md
└── README.md
