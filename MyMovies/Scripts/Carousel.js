      document.addEventListener('DOMContentLoaded', function () {
    const track = document.querySelector('.carousel-track');
    const slides = Array.from(track.children);
    const nextButton = document.querySelector('.carousel-next');
    const prevButton = document.querySelector('.carousel-prev');

    let activeIndex = 0;

    function moveSlide(offset) {
        activeIndex += offset;

        if (activeIndex < 0) {
            activeIndex = slides.length - 1;
        } else if (activeIndex >= slides.length) {
            activeIndex = 0;
        }

        track.style.transform = 'translateX(-' + (activeIndex * 100) + '%)';
    }

    nextButton.addEventListener('click', () => moveSlide(1));
    prevButton.addEventListener('click', () => moveSlide(-1));
});
