# Guide de dépannage RevenueCat - Error 1

## Problème
```
ERROR: 🍎‼️ Error fetching offerings - The operation couldn't be completed. 
(RevenueCat.OfferingsManager.Error error 1.)
```

Cette erreur signifie que RevenueCat ne peut pas récupérer les produits depuis App Store Connect.

## Causes possibles

### 1. Produits non approuvés dans App Store Connect
- Les produits doivent être dans l'état **"Prêt à soumettre"** ou **"Approuvé"**
- Les produits en attente ou rejetés ne peuvent pas être récupérés

### 2. Identifiants de produits ne correspondent pas
- Les Product IDs dans RevenueCat doivent correspondre **exactement** à ceux dans App Store Connect
- Vérifiez la casse (majuscules/minuscules)
- Vérifiez les espaces et caractères spéciaux

### 3. Bundle ID mismatch
- Bundle ID actuel : `com.bug.finder.ai`
- Vérifiez que ce Bundle ID correspond à celui configuré dans :
  - App Store Connect
  - RevenueCat dashboard

### 4. Produits non ajoutés à l'offering
- Vérifiez que les produits sont bien ajoutés à l'offering **"unlimited"** dans RevenueCat
- L'offering doit être marqué comme **"Current"** si c'est l'offering par défaut

### 5. Pas de fichier StoreKit Configuration pour les tests
- Pour tester localement, vous devez créer un fichier StoreKit Configuration
- Voir section ci-dessous

## Solutions

### Solution 1 : Vérifier App Store Connect

1. Allez dans App Store Connect → Votre app → Fonctionnalités → Achats intégrés
2. Vérifiez que vos produits sont créés et dans l'état **"Prêt à soumettre"**
3. Notez les **Product IDs exacts** (ex: `com.bug.finder.ai.weekly`, `com.bug.finder.ai.yearly`)

### Solution 2 : Vérifier RevenueCat Dashboard

1. Allez dans RevenueCat Dashboard → Products
2. Vérifiez que les Product IDs correspondent **exactement** à ceux dans App Store Connect
3. Allez dans Offerings → "unlimited"
4. Vérifiez que les deux produits sont bien ajoutés :
   - Un produit avec Package Type: **Weekly** ($WEEKLY)
   - Un produit avec Package Type: **Annual** ($ANNUAL)

### Solution 3 : Créer un fichier StoreKit Configuration (pour tests locaux)

1. Ouvrez Xcode
2. File → New → File → StoreKit Configuration File
3. Nommez-le `Products.storekit`
4. Ajoutez vos produits avec les mêmes Product IDs que dans App Store Connect
5. Dans le schéma de build, allez dans Run → Options → StoreKit Configuration
6. Sélectionnez votre fichier `Products.storekit`

### Solution 4 : Vérifier le Bundle ID

Dans Xcode :
1. Sélectionnez le projet → Target → General
2. Vérifiez que le Bundle Identifier est `com.bug.finder.ai`
3. Vérifiez que c'est le même dans App Store Connect

## Checklist de vérification

- [ ] Produits créés dans App Store Connect avec état "Prêt à soumettre"
- [ ] Product IDs dans RevenueCat correspondent exactement à App Store Connect
- [ ] Bundle ID correspond (`com.bug.finder.ai`)
- [ ] Produits ajoutés à l'offering "unlimited" dans RevenueCat
- [ ] Package Types corrects ($WEEKLY et $ANNUAL)
- [ ] Fichier StoreKit Configuration créé pour les tests (optionnel mais recommandé)

## Test sur appareil physique

⚠️ **Important** : Certaines versions d'iOS ont des problèmes connus avec StoreKit dans le simulateur. 
Il est recommandé de tester sur un **appareil physique** connecté à un compte de test Sandbox.

## Logs améliorés

Le code a été amélioré pour afficher plus d'informations de debug. Regardez les logs dans la console pour voir :
- Les offerings disponibles
- Les packages dans chaque offering
- Les Product IDs
- Les erreurs détaillées

## Support

Si le problème persiste après avoir vérifié tous les points ci-dessus :
1. Vérifiez les logs détaillés dans la console
2. Contactez le support RevenueCat avec les logs
3. Vérifiez la documentation RevenueCat : https://rev.cat/why-are-offerings-empty

