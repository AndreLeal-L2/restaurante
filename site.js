const byId = id => document.getElementById(id)
const {name: restaurant, services, zone} = JSON.parse(byId('config').textContent)
const toggle = byId('toggle')
toggle.hidden = false
document.documentElement.classList.add('js')
function menu(open) {
  byId('links').classList.toggle('open', open)
  toggle.setAttribute('aria-expanded', String(open))
}
toggle.onclick = () => menu(toggle.getAttribute('aria-expanded') !== 'true')
byId('links').onclick = () => menu(false)
document.addEventListener('keydown', event => {
  if (event.key === 'Escape' && toggle.getAttribute('aria-expanded') === 'true') {
    menu(false)
    toggle.focus()
  }
})

const meals = document.querySelector('.meals')
const tabs = Array.from(meals.children)
const media = document.querySelectorAll('[data-photo]')
function chooseMeal(index) {
  tabs.forEach((tab, i) => {
    tab.setAttribute('aria-selected', String(i === index))
    tab.tabIndex = i === index ? 0 : -1
    byId('panel-' + i).hidden = i !== index
  })
  for (const photo of media) photo.hidden = Number(photo.dataset.photo) !== index
}
meals.setAttribute('role','tablist')
tabs.forEach((tab, i) => {
  tab.setAttribute('role','tab')
  byId('panel-' + i).setAttribute('role','tabpanel')
  tab.onclick = () => chooseMeal(i)
  tab.onkeydown = event => {
    const next = {ArrowLeft:i-1, ArrowRight:i+1, Home:0, End:tabs.length-1}[event.key]
    if (next === undefined) return
    event.preventDefault()
    const target = (next+tabs.length)%tabs.length
    chooseMeal(target)
    tabs[target].focus()
  }
})
document.querySelectorAll('[data-meal]').forEach(link => {
  link.onclick = () => chooseMeal(Number(link.dataset.meal))
})
chooseMeal(0)
meals.hidden = false

const strip = byId('horarios')
const rotation = byId('rotation')
const reducedMotion = matchMedia('(prefers-reduced-motion: reduce)')
const rotationKey = 'horarios.rotationStopped'
let stopped = false
try { stopped = localStorage.getItem(rotationKey) === 'yes' } catch {}

function setRotation(running) {
  strip.classList.toggle('rotating', running)
  // Only an explicit play action overrides the device's reduced motion setting.
  strip.querySelectorAll('.print').forEach(image => {
    image.classList.toggle('keep-motion', running && reducedMotion.matches)
  })
  rotation.title = running ? 'Parar rotação das imagens' : 'Iniciar rotação das imagens'
  rotation.setAttribute('aria-label', rotation.title)
}
setRotation(!stopped && !reducedMotion.matches)
rotation.hidden = false
rotation.onclick = () => {
  stopped = strip.classList.contains('rotating')
  setRotation(!stopped)
  try { localStorage.setItem(rotationKey, stopped ? 'yes' : 'no') } catch {}
}
reducedMotion.addEventListener('change', () => setRotation(!stopped && !reducedMotion.matches))

if ('IntersectionObserver' in window) {
  const visibility = new IntersectionObserver(([entry]) => {
    strip.classList.toggle('in-view', entry.isIntersecting)
  })
  visibility.observe(strip)

  // Content stays visible without JavaScript and enters just once per visit.
  const entrance = new IntersectionObserver(entries => {
    for (const entry of entries) {
      if (!entry.isIntersecting) continue
      const el = entry.target
      entrance.unobserve(el)
      if (reducedMotion.matches || el.matches(':focus-within')) continue
      el.classList.add('arrived')
      el.addEventListener('focusin', () => el.classList.remove('arrived'), {once:true})
    }
  })
  document.querySelectorAll('.info a, .menu > *, #contactos .wrap > *, footer .wrap')
    .forEach(el => entrance.observe(el))
} else {
  strip.classList.add('in-view')
}

const dialog = document.querySelector('dialog')
const date = byId('date')
const time = byId('time')
const serviceChoice = byId('service')
services.forEach((service,i) => serviceChoice.add(new Option(service.label,String(i))))
byId('meal-label').hidden = services.length < 2
const form = dialog.querySelector('form[action]')
const clock = new Intl.DateTimeFormat('sv-SE', {
  timeZone:zone, year:'numeric', month:'2-digit', day:'2-digit', hour:'2-digit', minute:'2-digit'
})
function minutes(value) {
  const [hour, minute] = value.split(':').map(Number)
  return hour * 60 + minute
}
function refresh() {
  const [today, now] = clock.format(new Date()).split(' ')
  date.min = today
  const day = new Date(date.value + 'T12:00').getDay()
  const previous = time.value
  time.replaceChildren(new Option('Escolha a hora', ''))
  const service = services[serviceChoice.value]
  if (service.days.includes(day) && date.value >= today) {
    for (let t = minutes(service.start); t < minutes(service.end); t += 30) {
      if (date.value === today && t <= minutes(now)) continue
      const value = String(Math.floor(t/60)).padStart(2,'0') + ':' + String(t%60).padStart(2,'0')
      time.add(new Option(service.label + ' às ' + value, value))
    }
  }
  if ([...time.options].some(option => option.value === previous)) time.value = previous
  const empty = time.length === 1
  byId('notice').textContent = empty && date.value ? 'Sem horários para esta data. Escolha outro dia.' : ''
  form.querySelector('button').disabled = empty
  return !empty
}
function suggestDate(keepDate) {
  if (refresh() && keepDate) return
  date.value = date.min
  for (let i=0; i<=7; i++) {
    if (refresh()) return
    date.stepUp()
  }
  date.value = date.min
  refresh()
}
date.oninput = refresh
serviceChoice.onchange = () => {
  time.value = ''
  suggestDate(true)
}
document.querySelectorAll('.book').forEach(link => link.onclick = event => {
  event.preventDefault()
  menu(false)
  const service = link.dataset.service
  if (service != null && serviceChoice.value !== service) {
    serviceChoice.value = service
    time.value = ''
  }
  suggestDate(Boolean(date.value))
  dialog.showModal()
})
form.onsubmit = event => {
  refresh()
  if (!form.reportValidity()) return event.preventDefault()
  const day = date.value.split('-').reverse().join('/')
  byId('message').value = `Olá, ${restaurant}! Gostaria de reservar mesa ao ${services[serviceChoice.value].label.toLowerCase()} para ${byId('people').value} ${byId('people').value==='1'?'pessoa':'pessoas'} no dia ${day} às ${time.value}. Podem confirmar?`
}
