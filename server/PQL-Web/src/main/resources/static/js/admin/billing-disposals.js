/**
 * 관리자 결제 관리 > 못 쓴 거래 (#1389): 정리 기록 목록(페이지), 처리함 표시(ADMIN)
 * API: GET /admin/api/subscriptions/disposals, POST /admin/api/subscriptions/disposals/{uuid}/handle
 */
(function () {
    'use strict';

    const API_BASE = '/admin/api/subscriptions/disposals';
    const { loadBlock, formatDateTime } = AdminChart;
    const { formatMoney, canWriteAdmin, renderPager, onTabSelected } = BillingManagement;
    const escapeHtml = AdminUi.escapeHtml;
    // 표 열 개수 (빈 표 안내 colspan)
    const COLUMN_COUNT = 9;
    // 사유 코드 > 표시 이름 (StoreDisposalReason)
    const REASON_LABEL_BY_CODE = { REFUNDED: '환불됨', ACCOUNT_GONE: '계정 없음', ALREADY_APPLIED: '이미 반영' };

    // 처리 대상이 아닌 상태 > 안내 (StoreDisposalSettlement)
    const SETTLED_LABEL_BY_CODE = { GRANTED: '이미 지급됨', REFUNDED: '이미 환불됨' };

    const previousButton = document.getElementById('storeDisposalPreviousButton');
    const nextButton = document.getElementById('storeDisposalNextButton');
    const tableBody = document.getElementById('storeDisposalBody');
    let currentPage = 0;
    let hasLoaded = false;

    function toHandledCell(row) {
        if (row.handledAt) {
            return '<td class="text-xs whitespace-nowrap">' + escapeHtml(row.handledBy) + '<br>'
                + escapeHtml(formatDateTime(row.handledAt)) + '</td>';
        }
        if (SETTLED_LABEL_BY_CODE[row.settlement]) {
            return '<td class="text-xs text-base-content/50 whitespace-nowrap">'
                + SETTLED_LABEL_BY_CODE[row.settlement] + ', 할 일 없음</td>';
        }
        if (!canWriteAdmin()) return '<td class="text-xs text-warning">미처리</td>';
        return '<td><button type="button" class="btn btn-xs" data-disposal-uuid="'
            + escapeHtml(row.storeTransactionDisposalUuid) + '">처리함</button></td>';
    }

    function toRow(row) {
        const sandboxBadge = row.environment === 'Sandbox' ? ' <span class="badge badge-ghost badge-xs">시험</span>' : '';
        return '<tr><td class="text-xs whitespace-nowrap">' + escapeHtml(formatDateTime(row.createdAt)) + '</td>'
            + '<td class="font-mono text-xs">' + escapeHtml(row.maskedTransactionId) + sandboxBadge + '</td>'
            + '<td class="font-mono text-xs">' + escapeHtml(row.productId) + '</td>'
            + '<td class="text-xs whitespace-nowrap">' + escapeHtml(formatDateTime(row.purchasedAt)) + '</td>'
            + '<td class="text-right text-xs">' + escapeHtml(formatMoney(row.amount, row.currencyCode)) + '</td>'
            + '<td class="text-xs">' + escapeHtml(REASON_LABEL_BY_CODE[row.reason] || row.reason) + '</td>'
            + '<td class="font-mono text-xs">' + escapeHtml(row.purchaserMemberUuid || '-') + '</td>'
            + '<td class="font-mono text-xs">' + escapeHtml(row.requesterMemberUuid) + '</td>'
            + toHandledCell(row) + '</tr>';
    }

    function loadDisposals(page) {
        currentPage = Math.max(0, page);
        hasLoaded = true;
        loadBlock(document.getElementById('storeDisposalBlock'), API_BASE + '?page=' + currentPage, pageResponse => {
            tableBody.innerHTML = pageResponse.rows.length === 0
                ? '<tr><td colspan="' + COLUMN_COUNT + '" class="text-center text-base-content/50 py-6">정리한 거래가 없습니다.</td></tr>'
                : pageResponse.rows.map(toRow).join('');
            renderPager(document.getElementById('storeDisposalPageInfo'), previousButton, nextButton, pageResponse);
            return true;
        });
    }

    async function markHandled(buttonElement) {
        buttonElement.disabled = true;
        try {
            await AdminApi.post(API_BASE + '/' + encodeURIComponent(buttonElement.dataset.disposalUuid) + '/handle');
            AdminUi.toast('처리함으로 표시했습니다.');
            loadDisposals(currentPage);
        } catch (error) {
            AdminUi.showError(error);
            // 그 사이 상태가 바뀐 경우(다른 관리자 표시·환불)를 다시 보여 줌
            loadDisposals(currentPage);
        }
    }

    // ── 시작: 탭을 처음 열 때 조회 ──
    previousButton.addEventListener('click', () => loadDisposals(currentPage - 1));
    nextButton.addEventListener('click', () => loadDisposals(currentPage + 1));
    tableBody.addEventListener('click', event => {
        const buttonElement = event.target.closest('button[data-disposal-uuid]');
        if (buttonElement) markHandled(buttonElement);
    });
    onTabSelected(tabCode => {
        if (tabCode === 'disposals' && !hasLoaded) loadDisposals(0);
    });
})();
