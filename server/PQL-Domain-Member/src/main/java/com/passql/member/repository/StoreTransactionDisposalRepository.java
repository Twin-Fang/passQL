package com.passql.member.repository;

import com.passql.member.entity.StoreTransactionDisposal;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.UUID;

public interface StoreTransactionDisposalRepository extends JpaRepository<StoreTransactionDisposal, UUID> {

    boolean existsByTransactionId(String transactionId);
}
