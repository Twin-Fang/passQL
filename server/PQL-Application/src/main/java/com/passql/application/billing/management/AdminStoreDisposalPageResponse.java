package com.passql.application.billing.management;

import java.util.List;

/** 관리자 "못 쓴 거래" 한 페이지 (page 0부터) */
public record AdminStoreDisposalPageResponse(List<AdminStoreDisposalResponse> rows, int page, int size,
                                             long totalCount, int totalPageCount) {
}
