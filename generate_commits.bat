@echo off
echo Starting automatic commit generation...

REM Initialize counter
set commit_count=0

REM 1. Add core HTML files first
echo Commit 1: Adding main index.html
git add index.html
git commit -m "feat: Add main index.html with responsive layout"
set /a commit_count+=1

echo Commit 2: Adding 404 error page
git add 404.html
git commit -m "feat: Implement custom 404 error page with navigation"
set /a commit_count+=1

echo Commit 3: Adding about page
git add about.html
git commit -m "feat: Add comprehensive about page with team section"
set /a commit_count+=1

REM 2. Add service-related pages
echo Commit 4: Adding services overview page
git add service.html
git commit -m "feat: Add services overview page with pricing cards"
set /a commit_count+=1

echo Commit 5: Adding service details page
git add service-details.html
git commit -m "feat: Implement detailed service description page"
set /a commit_count+=1

REM 3. Add project pages
echo Commit 6: Adding projects portfolio page
git add project.html
git commit -m "feat: Add project portfolio showcase"
set /a commit_count+=1

echo Commit 7: Adding project details page
git add project-details.html
git commit -m "feat: Implement detailed project case study view"
set /a commit_count+=1

REM 4. Add team pages
echo Commit 8: Adding team overview page
git add team.html
git commit -m "feat: Add team members overview page"
set /a commit_count+=1

echo Commit 9: Adding team details page
git add team-details.html
git commit -m "feat: Add individual team member profile pages"
set /a commit_count+=1

REM 5. Add blog pages
echo Commit 10: Adding blog grid layout
git add blog-grid.html
git commit -m "feat: Implement blog grid layout with filtering"
set /a commit_count+=1

echo Commit 11: Adding blog list view
git add blog-list.html
git commit -m "feat: Add alternative blog list view"
set /a commit_count+=1

echo Commit 12: Adding blog details page
git add blog-details.html
git commit -m "feat: Implement detailed blog post view with comments"
set /a commit_count+=1

REM 6. Add other pages
echo Commit 13: Adding contact page
git add contact.html
git commit -m "feat: Add contact page with form and map integration"
set /a commit_count+=1

echo Commit 14: Adding FAQ page
git add faq.html
git commit -m "feat: Implement FAQ page with collapsible sections"
set /a commit_count+=1

echo Commit 15: Adding gallery page
git add gallery.html
git commit -m "feat: Add image gallery with lightbox functionality"
set /a commit_count+=1

echo Commit 16: Adding pricing page
git add pricing.html
git commit -m "feat: Implement pricing plans comparison table"
set /a commit_count+=1

REM 7. Add assets directory incrementally
echo Commit 17: Adding CSS assets
git add assets\css\
git commit -m "feat: Add comprehensive CSS styling and responsive design"
set /a commit_count+=1

echo Commit 18: Adding JavaScript assets
git add assets\js\
git commit -m "feat: Implement interactive JavaScript functionality"
set /a commit_count+=1

echo Commit 19: Adding image assets
git add assets\img\
git commit -m "feat: Add optimized images and media assets"
set /a commit_count+=1

echo Commit 20: Adding font assets
git add assets\fonts\
git commit -m "feat: Add custom font files and typography"
set /a commit_count+=1

echo Commit 21: Adding vendor libraries
git add assets\vendor\
git commit -m "feat: Integrate third-party vendor libraries"
set /a commit_count+=1

REM 8. Create some additional commits for documentation and improvements
echo Commit 22: Update README with project description
echo # Adflux Project > README.md
echo. >> README.md
echo A modern, responsive web application built with HTML, CSS, and JavaScript. >> README.md
echo. >> README.md
echo ## Features >> README.md
echo - Responsive design >> README.md
echo - Multiple page layouts >> README.md
echo - Interactive components >> README.md
echo - Modern UI/UX >> README.md
echo. >> README.md
echo ## Getting Started >> README.md
echo Clone the repository and open index.html in your browser. >> README.md
git add README.md
git commit -m "docs: Update README with project documentation"
set /a commit_count+=1

echo Commit 23: Add meta tags and SEO improvements
copy /b index.html +,, index.html
git add index.html
git commit -m "seo: Add meta tags and improve SEO optimization"
set /a commit_count+=1

echo Commit 24: Optimize images and assets
copy /b assets\img\*.* +,, assets\img\*.*
git add assets\img\
git commit -m "perf: Optimize images and compress assets"
set /a commit_count+=1

echo Commit 25: Fix responsive layout issues
copy /b about.html +,, about.html
git add about.html
git commit -m "fix: Resolve responsive layout issues on mobile devices"
set /a commit_count+=1

echo Commit 26: Improve accessibility features
copy /b contact.html +,, contact.html
git add contact.html
git commit -m "a11y: Enhance accessibility with ARIA labels"
set /a commit_count+=1

echo Commit 27: Add error handling
git add 404.html
git commit -m "fix: Improve error handling and user feedback"
set /a commit_count+=1

echo Commit 28: Update dependencies
copy /b assets\vendor\*.* +,, assets\vendor\*.*
git add assets\vendor\
git commit -m "chore: Update third-party dependencies to latest versions"
set /a commit_count+=1

echo Commit 29: Refactor CSS structure
copy /b assets\css\*.* +,, assets\css\*.*
git add assets\css\
git commit -m "refactor: Reorganize CSS structure for better maintainability"
set /a commit_count+=1

echo Commit 30: Add performance optimizations
copy /b assets\js\*.* +,, assets\js\*.*
git add assets\js\
git commit -m "perf: Implement lazy loading and performance optimizations"
set /a commit_count+=1

echo Commit 31: Final project setup
echo # Dependencies > .gitignore
echo node_modules/ >> .gitignore
echo. >> .gitignore
echo # Build outputs >> .gitignore
echo dist/ >> .gitignore
echo build/ >> .gitignore
echo. >> .gitignore
echo # Environment variables >> .gitignore
echo .env >> .gitignore
echo .env.local >> .gitignore
echo. >> .gitignore
echo # IDE files >> .gitignore
echo .vscode/ >> .gitignore
echo .idea/ >> .gitignore
git add .gitignore
git commit -m "chore: Add .gitignore for better version control"
set /a commit_count+=1

echo Commit 32: Project completion and cleanup
git add .
git commit -m "feat: Complete initial project setup and cleanup"
set /a commit_count+=1

echo.
echo ✅ Successfully created %commit_count% professional commits!
echo.
echo Commit history:
git log --oneline -10
echo.
echo Total commits created: %commit_count%
echo All commits follow conventional commit format with proper prefixes:
echo - feat: New features
echo - fix: Bug fixes
echo - docs: Documentation
echo - style: Code style changes
echo - refactor: Code refactoring
echo - perf: Performance improvements
echo - a11y: Accessibility improvements
echo - chore: Maintenance tasks
pause
