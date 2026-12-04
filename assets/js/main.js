/**
 * SIREKA - Main JavaScript Helpers
 */

document.addEventListener('DOMContentLoaded', function() {
    // 1. Sidebar Drawer & Window Toggle System (Desktop & Mobile)
    initSidebarSystem();

    // 2. Initialize Password Visibility Toggle System (Eye Icon)
    initPasswordToggleSystem();

    // 3. Initialize Bootstrap Tooltips
    const tooltipTriggerList = [].slice.call(document.querySelectorAll('[data-bs-toggle="tooltip"]'));
    tooltipTriggerList.map(function (tooltipTriggerEl) {
        return new bootstrap.Tooltip(tooltipTriggerEl);
    });

    // 3. Dynamic Company -> Division selector for forms
    const companySelect = document.getElementById('filter_company');
    const divisionSelect = document.getElementById('filter_division');
    
    if (companySelect && divisionSelect) {
        companySelect.addEventListener('change', function() {
            const selectedCompany = this.value;
            const options = divisionSelect.querySelectorAll('option');
            
            options.forEach(option => {
                if (!option.value) return; // keep "Semua Divisi"
                const optionCompany = option.getAttribute('data-company');
                if (!selectedCompany || optionCompany === selectedCompany) {
                    option.style.display = '';
                } else {
                    option.style.display = 'none';
                }
            });
            
            // Reset to first option
            divisionSelect.selectedIndex = 0;
        });
    }

    // 4. Object Scroll Move & Stagger Animation System (Atas & Bawah)
    initScrollAnimations();
});

/**
 * Object Move & Staggered Scroll Animation System
 */
function initScrollAnimations() {
    // 1. Top Reading Scroll Progress Bar
    let progressBar = document.getElementById('scrollProgressBar');
    if (!progressBar) {
        progressBar = document.createElement('div');
        progressBar.id = 'scrollProgressBar';
        progressBar.className = 'scroll-progress-bar';
        document.body.prepend(progressBar);
    }

    // 2. Scroll Tracker (Direction & Glassmorphism)
    let lastScrollTop = window.pageYOffset || document.documentElement.scrollTop;
    let ticking = false;

    function handleScroll() {
        const scrollTop = window.pageYOffset || document.documentElement.scrollTop;
        const docHeight = document.documentElement.scrollHeight - document.documentElement.clientHeight;
        
        // Update reading progress bar (0% - 100%)
        if (docHeight > 0) {
            const scrollPercent = Math.min(100, Math.max(0, (scrollTop / docHeight) * 100));
            progressBar.style.width = scrollPercent + '%';
        }

        // Header glassmorphism on scroll
        if (scrollTop > 20) {
            document.body.classList.add('is-scrolled');
        } else {
            document.body.classList.remove('is-scrolled');
        }


        // Scroll Direction (Atas & Bawah)
        if (Math.abs(scrollTop - lastScrollTop) > 6) {
            if (scrollTop > lastScrollTop && scrollTop > 60) {
                document.body.classList.add('scrolling-down');
                document.body.classList.remove('scrolling-up');
            } else {
                document.body.classList.add('scrolling-up');
                document.body.classList.remove('scrolling-down');
            }
            lastScrollTop = scrollTop;
        }

        ticking = false;
    }

    window.addEventListener('scroll', function() {
        if (!ticking) {
            window.requestAnimationFrame(handleScroll);
            ticking = true;
        }
    }, { passive: true });

    handleScroll();

    // 3. Staggered Item Discovery ("Muncul Satu-Satu" & Move Effect)
    // Find all group containers to stagger their children sequentially
    const groupContainers = document.querySelectorAll(
        '.row, .accordion, .timeline-steps, .list-group, .card-deck'
    );

    groupContainers.forEach(container => {
        // Collect direct children or child items
        let items = [];
        if (container.classList.contains('row')) {
            items = Array.from(container.children).filter(child => 
                child.matches('[class*="col-"], .col')
            );
        } else if (container.classList.contains('accordion')) {
            items = Array.from(container.querySelectorAll('.accordion-item'));
        } else if (container.classList.contains('timeline-steps')) {
            items = Array.from(container.querySelectorAll('.timeline-step'));
        } else {
            items = Array.from(container.children);
        }

        items.forEach((item, idx) => {
            if (!item.matches('.reveal-on-scroll, .reveal-fade-up, .reveal-fade-down, .reveal-fade-left, .reveal-fade-right, .reveal-scale, .reveal-item')) {
                item.classList.add('reveal-item');
            }
            // Assign sequential stagger delay so items appear one by one
            const delay = Math.min((idx % 6) * 0.1, 0.6);
            item.style.transitionDelay = `${delay}s`;
        });
    });

    // Standalone cards, tables, and banners
    const standaloneElements = document.querySelectorAll(
        '.card-custom, .card, .table-responsive, .loa-container, .alert'
    );
    standaloneElements.forEach(el => {
        // If it's already inside an animated column, let the column handle it
        if (!el.closest('.reveal-item') && !el.matches('.reveal-on-scroll, .reveal-fade-up, .reveal-fade-down, .reveal-fade-left, .reveal-fade-right, .reveal-scale, .reveal-item')) {
            el.classList.add('reveal-item');
        }
    });

    // 4. Bi-directional Intersection Observer
    const allAnimatedItems = document.querySelectorAll(
        '.reveal-on-scroll, .reveal-item, .reveal-fade-up, .reveal-fade-down, .reveal-fade-left, .reveal-fade-right, .reveal-scale'
    );

    if ('IntersectionObserver' in window) {
        const observerOptions = {
            root: null,
            threshold: 0.12,
            rootMargin: '0px 0px -40px 0px'
        };

        const scrollObserver = new IntersectionObserver((entries) => {
            entries.forEach(entry => {
                if (entry.isIntersecting) {
                    // Item enters viewport -> trigger move and appear
                    entry.target.classList.add('revealed');
                } else {
                    // Check if item scrolled completely out of view above or below
                    const rect = entry.boundingClientRect;
                    if (rect.top > window.innerHeight || rect.bottom < 0) {
                        // Reset so when user scrolls back in either direction, it moves & appears again
                        entry.target.classList.remove('revealed');
                    }
                }
            });
        }, observerOptions);

        allAnimatedItems.forEach(el => scrollObserver.observe(el));

        // Smooth initial entrance for items already in the viewport on page load
        setTimeout(() => {
            allAnimatedItems.forEach(el => {
                const rect = el.getBoundingClientRect();
                if (rect.top < window.innerHeight && rect.bottom > 0) {
                    el.classList.add('revealed');
                }
            });
        }, 60);

    } else {
        // Fallback for non-supporting browsers
        allAnimatedItems.forEach(el => el.classList.add('revealed'));
    }
}

/**
 * Confirmation dialog helper
 */
function confirmAction(message, formId) {
    if (confirm(message || 'Apakah Anda yakin ingin melanjutkan tindakan ini?')) {
        if (formId) {
            document.getElementById(formId).submit();
        }
        return true;
    }
    return false;
}

/**
 * Sidebar Window / Drawer Collapse & Reveal System
 * Mendukung buka/tutup samping (hide/slide out) untuk Admin & User
 */
function initSidebarSystem() {
    const sidebar = document.querySelector('.sidebar');
    const layout = document.querySelector('.dashboard-layout');
    if (!sidebar || !layout) return;

    // 1. Injeksi Backdrop Gelap untuk Tampilan Mobile
    let backdrop = document.querySelector('.sidebar-backdrop');
    if (!backdrop) {
        backdrop = document.createElement('div');
        backdrop.className = 'sidebar-backdrop';
        document.body.appendChild(backdrop);
    }

    // 2. Injeksi Floating Toggle Button di pinggir layar (muncul saat sidebar disembunyikan)
    let floatingToggle = document.getElementById('sidebarFloatingToggle');
    if (!floatingToggle) {
        floatingToggle = document.createElement('button');
        floatingToggle.id = 'sidebarFloatingToggle';
        floatingToggle.className = 'sidebar-floating-toggle';
        floatingToggle.type = 'button';
        floatingToggle.setAttribute('title', 'Buka Menu Samping (Sidebar)');
        floatingToggle.setAttribute('aria-label', 'Buka Menu Samping');
        floatingToggle.innerHTML = '<i class="bi bi-layout-sidebar-inset"></i> <span>Menu</span>';
        document.body.appendChild(floatingToggle);
    }

    const isMobile = () => window.innerWidth < 992;
    const STORAGE_KEY = 'sireka_sidebar_collapsed';

    // Periksa status tersimpan di desktop (Local Storage)
    if (!isMobile()) {
        const isCollapsed = localStorage.getItem(STORAGE_KEY) === 'true';
        if (isCollapsed) {
            document.body.classList.add('sidebar-collapsed');
        } else {
            document.body.classList.remove('sidebar-collapsed');
        }
    }

    // Fungsi Utama Buka & Tutup
    function openSidebar() {
        if (isMobile()) {
            document.body.classList.add('sidebar-mobile-open');
        } else {
            document.body.classList.remove('sidebar-collapsed');
            localStorage.setItem(STORAGE_KEY, 'false');
        }
        updateToggleState(true);
    }

    function closeSidebar() {
        if (isMobile()) {
            document.body.classList.remove('sidebar-mobile-open');
        } else {
            document.body.classList.add('sidebar-collapsed');
            localStorage.setItem(STORAGE_KEY, 'true');
        }
        updateToggleState(false);
    }

    function toggleSidebar() {
        if (isMobile()) {
            if (document.body.classList.contains('sidebar-mobile-open')) {
                closeSidebar();
            } else {
                openSidebar();
            }
        } else {
            if (document.body.classList.contains('sidebar-collapsed')) {
                openSidebar();
            } else {
                closeSidebar();
            }
        }
    }

    function updateToggleState(isOpen) {
        const toggles = document.querySelectorAll('#sidebarToggle, .sidebar-toggle-btn');
        toggles.forEach(btn => {
            btn.setAttribute('aria-expanded', isOpen ? 'true' : 'false');
            btn.title = isOpen ? 'Sembunyikan Sidebar' : 'Tampilkan Sidebar';
        });
    }

    // Event Listener untuk tombol di Navbar
    document.querySelectorAll('#sidebarToggle, .sidebar-toggle-btn').forEach(btn => {
        btn.addEventListener('click', function(e) {
            e.preventDefault();
            e.stopPropagation();
            toggleSidebar();
        });
    });

    // Event Listener untuk tombol Kesampingkan (Close) di dalam Sidebar Header
    document.querySelectorAll('#sidebarCloseBtn, .sidebar-dismiss-btn').forEach(btn => {
        btn.addEventListener('click', function(e) {
            e.preventDefault();
            e.stopPropagation();
            closeSidebar();
        });
    });

    // Event Listener untuk floating button di sisi kiri layar
    floatingToggle.addEventListener('click', function(e) {
        e.preventDefault();
        e.stopPropagation();
        openSidebar();
    });

    // Klik backdrop menutup sidebar di mobile
    backdrop.addEventListener('click', function() {
        closeSidebar();
    });

    // Keyboard Shortcuts: ESC untuk menutup, CTRL+B untuk toggle
    document.addEventListener('keydown', function(e) {
        if (e.key === 'Escape' && document.body.classList.contains('sidebar-mobile-open')) {
            closeSidebar();
        }
        if ((e.ctrlKey || e.metaKey) && (e.key.toLowerCase() === 'b' || e.key === '[')) {
            e.preventDefault();
            toggleSidebar();
        }
    });

    // Reset mobile open jika window di-resize ke desktop
    window.addEventListener('resize', function() {
        if (!isMobile() && document.body.classList.contains('sidebar-mobile-open')) {
            document.body.classList.remove('sidebar-mobile-open');
        }
    });

    // Sinkronisasi status tombol saat startup
    const isCurrentlyOpen = isMobile()
        ? document.body.classList.contains('sidebar-mobile-open')
        : !document.body.classList.contains('sidebar-collapsed');
    updateToggleState(isCurrentlyOpen);
}

/**
 * Toggle Password Visibility System (Eye Icon)
 */
function initPasswordToggleSystem() {
    document.addEventListener('click', function(e) {
        const toggleBtn = e.target.closest('.toggle-password');
        if (!toggleBtn) return;

        e.preventDefault();

        // 1. Target input via data-target selector
        let input = null;
        if (toggleBtn.dataset.target) {
            input = document.querySelector(toggleBtn.dataset.target);
        }

        // 2. Target input within the same input-group
        if (!input) {
            const inputGroup = toggleBtn.closest('.input-group');
            if (inputGroup) {
                input = inputGroup.querySelector('input[type="password"], input[type="text"]');
            }
        }

        if (!input) return;

        const isPassword = input.type === 'password';
        input.type = isPassword ? 'text' : 'password';

        // 3. Update Icon & Accessibility labels
        const icon = toggleBtn.querySelector('i');
        if (icon) {
            if (isPassword) {
                icon.className = 'bi bi-eye-slash text-primary';
                toggleBtn.setAttribute('title', 'Sembunyikan kata sandi');
                toggleBtn.setAttribute('aria-label', 'Sembunyikan kata sandi');
            } else {
                icon.className = 'bi bi-eye text-muted';
                toggleBtn.setAttribute('title', 'Lihat kata sandi');
                toggleBtn.setAttribute('aria-label', 'Lihat kata sandi');
            }
        }

        // 4. Focus with cursor at end of input
        input.focus();
        if (input.value) {
            const len = input.value.length;
            input.setSelectionRange(len, len);
        }
    });
}


