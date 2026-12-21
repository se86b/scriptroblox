// Keep headings readable if JavaScript, GSAP, or ScrollTrigger is unavailable.
if (window.gsap && window.ScrollTrigger) {
    gsap.registerPlugin(ScrollTrigger);

    // Catalog and Discord content arrive asynchronously and can shift triggers.
    if ('ResizeObserver' in window) {
        let refreshTimer;
        const observer = new ResizeObserver(function () {
            clearTimeout(refreshTimer);
            refreshTimer = setTimeout(function () { ScrollTrigger.refresh(); }, 150);
        });
        document.querySelectorAll('.bento-grid, #scripts-container, .roadmap-grid').forEach(function (element) {
            observer.observe(element);
        });
    }

    gsap.matchMedia().add('(prefers-reduced-motion: no-preference)', function () {
        const headings = document.querySelectorAll('.header-title, .section-head h2, .loader-text h2');
        const originals = [];

        headings.forEach(function (heading) {
            const text = heading.textContent;
            const words = text.trim().split(/\s+/);
            if (!text.trim()) return;

            originals.push({ heading: heading, text: text, label: heading.getAttribute('aria-label') });
            heading.setAttribute('aria-label', text.trim());
            heading.textContent = '';

            const spans = words.map(function (word, index) {
                if (index) heading.appendChild(document.createTextNode(' '));
                const span = document.createElement('span');
                span.className = 'reveal-word';
                span.setAttribute('aria-hidden', 'true');
                span.textContent = word;
                heading.appendChild(span);
                return span;
            });

            gsap.from(spans, {
                autoAlpha: 0,
                y: 20,
                duration: 1.1,
                stagger: 0.2,
                ease: 'power3.out',
                scrollTrigger: {
                    trigger: heading,
                    start: 'top 90%',
                    once: true
                }
            });
        });

        return function () {
            originals.forEach(function (item) {
                item.heading.textContent = item.text;
                if (item.label === null) item.heading.removeAttribute('aria-label');
                else item.heading.setAttribute('aria-label', item.label);
            });
        };
    });

    // Reveal the surrounding content gently, without hiding interactive controls.
    gsap.matchMedia().add('(prefers-reduced-motion: no-preference)', function () {
        document.querySelectorAll('.bento-grid > section, .experience-intro, .faq-item, .team-section, .roadmap-section, footer').forEach(function (element) {
            gsap.from(element, {
                y: 24,
                opacity: 0.65,
                duration: 0.85,
                ease: 'power2.out',
                clearProps: 'transform,opacity',
                scrollTrigger: { trigger: element, start: 'top 92%', once: true }
            });
        });
    });

    // Desktop gets a pinned horizontal journey; touch, smaller screens and
    // reduced-motion users retain the native, keyboard-accessible scroller.
    gsap.matchMedia().add('(min-width: 901px) and (min-height: 700px) and (prefers-reduced-motion: no-preference)', function () {
        const section = document.querySelector('.experience');
        const viewport = section && section.querySelector('.experience-window');
        const track = section && section.querySelector('.experience-track');
        if (!section || !viewport || !track) return;

        const distance = function () { return Math.max(0, track.scrollWidth - viewport.clientWidth); };
        viewport.scrollLeft = 0;
        section.classList.add('is-pinned');
        gsap.to(track, {
            x: function () { return -distance(); },
            ease: 'none',
            scrollTrigger: {
                trigger: section,
                start: 'top 110px',
                end: function () { return '+=' + Math.max(distance(), 1); },
                pin: true,
                scrub: 1,
                invalidateOnRefresh: true
            }
        });

        return function () { section.classList.remove('is-pinned'); };
    });
}
