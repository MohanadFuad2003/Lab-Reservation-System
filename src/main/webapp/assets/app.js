const facultySelect = document.getElementById('facultySelect');
const departmentSelect = document.getElementById('departmentSelect');

function filterDepartments() {
    for (const option of departmentSelect.options) {
        const otherFaculty = option.value !== '' && facultySelect.value !== '' && option.dataset.faculty !== facultySelect.value;
        option.hidden = otherFaculty;
        if (otherFaculty && option.selected) {
            departmentSelect.value = '';
        }
    }
}

if (facultySelect && departmentSelect) {
    facultySelect.addEventListener('change', filterDepartments);
    filterDepartments();
}

for (const input of document.querySelectorAll('input[type="password"]')) {
    const button = document.createElement('button');
    button.type = 'button';
    button.className = 'eye';
    button.textContent = 'Show';
    input.after(button);

    button.addEventListener('click', function () {
        if (input.type === 'password') {
            input.type = 'text';
            button.textContent = 'Hide';
        } else {
            input.type = 'password';
            button.textContent = 'Show';
        }
    });
}
