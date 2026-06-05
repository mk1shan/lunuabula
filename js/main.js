// Initialize AOS Animation
AOS.init({
    once: true,
    offset: 100,
});

// Sticky Navbar
const header = document.getElementById('header');
window.addEventListener('scroll', () => {
    if (window.scrollY > 50) {
        header.classList.add('scrolled');
    } else {
        header.classList.remove('scrolled');
    }
});

// Mobile Menu Toggle
const mobileBtn = document.getElementById('mobile-menu-btn');
const navbar = document.getElementById('navbar');
const navLinks = document.querySelectorAll('.nav-link');

mobileBtn.addEventListener('click', () => {
    navbar.classList.toggle('active');
    // Change icon
    const icon = mobileBtn.querySelector('i');
    if (navbar.classList.contains('active')) {
        icon.classList.remove('fa-bars');
        icon.classList.add('fa-xmark');
    } else {
        icon.classList.remove('fa-xmark');
        icon.classList.add('fa-bars');
    }
});

// Close mobile menu when clicking a link
navLinks.forEach(link => {
    link.addEventListener('click', () => {
        navbar.classList.remove('active');
        const icon = mobileBtn.querySelector('i');
        icon.classList.remove('fa-xmark');
        icon.classList.add('fa-bars');
    });
});

// Active Link Highlight on Scroll
window.addEventListener('scroll', () => {
    let current = '';
    const sections = document.querySelectorAll('section');
    
    sections.forEach(section => {
        const sectionTop = section.offsetTop;
        const sectionHeight = section.clientHeight;
        if (pageYOffset >= (sectionTop - 200)) {
            current = section.getAttribute('id');
        }
    });

    navLinks.forEach(link => {
        link.classList.remove('active');
        if (link.getAttribute('href').substring(1) === current) {
            link.classList.add('active');
        }
    });
});

// Menu Filtering and Search Logic
const filterBtns = document.querySelectorAll('.filter-btn');
const menuGroups = document.querySelectorAll('.menu-category-group');
const searchInput = document.getElementById('menu-search-input');

function filterMenu() {
    const activeFilter = document.querySelector('.filter-btn.active').getAttribute('data-filter');
    const searchQuery = searchInput ? searchInput.value.toLowerCase().trim() : '';

    menuGroups.forEach(group => {
        const category = group.getAttribute('data-category');
        const matchesCategory = (activeFilter === 'all' || category === activeFilter);

        if (!matchesCategory) {
            group.classList.add('hide');
            group.style.display = 'none';
        } else {
            // Check individual items within the group
            const listItems = group.querySelectorAll('.menu-list-item');
            let visibleItemsCount = 0;

            listItems.forEach(item => {
                const name = item.querySelector('.menu-list-name').textContent.toLowerCase();
                const descElement = item.querySelector('.menu-list-desc');
                const desc = descElement ? descElement.textContent.toLowerCase() : '';

                const matchesSearch = name.includes(searchQuery) || desc.includes(searchQuery);

                if (matchesSearch) {
                    item.style.display = 'flex';
                    visibleItemsCount++;
                } else {
                    item.style.display = 'none';
                }
            });

            // Show or hide the whole group based on whether it has visible items
            if (visibleItemsCount > 0) {
                group.classList.remove('hide');
                group.style.display = 'block';
            } else {
                group.classList.add('hide');
                group.style.display = 'none';
            }
        }
    });

    // Re-trigger AOS for newly shown items
    if (typeof AOS !== 'undefined') {
        setTimeout(() => AOS.refresh(), 100);
    }
}

if (filterBtns) {
    filterBtns.forEach(btn => {
        btn.addEventListener('click', () => {
            filterBtns.forEach(b => b.classList.remove('active'));
            btn.classList.add('active');
            filterMenu();
        });
    });
}

if (searchInput) {
    searchInput.addEventListener('input', filterMenu);
}

