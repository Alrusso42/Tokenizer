# 📄 Document de déploiement — Nebula42 (N42)

## 1. Présentation générale

Dans ce document, on va aborder les étapes nécessaires à la création et au déploiment d'un token ERC20 (ici Nebula42 - N42) sur la blockchain Ethereum, en utilisant le réseau de test Sepolia.

- Installation de MetaMask + création de compte + connexion au réseau Sepolia.
- Récuparation de fonds de test (ETH) via un faucet.
- Rédaction du smart contract en Solidity sur l'IDE Remix.
- Compilation du smart contract.
- Déploiement du smart contract sur le réseau Sepolia via MetaMask.
- Minting du token initial. (Création de tokens)
- Vérification du déploiement (sur Etherscan) et interaction avec le token.


## 2. Installation de MetaMask et connexion au réseau Sepolia

J'ai choisi d'utiliser l'extension Chrome de Metamask pour intéragir avec la blockchain Ethereum.
Il est également possible d'utiliser l'application Web directement, mais je l'ai trouvé moins intuitive quant à l'ajout du réseau Sepolia.

Pour installer l'extension MetaMask veuillez suivre ce lien : 
https://chromewebstore.google.com/detail/metamask/nkbihfbeogaeaoehlefnkodbefgpgknn?hl=fr&pli=1

Commencez par créer un nouveau portefeuille MetaMask en suivant les instructions, si vous n'en possédez pas déjà un.
Sinon connectez-vous en cliquant sur "J'ai déjà un portefeuille".

Une fois votre compte créé, allez dans les paramètres de MetaMask, puis "Réseaux" et cliquez sur "Ajouter un réseau personnalisé".
Renseignez l'ID de chaine suivant : 11155111.
MetaMask devrait alors vous proposer en nom de réseau "Sepolia" cliquez dessus pour que tous les champs soit automatiquement remplis, puis enregistrez.

## 3. Récupération de fonds de test (ETH) via un faucet

Maintenant que votre compte MetaMask est configuré pour le réseau Sepolia, vous aurez besoin de fonds en ETH de test pour payer les frais de déploiement du smart contract.

Il existait plusieurs façons d'obtenir des ETH de test mentionné dans le sujet, mais je n'ai pas réussi à les obtenir via ces méthodes.
J'ai donc utilisé le faucet d'Alchemy disponible à cette adresse : https://www.alchemy.com/faucets/ethereum-sepolia
Cela vous permets d'obtenir 0.1 Sepolia ETH toutes les 72 heures, en saisissant l'addresse de votre Wallet MetaMask précédemment créé.

⚠️ Alchemy nécessite de posséder au minimum 0.001 ETH sur votre compte pour pouvoir réclamer des ETH de test. Je ne vous recommande pas de mettre de l'argent réel pour réaliser ce projet, dans mon cas je l'ai fait car je possédais déjà des ETH. ⚠️


## 4. Rédaction du smart contract en Solidity sur l'IDE Remix

Vous pouvez accéder à l'IDE Remix en ligne à cette adresse : https://remix.ethereum.org/.
Remix propose directement un environnement de développement avec plusieurs fichiers, pour ma part je les ai tous supprimés pour repartir d'une base propre.

Je n'ai conservé que le dossier .deps, et le dossier contracts que j'ai vidé, puis j'ai créé un nouveau fichier nommé Nebula42.sol dans lequel j'ai rédigé le smart contract du token ERC20 en Solidity.

Concernant les normes vous pouvez vous référer à la documentation officielle d'Ethereum : https://ethereum.org/en/developers/docs/standards/tokens/erc-20/.

J'ai choisi d'utiliser également la bibliothèque OpenZeppelin pour bénéficier de contrats intelligents sécurisés et standardisés.
Vous pouvez également consulter leur documentation officielle : https://docs.openzeppelin.com/contracts/4.x/.

## 5. Compilation du smart contract

Une fois le smart contract rédigé, il faut le compiler.
Pour cela, dans le menu à gauche de l'IDE Remix, cliquez sur l'onglet "Solidity Compiler" (icône avec un "S").
Notez quelque part la version du compilateur utilisée, elle sera nécessaire pour la vérification du smart contract plus tard.
J'ai pour ma part utilisé la version 0.8.20.
Une fois compilé allez dans l'onglet "Compilation Details" et copier le contenu de COMPILATEURINPUT, sauvegardez le contenu dans un fichier JSON, il sera également nécessaire pour la vérification du smart contract plus tard.

## 6. Déploiement du smart contract sur le réseau Sepolia via MetaMask

Si votre compilation s'est bien déroulé, dans le menu à gauche juste en dessous de celui du Solidity Compiler, vous trouverez l'onglet "Deploy & Run Transactions".

Dans environnement, sélectionnez Browser Extension, Injected Provider - MetaMask.
Saisissez ensuite l'addresse de votre compte créé dans l'étape 1 dans "Account".
Vous pouvez laisser les champs par défaut pour la partie Gas Limit.

Vérifiez ensuite que le nom du contract correspond à celui que vous avez rédigé.

Vous pouvez maintenant cliquer sur "Deploy" pour déployer le smart contract.

## 7. Minting du token initial
Dans le cas de mon smart contract, le minting initial est effectué dans le constructeur du contrat lors du déploiement.
Mais dans l'interface de Remix, vous pouvez également interagir avec les fonctions du smart contract une fois déployé.
Il suffit de sélectionner le contrat déployé dans la section "Deployed Contracts" pour voir les fonctions disponibles.

Cependant pour l'instant vous ne verrez pas votre token dans MetaMask, il faut d'abord l'ajouter manuellement en utilisant l'adresse du contrat déployé. Dans MetaMask, allez dans l'onglet "Tokens" puis cliquez sur "Import token" et saisissez l'addresse du contrat.
Normalement MetaMask devrait automatiquement remplir les autres champs (symbole, décimales).

Validez l'import et félicitations, vous devriez maintenant voir votre solde de votre token dans MetaMask !

## 8. Vérification du déploiement (sur Etherscan) et interaction avec le token
Rendez-vous sur https://sepolia.etherscan.io/ et recherchez l'addresse de votre contrat déployé, ou via le nom de votre Token.

Une fois sur la page de votre contract, cliquez sur l'onglet "Contract" puis "Verify and Publish".
Pour le Compiler type, cela va dépendre de comment est structure votre contrat.
Dans mon cas il est développé en Solidity avec des imports, je sélectionne donc Solidity JSON File
Dans le compiler version, sélectionnez la même version que celle utilisée dans Remix pour compiler le contrat. (Etape 5)
Pour le License type, vous êtes libre de mettre ce que vous voulez, j'ai choisi "MIT".
Cochez ensuite la case "I agree to the terms of service" puis cliquez sur "Continue".

Vous allez maintenant devoir copier/coller le code source de votre smart contract dans le champ "Solidity Contract Code", puis sélectionnr les options de compilation utilisées, ainsi que télécharger le fichier JSON sauvegardé dans la partie compilation (étape 5).

Validez et attendez quelques instants, votre contrat devrait maintenant être vérifié et publié sur Etherscan.