/**
 * 개념 학습 관리 화면: 묶음 파일 읽기·검증·가져오기, 공개 상태 변경·일괄 공개, 본문 저장, 미리보기 마크다운 렌더
 */

/** 파일 > 묶음 입력칸 */
function loadConceptBundleFile(input) {
    const file = input.files && input.files[0];
    if (!file) return;
    file.text().then(text => { document.getElementById('conceptBundleText').value = text; });
}

/** 묶음 입력칸 > JSON (형식 오류면 null + 안내) */
function readConceptBundle() {
    try {
        return JSON.parse(document.getElementById('conceptBundleText').value);
    } catch (error) {
        AdminUi.toast('JSON 형식이 올바르지 않습니다: ' + error.message, 'error');
        return null;
    }
}

/** 검증 결과 표시 (문제 목록은 tagKey · 칸 · 사유) */
function showConceptBundleIssues(result) {
    const resultElement = document.getElementById('conceptBundleResult');
    if (result.isValid) {
        resultElement.innerHTML = '<p class="text-success">검증 통과: 가져오기를 눌러 저장하세요.</p>';
        return;
    }
    const rows = result.issues.map(issue => '<li><span class="font-mono">' + AdminUi.escapeHtml(issue.tagKey || '-')
        + '</span> · ' + AdminUi.escapeHtml(issue.field) + ' · ' + AdminUi.escapeHtml(issue.reason) + '</li>').join('');
    resultElement.innerHTML = '<p class="text-error">문제 ' + result.issues.length + '건</p><ul class="list-disc pl-5">' + rows + '</ul>';
}

function validateConceptBundle() {
    const bundle = readConceptBundle();
    if (!bundle) return;
    AdminApi.post('/admin/concepts/learning/import/validate', bundle)
        .then(showConceptBundleIssues)
        .catch(error => AdminUi.showError(error));
}

// 확인 창에 보여 줄 순서 변경 최대 줄 수, 지문 앞부분 글자 수
const REORDER_PREVIEW_LINE_COUNT = 15;
const REORDER_STEM_PREVIEW_LENGTH = 40;

/** 순서 변경 목록 > 확인 창 문구 (개념 · 전후 순서 · 지문 앞부분) */
function toReorderMessage(reorderedQuestions) {
    const lines = reorderedQuestions.slice(0, REORDER_PREVIEW_LINE_COUNT).map(question => {
        const stem = question.stem.length > REORDER_STEM_PREVIEW_LENGTH
            ? question.stem.slice(0, REORDER_STEM_PREVIEW_LENGTH) + '…' : question.stem;
        return '· ' + question.conceptTitle + ' ' + question.storedSortOrder + '번 → '
            + question.incomingSortOrder + '번: ' + stem;
    });
    const hiddenCount = reorderedQuestions.length - lines.length;
    if (hiddenCount > 0) lines.push('· 외 ' + hiddenCount + '개');
    return '저장하면 회원이 이미 고른 답은 순서 위치를 따라가 다른 문제에 붙습니다. 되돌릴 수 없습니다.\n\n'
        + lines.join('\n');
}

/** 순서 변경 확인(저장 없음) > 바뀌면 확인 창 > 저장 */
async function importConceptBundle() {
    const bundle = readConceptBundle();
    if (!bundle) return;
    try {
        const reorderedQuestions = await AdminApi.post('/admin/concepts/learning/import/reorder-check', bundle);
        let confirmQuery = '';
        if (reorderedQuestions.length > 0) {
            const isConfirmed = await AdminUi.confirmDanger(toReorderMessage(reorderedQuestions), {
                title: '확인 문제 ' + reorderedQuestions.length + '개의 순서가 바뀝니다',
                confirmLabel: '그래도 저장'
            });
            if (!isConfirmed) return;
            confirmQuery = '?confirmedReorderCount=' + reorderedQuestions.length;
        }
        const result = await AdminApi.post('/admin/concepts/learning/import' + confirmQuery, bundle);
        AdminUi.reloadWithToast('새 개념 ' + result.createdCount + '개, 갱신 ' + result.updatedCount + '개를 저장했습니다.');
    } catch (error) {
        AdminUi.showError(error);
    }
}

function changeConceptStatus(conceptUuid, status) {
    AdminApi.put('/admin/concepts/learning/' + conceptUuid + '/status', { status })
        .then(() => AdminUi.reloadWithToast(status === 'PUBLISHED' ? '개념을 공개했습니다.' : '개념을 초안으로 돌렸습니다.'))
        .catch(error => AdminUi.showError(error));
}

async function publishAllConcepts() {
    if (!await AdminUi.confirmDanger('확인 문제 5개를 갖춘 초안을 모두 공개합니다.', { confirmLabel: '공개' })) return;
    AdminApi.post('/admin/concepts/learning/publish-all', {})
        .then(result => AdminUi.reloadWithToast('개념 ' + result.publishedCount + '개를 공개했습니다.'))
        .catch(error => AdminUi.showError(error));
}

function saveConceptContent() {
    const editor = document.getElementById('conceptContentEditor');
    AdminApi.put('/admin/concepts/learning/' + editor.dataset.uuid + '/content', {
        title: document.getElementById('conceptTitle').value,
        summary: document.getElementById('conceptSummary').value,
        coreMd: document.getElementById('conceptCoreMd').value,
        detailMd: document.getElementById('conceptDetailMd').value
    })
        .then(() => AdminUi.reloadWithToast('본문을 저장했습니다.'))
        .catch(error => AdminUi.showError(error));
}

/** 미리보기 마크다운 렌더 (data-markdown 원문 > DOMPurify 로 정화한 HTML) */
function renderConceptMarkdown() {
    if (typeof marked === 'undefined' || typeof DOMPurify === 'undefined') return;
    document.querySelectorAll('[data-markdown]').forEach(element => {
        element.innerHTML = DOMPurify.sanitize(marked.parse(element.textContent || ''));
    });
}
