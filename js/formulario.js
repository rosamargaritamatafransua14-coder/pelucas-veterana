const form = document.getElementById('form-contacto');

const mensajes = {
  valueMissing: 'Este campo es obligatorio.',
  typeMismatch: 'El formato no es válido. Revisa el dato.',
  patternMismatch: 'Usa el formato 809-555-1234.',
  tooShort: 'El texto es demasiado corto.'
};

function validar(campo) {
  const error = document.getElementById('err-' + campo.id);
  if (!error) return true;
  if (campo.validity.valid) {
    error.textContent = '';
    campo.removeAttribute('aria-invalid');
    return true;
  }
  const tipo = Object.keys(mensajes).find(k => campo.validity[k]);
  error.textContent = mensajes[tipo] || 'Revisa este campo.';
  campo.setAttribute('aria-invalid', 'true');
  return false;
}

if (form) {
  form.querySelectorAll('input, select, textarea').forEach(c => {
    c.addEventListener('blur', () => validar(c));
    c.addEventListener('input', () => { if (c.getAttribute('aria-invalid')) validar(c); });
  });

  form.addEventListener('submit', e => {
    e.preventDefault();
    const campos = [...form.elements].filter(el => el.willValidate);
    const todoOk = campos.map(validar).every(Boolean);
    if (todoOk) {
      document.getElementById('exito').hidden = false;
      form.reset();
    } else {
      document.getElementById('exito').hidden = true;
      form.querySelector('[aria-invalid="true"]').focus();
    }
  });

  // Si llegas desde el catálogo (contact.html?producto=P001) rellena el mensaje
  const producto = new URLSearchParams(location.search).get('producto');
  if (producto) {
    document.getElementById('servicio').value = 'Compra de peluca';
    document.getElementById('mensaje').value = 'Hola, quiero información sobre el modelo ' + producto + '.';
  }
}
