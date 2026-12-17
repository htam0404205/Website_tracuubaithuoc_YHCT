(() => {
    const catalog = document.querySelector('#ds-vithuoc');
    if (!catalog) return;

    function normalize(value) {
        return value.toLocaleLowerCase('vi').normalize('NFD')
            .replace(/\p{M}/gu, '').replaceAll('đ', 'd').trim();
    }

    const entries = Array.from(catalog.options, option => ({
        id: option.dataset.id,
        name: option.value,
        code: option.dataset.code || '',
        science: option.dataset.science || '',
        aliases: option.value.split('/').map(normalize)
    }));

    for (const form of document.querySelectorAll('.component-match-form')) {
        const search = form.querySelector('input[type="search"]');
        const results = form.querySelector('.component-match-results');
        const status = form.querySelector('[aria-live]');
        const save = form.querySelector('button[type="submit"]');

        function renderSuggestions() {
            const query = normalize(search.value);
            const matches = entries
                .map(entry => {
                    const exact = entry.aliases.includes(query) || normalize(entry.code) === query;
                    const partial = entry.aliases.some(alias => alias.includes(query) ||
                        (alias.length >= 4 && query.startsWith(alias + ' ')));
                    return {entry, rank: exact ? 0 : partial ? 1 : 2};
                })
                .filter(result => query.length >= 2 && result.rank < 2)
                .sort((a, b) => a.rank - b.rank)
                .slice(0, 8);
            results.replaceChildren();
            for (const {entry} of matches) {
                const label = document.createElement('label');
                label.className = 'component-match-option';
                const radio = document.createElement('input');
                radio.type = 'radio';
                radio.name = 'maViThuoc';
                radio.value = entry.id;
                radio.required = true;
                const description = document.createElement('span');
                const name = document.createElement('strong');
                name.textContent = entry.name;
                description.append(name);
                if (entry.id === form.dataset.currentId) {
                    radio.disabled = true;
                    const current = document.createElement('span');
                    current.className = 'badge badge-ok';
                    current.textContent = 'Đang liên kết';
                    description.append(' ', current);
                }
                const metadata = [entry.code && 'Mã ' + entry.code, entry.science].filter(Boolean);
                if (metadata.length) {
                    const detail = document.createElement('small');
                    detail.className = 'muted';
                    detail.style.display = 'block';
                    detail.textContent = metadata.join(' · ');
                    description.append(detail);
                }
                label.append(radio, description);
                results.append(label);
            }
            save.disabled = true;
            save.textContent = 'Chọn một gợi ý';
            const hasAlternative = matches.some(({entry}) => entry.id !== form.dataset.currentId);
            status.textContent = matches.length
                ? (hasAlternative ? 'Chọn một vị để lưu thay đổi.' : 'Vị này đã được lưu. Tìm tên hoặc mã khác để đổi.')
                : 'Chưa có gợi ý phù hợp. Thử một tên khác hoặc để dòng này chờ rà soát.';
        }

        search.addEventListener('input', renderSuggestions);
        results.addEventListener('change', () => {
            save.disabled = !results.querySelector('input:checked');
            save.textContent = save.disabled ? 'Chọn một gợi ý' : form.dataset.submitLabel;
        });
        renderSuggestions();
    }
})();
