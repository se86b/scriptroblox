// Keep headings readable if JavaScript, GSAP, or ScrollTrigger is unavailable.
if (window.gsap && window.ScrollTrigger) {
    gsap.registerPlugin(ScrollTrigger);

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
                duration: 0.6,
                stagger: 0.09,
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
}
