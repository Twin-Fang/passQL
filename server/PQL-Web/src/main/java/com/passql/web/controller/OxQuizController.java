package com.passql.web.controller;

import com.passql.application.oxquiz.OxQuizService;
import com.passql.application.oxquiz.dto.OxAnswerRequest;
import com.passql.application.oxquiz.dto.OxAnswerResponse;
import com.passql.application.oxquiz.dto.OxCardSetResponse;
import com.passql.member.auth.presentation.annotation.AuthMember;
import com.passql.member.auth.presentation.security.LoginMember;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.Set;

/** OX 퀴즈 (#1083): 카드 묶음·답 기록. 등급 판정(무료 단원)은 OxCardCatalog 한 곳 */
@RestController
@RequestMapping("/api/ox")
@RequiredArgsConstructor
public class OxQuizController implements OxQuizControllerDocs {

    private final OxQuizService oxQuizService;

    @GetMapping("/cards")
    public ResponseEntity<OxCardSetResponse> getCardSet(
        @AuthMember LoginMember loginMember,
        @RequestParam(defaultValue = OxQuizService.DEFAULT_CARD_SET_SIZE) int size
    ) {
        return ResponseEntity.ok(oxQuizService.getCardSet(loginMember.memberUuid(), size));
    }

    // 잠금화면 카드 1장: 최근 본 카드 제외, 복습 차례면 기한 지난 카드 먼저 (#1308)
    @GetMapping("/cards/lockscreen")
    public ResponseEntity<OxCardSetResponse> getLockScreenCard(
        @AuthMember LoginMember loginMember,
        @RequestParam(required = false) Set<String> excludeCardKeys,
        @RequestParam(defaultValue = "false") boolean isReviewTurn
    ) {
        return ResponseEntity.ok(oxQuizService.getLockScreenCard(
            loginMember.memberUuid(), excludeCardKeys == null ? Set.of() : excludeCardKeys, isReviewTurn));
    }

    @PostMapping("/answers")
    public ResponseEntity<OxAnswerResponse> answer(
        @AuthMember LoginMember loginMember,
        @Valid @RequestBody OxAnswerRequest request
    ) {
        return ResponseEntity.ok(oxQuizService.answer(loginMember.memberUuid(), request));
    }
}
