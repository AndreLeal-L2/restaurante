const byId = id => document.getElementById(id)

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
function alignMealIndicator() {
  const active = meals.querySelector('[aria-selected="true"]')
  meals.style.setProperty('--tab-x', active.offsetLeft + 'px')
  meals.style.setProperty('--tab-y', active.offsetTop + active.offsetHeight - 3 + 'px')
  meals.style.setProperty('--tab-width', active.offsetWidth + 'px')
}
function chooseMeal(index) {
  tabs.forEach((tab, i) => {
    tab.setAttribute('aria-selected', String(i === index))
    tab.tabIndex = i === index ? 0 : -1
    byId('panel-' + i).hidden = i !== index
  })
  for (const photo of media) photo.hidden = Number(photo.dataset.photo) !== index
  alignMealIndicator()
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
byId('details').addEventListener('click', event => {
  const link = event.target.closest('[data-meal]')
  if (link) chooseMeal(Number(link.dataset.meal))
})
meals.hidden = false
chooseMeal(0)
const tabLayout = new ResizeObserver(alignMealIndicator)
for (const element of [meals, ...tabs]) tabLayout.observe(element)

const reducedMotion = matchMedia('(prefers-reduced-motion: reduce)')

function setupMarquee() {
  const strip = byId('horarios')
  const button = byId('strip-toggle')
  const viewport = byId('details')
  const track = viewport.querySelector('.track')
  const group = track.querySelector('.info')
  if (!track.animate) return

  const storageKey = 'horarios.rotationStopped'
  const hover = matchMedia('(hover: hover)')
  let stopped = false
  try { stopped = localStorage.getItem(storageKey) === 'yes' } catch {}
  let running = !stopped && !reducedMotion.matches
  let visible = true
  let animation
  let drag
  const duration = 32000

  function startLoop() {
    const copy = group.cloneNode(true)
    copy.setAttribute('aria-hidden', 'true')
    copy.querySelectorAll('a').forEach(link => link.tabIndex = -1)
    track.append(copy)
    viewport.classList.add('loop')
    animation = track.animate([
      {transform:'translateX(0)'}, {transform:'translateX(-50%)'}
    ], {duration, iterations:Infinity, easing:'linear'})
  }

  function sync() {
    if (running && !animation) startLoop()
    strip.classList.toggle('moving', running)
    button.title = running ? 'Pausar faixa' : 'Retomar faixa'
    button.setAttribute('aria-label', button.title)
    if (!animation) return
    const reading = (hover.matches && viewport.matches(':hover')) ||
      viewport.querySelector(':focus-visible')
    if (running && visible && !reading && !drag) animation.play()
    else animation.pause()
  }

  button.hidden = false
  button.onclick = () => {
    running = !running
    stopped = !running
    try { localStorage.setItem(storageKey, stopped ? 'yes' : 'no') } catch {}
    sync()
  }
  reducedMotion.addEventListener('change', () => {
    running = !stopped && !reducedMotion.matches
    sync()
  })
  if ('IntersectionObserver' in window) {
    const visibility = new IntersectionObserver(([entry]) => {
      visible = entry.isIntersecting
      sync()
    })
    visibility.observe(strip)
  }
  viewport.addEventListener('mouseenter', sync)
  viewport.addEventListener('mouseleave', sync)
  viewport.addEventListener('focusin', event => {
    const link = event.target
    if (!animation || !link.matches(':focus-visible')) return
    sync()
    const bounds = viewport.getBoundingClientRect()
    const item = link.getBoundingClientRect()
    if (item.left < bounds.left || item.right > bounds.right) {
      const offset = item.left - group.getBoundingClientRect().left
      animation.currentTime = duration * offset / group.getBoundingClientRect().width
    }
  })
  viewport.addEventListener('focusout', () => requestAnimationFrame(sync))

  // Allow touch users to browse the whole schedule even while paused.
  viewport.addEventListener('pointerdown', event => {
    if (!animation || event.pointerType !== 'touch' || !event.isPrimary) return
    drag = {x:event.clientX, time:animation.currentTime, width:group.getBoundingClientRect().width}
    sync()
  })
  viewport.addEventListener('pointermove', event => {
    if (!drag || !event.isPrimary) return
    const time = drag.time + (drag.x - event.clientX) * duration / drag.width
    animation.currentTime = ((time % duration) + duration) % duration
  })
  function endDrag(event) {
    if (!drag || !event.isPrimary) return
    drag = null
    sync()
  }
  viewport.addEventListener('pointerup', endDrag)
  viewport.addEventListener('pointercancel', endDrag)
  sync()
}
setupMarquee()

if ('IntersectionObserver' in window) {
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
  document.querySelectorAll('.menu > *, #contactos .wrap > *, footer .wrap')
    .forEach(el => entrance.observe(el))
}

