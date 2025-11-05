(define-constant contract-owner tx-sender)
(define-constant err-owner-only (err u100))
(define-constant err-not-found (err u101))
(define-constant err-already-paid (err u102))
(define-constant err-invalid-amount (err u103))

(define-map rent-payments
  { property-id: uint, tenant: principal, month: uint }
  { amount: uint, paid: bool, due-date: uint, paid-date: (optional uint) }
)

(define-map property-owners
  uint
  principal
)

(define-data-var payment-counter uint u0)

(define-public (register-property (property-id uint) (owner principal))
  (begin
    (asserts! (is-eq tx-sender contract-owner) err-owner-only)
    (ok (map-set property-owners property-id owner))
  )
)

(define-public (record-rent-due (property-id uint) (tenant principal) (month uint) (amount uint) (due-date uint))
  (let ((owner (unwrap! (map-get? property-owners property-id) err-not-found)))
    (asserts! (is-eq tx-sender owner) err-owner-only)
    (asserts! (> amount u0) err-invalid-amount)
    (ok (map-set rent-payments
      { property-id: property-id, tenant: tenant, month: month }
      { amount: amount, paid: false, due-date: due-date, paid-date: none }
    ))
  )
)

(define-public (mark-rent-paid (property-id uint) (tenant principal) (month uint) (paid-date uint))
  (let (
    (payment (unwrap! (map-get? rent-payments { property-id: property-id, tenant: tenant, month: month }) err-not-found))
    (owner (unwrap! (map-get? property-owners property-id) err-not-found))
  )
    (asserts! (is-eq tx-sender owner) err-owner-only)
    (asserts! (is-eq (get paid payment) false) err-already-paid)
    (ok (map-set rent-payments
      { property-id: property-id, tenant: tenant, month: month }
      { amount: (get amount payment), paid: true, due-date: (get due-date payment), paid-date: (some paid-date) }
    ))
  )
)

(define-read-only (get-rent-status (property-id uint) (tenant principal) (month uint))
  (map-get? rent-payments { property-id: property-id, tenant: tenant, month: month })
)

(define-read-only (get-property-owner (property-id uint))
  (map-get? property-owners property-id)
)
