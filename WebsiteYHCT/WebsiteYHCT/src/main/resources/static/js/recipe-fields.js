document.querySelectorAll('.recipe-fields').forEach(form => {
    const source = form.querySelector('textarea[name="thanhPhan"]');
    const ingredients = form.querySelector('.recipe-ingredients');
    const rows = form.querySelector('.recipe-rows');
    const template = ingredients.querySelector('template');
    const savedRows = source.value.split(/\r?\n/).filter(line => line.trim())
        .map(line => line.split('|').map(value => value.trim()));

    // Keep malformed input editable in the original field after a server validation error.
    if (savedRows.some(cells => cells.length > 3 || !cells[0])) return;

    function addRow(values = []) {
        const row = template.content.firstElementChild.cloneNode(true);
        row.querySelectorAll('input').forEach((input, index) => {
            input.value = values[index] ?? '';
            input.addEventListener('input', () => {
                input.setCustomValidity(input.value.includes('|') ? 'Không dùng dấu | trong ô này.' : '');
            });
        });
        row.querySelector('.recipe-remove').addEventListener('click', () => {
            const next = row.nextElementSibling ?? row.previousElementSibling;
            row.remove();
            (next?.querySelector('input') ?? addRow()).focus();
        });
        rows.append(row);
        return row.querySelector('input');
    }

    if (savedRows.length) savedRows.forEach(addRow);
    else addRow();
    ingredients.querySelector('.recipe-add').addEventListener('click', () => addRow().focus());
    source.required = false;
    source.closest('label').hidden = true;
    ingredients.hidden = false;

    form.addEventListener('submit', event => {
        source.value = Array.from(rows.children, row =>
            Array.from(row.querySelectorAll('input'), input => input.value.trim()).join(' | ')
        ).join('\n');
        if (source.value.length > source.maxLength) {
            event.preventDefault();
            const input = rows.querySelector('input');
            input.setCustomValidity('Nội dung thành phần quá dài.');
            input.reportValidity();
            input.setCustomValidity('');
            return;
        }
        const button = form.querySelector('button[type="submit"]');
        button.textContent = 'Đang lưu…';
        button.disabled = true;
        window.addEventListener('pageshow', () => {
            button.textContent = 'Lưu phương';
            button.disabled = false;
        }, { once: true });
    });
});
