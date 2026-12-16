package com.evoting.exception;

/**
 * Thrown when a submitted vote matches an already-recorded transactionId
 * (derived from SHA-256(cardBurnProof)). Mapped to HTTP 409 Conflict so the
 * terminal's Write-Ahead Log deletes its local BURNED slot instead of
 * quarantining an already-counted ballot.
 */
public class DuplicateVoteException extends RuntimeException {
    private final String transactionId;

    public DuplicateVoteException(String transactionId, String message) {
        super(message);
        this.transactionId = transactionId;
    }

    public String getTransactionId() {
        return transactionId;
    }
}
