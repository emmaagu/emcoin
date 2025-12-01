;; title: emcoin
;; version: 1.0.0
;; summary: Fungible token for the emcoin project.
;; description: Emcoin is a simple fungible token for experimentation and local development with Clarinet.

;; ----------------------------
;; Token definition
;; ----------------------------

(define-fungible-token emcoin)

;; ----------------------------
;; Constants
;; ----------------------------

(define-constant TOKEN-NAME "Emcoin")
(define-constant TOKEN-SYMBOL "EMC")
(define-constant TOKEN-DECIMALS u6)

;; Maximum supply of Emcoin (in the smallest unit, taking decimals into account).
;; Adjust this value as needed for your use-case.
(define-constant TOKEN-MAX-SUPPLY u1000000000000000)

;; Admin address that is allowed to mint new tokens.
;; By default this is set to the first Clarinet simnet wallet. Change this as needed.
(define-constant CONTRACT-OWNER 'ST3J2GVMMM2R07ZFBJDWTYEYAR8FZH5WKDTFJ9AHA)

;; ----------------------------
;; Data variables
;; ----------------------------

;; Tracks the total supply of emcoin that has been minted.
(define-data-var total-supply uint u0)

;; ----------------------------
;; Error codes
;; ----------------------------

(define-constant ERR-NOT-OWNER u100)
(define-constant ERR-ZERO-AMOUNT u101)
(define-constant ERR-MAX-SUPPLY-EXCEEDED u102)
(define-constant ERR-NOT-SENDER u103)

;; ----------------------------
;; Public functions
;; ----------------------------

;; Mint new emcoin to a recipient. Only the contract owner may call this.
(define-public (mint (amount uint) (recipient principal))
  (begin
    ;; Only contract owner can mint
    (asserts! (is-eq tx-sender CONTRACT-OWNER) (err ERR-NOT-OWNER))
    ;; Disallow zero mints
    (asserts! (> amount u0) (err ERR-ZERO-AMOUNT))

    (let (
      (current-supply (var-get total-supply))
      (new-supply (+ current-supply amount))
    )
      ;; Enforce a maximum supply cap
      (asserts! (<= new-supply TOKEN-MAX-SUPPLY) (err ERR-MAX-SUPPLY-EXCEEDED))

      ;; Mint tokens to the recipient
      (try! (ft-mint? emcoin amount recipient))

      ;; Update total supply
      (var-set total-supply new-supply)

      (ok amount)
    )
  )
)

;; Transfer tokens from the sender to a recipient.
;; The tx-sender must match the provided `sender` argument.
(define-public (transfer (amount uint)
                         (sender principal)
                         (recipient principal))
  (begin
    (asserts! (> amount u0) (err ERR-ZERO-AMOUNT))
    ;; Require that the declared sender authorizes the transaction
    (asserts! (is-eq tx-sender sender) (err ERR-NOT-SENDER))

    ;; Delegate to the built-in fungible token transfer helper
    (ft-transfer? emcoin amount sender recipient)
  )
)

;; ----------------------------
;; Read-only functions
;; ----------------------------

;; Get the name of the token.
(define-read-only (get-name)
  (ok TOKEN-NAME)
)

;; Get the symbol of the token.
(define-read-only (get-symbol)
  (ok TOKEN-SYMBOL)
)

;; Get the decimals of the token.
(define-read-only (get-decimals)
  (ok TOKEN-DECIMALS)
)

;; Get the total supply of emcoin that has been minted.
(define-read-only (get-total-supply)
  (ok (var-get total-supply))
)

;; Get the balance of a given principal.
(define-read-only (get-balance (owner principal))
  (ok (ft-get-balance emcoin owner))
)
