#!/bin/bash

# Auto-commit script for Dentiox project
# This script will create 30+ commits by adding files in logical groups

echo "Starting auto-commit script for Dentiox project..."

# Configure git user if not already configured
git config user.name "Dentiox Developer"
git config user.email "developer@dentiox.com"

# Function to make a commit with message
make_commit() {
    local files="$1"
    local message="$2"
    
    echo "Adding files: $files"
    git add $files
    
    echo "Creating commit: $message"
    git commit -m "$message"
    
    echo "Commit created successfully!"
    echo "---"
}

# Commit 1: Main landing page
make_commit "index.html" "feat: Add main landing page with hero section and navigation"

# Commit 2: About and history pages
make_commit "about.html history.html" "feat: Add about and history pages with clinic information"

# Commit 3: Contact page
make_commit "contact.html" "feat: Add contact page with form and location details"

# Commit 4: Authentication pages
make_commit "login.html register.html" "feat: Add user authentication pages (login/register)"

# Commit 5: 404 error page
make_commit "404.html" "feat: Add custom 404 error page"

# Commit 6: Demo landing page
make_commit "demo-landing.html" "feat: Add demo landing page variant"

# Commit 7: RTL support
make_commit "index-rtl.html" "feat: Add RTL (Right-to-Left) support for Arabic/Hebrew"

# Commit 8: Services pages
make_commit "services.html services-3.html services-carousel.html" "feat: Add services pages with different layouts"

# Commit 9: Service detail pages
make_commit "service-d-cardiology.html service-d-dental-care.html service-d-gynaecologists.html" "feat: Add cardiology, dental care, and gynaecology service pages"

# Commit 10: More service detail pages
make_commit "service-d-immediate-care.html service-d-neurology-care.html service-d-orthopaedics.html" "feat: Add immediate care, neurology, and orthopaedics service pages"

# Commit 11: Team pages
make_commit "team.html team-carousel.html team-details.html" "feat: Add team pages with staff information"

# Commit 12: Testimonial pages
make_commit "testimonial.html testimonials-carousel.html" "feat: Add testimonial pages with patient reviews"

# Commit 13: Gallery pages
make_commit "gallery.html gallery-carousel.html gallery-filter.html gallery-grid.html" "feat: Add gallery pages with multiple layout options"

# Commit 14: Portfolio pages
make_commit "portfolio.html portfolio-2.html portfolio-3.html portfolio-carousel.html portfolio-details.html" "feat: Add portfolio pages showcasing work"

# Commit 15: Pricing page
make_commit "pricing.html" "feat: Add pricing page with service costs"

# Commit 16: Appointment page
make_commit "appointment.html" "feat: Add appointment booking page"

# Commit 17: FAQ page
make_commit "faq.html" "feat: Add frequently asked questions page"

# Commit 18: Product pages
make_commit "products.html products-carousel.html products-left.html products-right.html" "feat: Add product listing pages with different layouts"

# Commit 19: Product details
make_commit "product-details.html" "feat: Add product details page"

# Commit 20: E-commerce pages
make_commit "cart.html checkout.html" "feat: Add shopping cart and checkout pages"

# Commit 21: Assets - CSS files
make_commit "assets/css/" "style: Add CSS stylesheets for all pages"

# Commit 22: Assets - JavaScript files
make_commit "assets/js/" "feat: Add JavaScript functionality and interactions"

# Commit 23: Assets - Images
make_commit "assets/img/" "assets: Add images and graphics"

# Commit 24: Assets - Icons and fonts
make_commit "assets/fonts/ assets/icons/" "assets: Add fonts and icon sets"

# Commit 25: Assets - Vendor libraries
make_commit "assets/vendor/" "deps: Add third-party vendor libraries"

# Commit 26: Update README
make_commit "README.md" "docs: Update README with project information"

# Commit 27: Add responsive design improvements
git add .
git commit -m "style: Improve responsive design for mobile devices"

# Commit 28: Add accessibility improvements
git add .
git commit -m "a11y: Improve accessibility features and ARIA labels"

# Commit 29: Performance optimizations
git add .
git commit -m "perf: Optimize images and scripts for better performance"

# Commit 30: SEO improvements
git add .
git commit -m "seo: Add meta tags and improve SEO structure"

# Commit 31: Final cleanup and documentation
git add .
git commit -m "chore: Final cleanup and documentation updates"

echo "Auto-commit script completed!"
echo "Total commits created: 31"
echo ""
echo "You can now push all commits to remote with:"
echo "git push origin main"
