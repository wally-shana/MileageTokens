
;; title: MileageTokens
;; version: 1.0.0
;; summary: A fungible token smart contract for airline frequent flyer rewards
;; description: MileageTokens enables airlines to issue blockchain-based mileage rewards
;;              that can be transferred, redeemed, and managed on the Stacks blockchain.

;; traits
;; SIP-010 compliant fungible token (trait implementation handled by standard functions)

;; token definitions
(define-fungible-token mileage-token)

;; constants
(define-constant CONTRACT_OWNER tx-sender)
(define-constant ERR_OWNER_ONLY (err u100))
(define-constant ERR_INSUFFICIENT_BALANCE (err u101))
(define-constant ERR_UNAUTHORIZED (err u102))
(define-constant ERR_INVALID_AMOUNT (err u103))
(define-constant ERR_INVALID_RECIPIENT (err u104))
(define-constant TOKEN_NAME "MileageTokens")
(define-constant TOKEN_SYMBOL "MILE")
(define-constant TOKEN_DECIMALS u6)

;; data vars
(define-data-var contract-owner principal CONTRACT_OWNER)
(define-data-var token-uri (optional (string-utf8 256)) none)
(define-data-var total-supply uint u0)

;; data maps
(define-map authorized-minters principal bool)
(define-map user-balances principal uint)

;; public functions

;; SIP-010 Standard Functions
(define-public (transfer (amount uint) (from principal) (to principal) (memo (optional (buff 34))))
  (begin
    (asserts! (or (is-eq from tx-sender) (is-eq from contract-caller)) ERR_UNAUTHORIZED)
    (asserts! (> amount u0) ERR_INVALID_AMOUNT)
    (asserts! (not (is-eq from to)) ERR_INVALID_RECIPIENT)
    (asserts! (>= (ft-get-balance mileage-token from) amount) ERR_INSUFFICIENT_BALANCE)
    
    (try! (ft-transfer? mileage-token amount from to))
    (print {action: "transfer", from: from, to: to, amount: amount, memo: memo})
    (ok true)
  )
)

(define-public (get-name)
  (ok TOKEN_NAME)
)

(define-public (get-symbol)
  (ok TOKEN_SYMBOL)
)

(define-public (get-decimals)
  (ok TOKEN_DECIMALS)
)

(define-public (get-balance (user principal))
  (ok (ft-get-balance mileage-token user))
)

(define-public (get-total-supply)
  (ok (var-get total-supply))
)

(define-public (get-token-uri)
  (ok (var-get token-uri))
)

;; Administrative Functions
(define-public (set-token-uri (uri (string-utf8 256)))
  (begin
    (asserts! (is-eq tx-sender (var-get contract-owner)) ERR_OWNER_ONLY)
    (ok (var-set token-uri (some uri)))
  )
)

(define-public (add-authorized-minter (minter principal))
  (begin
    (asserts! (is-eq tx-sender (var-get contract-owner)) ERR_OWNER_ONLY)
    (ok (map-set authorized-minters minter true))
  )
)

(define-public (remove-authorized-minter (minter principal))
  (begin
    (asserts! (is-eq tx-sender (var-get contract-owner)) ERR_OWNER_ONLY)
    (ok (map-delete authorized-minters minter))
  )
)

(define-public (transfer-ownership (new-owner principal))
  (begin
    (asserts! (is-eq tx-sender (var-get contract-owner)) ERR_OWNER_ONLY)
    (ok (var-set contract-owner new-owner))
  )
)

;; Mileage Token Specific Functions
(define-public (mint-miles (recipient principal) (amount uint))
  (begin
    (asserts! (or 
      (is-eq tx-sender (var-get contract-owner))
      (default-to false (map-get? authorized-minters tx-sender))
    ) ERR_UNAUTHORIZED)
    (asserts! (> amount u0) ERR_INVALID_AMOUNT)
    
    (try! (ft-mint? mileage-token amount recipient))
    (var-set total-supply (+ (var-get total-supply) amount))
    (print {action: "mint", recipient: recipient, amount: amount, minter: tx-sender})
    (ok true)
  )
)

(define-public (burn-miles (amount uint))
  (begin
    (asserts! (> amount u0) ERR_INVALID_AMOUNT)
    (asserts! (>= (ft-get-balance mileage-token tx-sender) amount) ERR_INSUFFICIENT_BALANCE)
    
    (try! (ft-burn? mileage-token amount tx-sender))
    (var-set total-supply (- (var-get total-supply) amount))
    (print {action: "burn", burner: tx-sender, amount: amount})
    (ok true)
  )
)

(define-public (reward-miles (recipient principal) (amount uint) (flight-number (string-ascii 10)))
  (begin
    (asserts! (or 
      (is-eq tx-sender (var-get contract-owner))
      (default-to false (map-get? authorized-minters tx-sender))
    ) ERR_UNAUTHORIZED)
    (asserts! (> amount u0) ERR_INVALID_AMOUNT)
    
    (try! (ft-mint? mileage-token amount recipient))
    (var-set total-supply (+ (var-get total-supply) amount))
    (print {action: "reward", recipient: recipient, amount: amount, flight: flight-number, airline: tx-sender})
    (ok true)
  )
)

;; read only functions
(define-read-only (get-contract-owner)
  (var-get contract-owner)
)

(define-read-only (is-authorized-minter (user principal))
  (default-to false (map-get? authorized-minters user))
)

(define-read-only (get-balance-of (user principal))
  (ft-get-balance mileage-token user)
)

;; private functions
;; None needed for this implementation

;; Initialize the contract
(begin
  (map-set authorized-minters CONTRACT_OWNER true)
  (print {action: "contract-deployed", owner: CONTRACT_OWNER})
)
