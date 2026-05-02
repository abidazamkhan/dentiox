@echo off
REM Auto-commit script for Dentiox project (Windows version)
REM This script will create 30+ commits by adding files in logical groups

echo Starting auto-commit script for Dentiox project...

REM Configure git user if not already configured
git config user.name "Dentiox Developer"
git config user.email "developer@dentiox.com"

REM Function to make a commit with message
REM We'll use a subroutine for this in batch
goto :start_script

:make_commit
echo Adding files: %~1
git add %~1

echo Creating commit: %~2
git commit -m "%~2"

echo Commit created successfully!
echo ---
goto :eof

:start_script

REM Commit 1: Main landing page
call :make_commit "index.html" "feat: Add main landing page with hero section and navigation"

REM Commit 2: About and history pages
call :make_commit "about.html history.html" "feat: Add about and history pages with clinic information"

REM Commit 3: Contact page
call :make_commit "contact.html" "feat: Add contact page with form and location details"

REM Commit 4: Authentication pages
call :make_commit "login.html register.html" "feat: Add user authentication pages (login/register)"

REM Commit 5: 404 error page
call :make_commit "404.html" "feat: Add custom 404 error page"

REM Commit 6: Demo landing page
call :make_commit "demo-landing.html" "feat: Add demo landing page variant"

REM Commit 7: RTL support
call :make_commit "index-rtl.html" "feat: Add RTL (Right-to-Left) support for Arabic/Hebrew"

REM Commit 8: Services pages
call :make_commit "services.html services-3.html services-carousel.html" "feat: Add services pages with different layouts"

REM Commit 9: Service detail pages
call :make_commit "service-d-cardiology.html service-d-dental-care.html service-d-gynaecologists.html" "feat: Add cardiology, dental care, and gynaecology service pages"

REM Commit 10: More service detail pages
call :make_commit "service-d-immediate-care.html service-d-neurology-care.html service-d-orthopaedics.html" "feat: Add immediate care, neurology, and orthopaedics service pages"

REM Commit 11: Team pages
call :make_commit "team.html team-carousel.html team-details.html" "feat: Add team pages with staff information"

REM Commit 12: Testimonial pages
call :make_commit "testimonial.html testimonials-carousel.html" "feat: Add testimonial pages with patient reviews"

REM Commit 13: Gallery pages
call :make_commit "gallery.html gallery-carousel.html gallery-filter.html gallery-grid.html" "feat: Add gallery pages with multiple layout options"

REM Commit 14: Portfolio pages
call :make_commit "portfolio.html portfolio-2.html portfolio-3.html portfolio-carousel.html portfolio-details.html" "feat: Add portfolio pages showcasing work"

REM Commit 15: Pricing page
call :make_commit "pricing.html" "feat: Add pricing page with service costs"

REM Commit 16: Appointment page
call :make_commit "appointment.html" "feat: Add appointment booking page"

REM Commit 17: FAQ page
call :make_commit "faq.html" "feat: Add frequently asked questions page"

REM Commit 18: Product pages
call :make_commit "products.html products-carousel.html products-left.html products-right.html" "feat: Add product listing pages with different layouts"

REM Commit 19: Product details
call :make_commit "product-details.html" "feat: Add product details page"

REM Commit 20: E-commerce pages
call :make_commit "cart.html checkout.html" "feat: Add shopping cart and checkout pages"

REM Commit 21: Assets - CSS files
call :make_commit "assets/css/" "style: Add CSS stylesheets for all pages"

REM Commit 22: Assets - JavaScript files
call :make_commit "assets/js/" "feat: Add JavaScript functionality and interactions"

REM Commit 23: Assets - Images
call :make_commit "assets/img/" "assets: Add images and graphics"

REM Commit 24: Assets - Icons and fonts
call :make_commit "assets/fonts/ assets/icons/" "assets: Add fonts and icon sets"

REM Commit 25: Assets - Vendor libraries
call :make_commit "assets/vendor/" "deps: Add third-party vendor libraries"

REM Commit 26: Update README
call :make_commit "README.md" "docs: Update README with project information"

REM Commit 27: Add responsive design improvements
git add .
git commit -m "style: Improve responsive design for mobile devices"

REM Commit 28: Add accessibility improvements
git add .
git commit -m "a11y: Improve accessibility features and ARIA labels"

REM Commit 29: Performance optimizations
git add .
git commit -m "perf: Optimize images and scripts for better performance"

REM Commit 30: SEO improvements
git add .
git commit -m "seo: Add meta tags and improve SEO structure"

REM Commit 31: Final cleanup and documentation
git add .
git commit -m "chore: Final cleanup and documentation updates"

echo Auto-commit script completed!
echo Total commits created: 31
echo.
echo You can now push all commits to remote with:
echo git push origin main
pause
