# GPCCC Global Website Prototype v1.0 — Android se use karne ke steps

## Is ZIP mein kya hai?
- Multiple pages: Home, About, Governance, Participation, Climate & Peace, Research, Trust & Privacy, Roadmap, Join, Login, Signup, Dashboard.
- Light blue + light cream design, responsive/mobile layout.
- Custom SVG illustrations (globe/community, climate landscape, privacy shield) jo site ke andar hi hain.
- Research links: UNDP/People Powered digital participation guide, UN University climate-peace report, UN Climate Security Mechanism toolbox, European Commission data-protection principles, OWASP security guidance.
- Supabase Auth integration starter; default DEMO_MODE on hai. Live authentication by default **enabled nahi** hai.

## Android par GitHub mein upload karna
1. ZIP ko phone par download karke Files app se extract karein.
2. Chrome mein github.com kholein aur sign in karein.
3. New repository banayein, naam `gpccc-global-website` rakhein. Public karne se pehle yaad rakhein: repository ka code sabko dikhega; kabhi bhi secret key/password upload na karein.
4. Repository mein **Add file → Upload files** par tap karein. Extract kiye folder ke andar ki files/folders upload karein: `index.html`, pages, `assets`, `css`, `js`, `config.js`, `supabase-schema.sql`, README.
5. Commit changes karein.
6. Repository **Settings → Pages** mein Build and deployment ke liye `Deploy from a branch`, branch `main`, folder `/(root)` choose karke Save karein. GitHub Pages URL banne mein kuch minutes lag sakte hain.

## Login ko live kaise karein (optional)
1. Supabase par apna project banayein aur email/password authentication configure karein.
2. Authentication mein email confirmation aur password reset URLs configure karein.
3. SQL Editor mein `supabase-schema.sql` ko review karke run karein. Policies/RLS ko samjhe bina user data collect na karein.
4. Project Settings/API se **Project URL** aur **publishable/anon key** lein. Sirf publishable/anon key `config.js` mein add karein. `DEMO_MODE: false` set karein.
5. **Service role/secret key kabhi bhi `config.js`, GitHub ya browser code mein mat daalein.**
6. Pehle test account se signup, email confirmation, login, reset aur logout test karein. Security rules ki expert review karayein.

### Security sachchai
- Is starter mein login page ka design aur Supabase Auth integration ka starter code hai, lekin current default demo mode mein real login kaam nahi karta.
- Supabase Auth password handling provide karta hai; GPCCC ko raw passwords kabhi save nahi karne chahiye.
- Browser-based auth session settings, access policies, hosting aur deployment ka security review zaroori hai. High-risk/production system ke liye secure server-side/BFF session cookies (HttpOnly, Secure, SameSite), rate limiting, MFA for admins, logging redaction, backup and incident-response plan consider karein.
- `supabase-schema.sql` sirf minimal profile table ka starter hai. Ismein public voting/identity system nahi hai.
- Abhi koi official voting, one-human-one-vote verification, encrypted ballot box, identity document verification, AI early-warning engine, admin panel ya 5-billion-user scale system implemented nahi hai.

## Research aur international legal compliance
Research page par listed official sources initial starting points hain, GPCCC ke liye endorsement nahi. Har country mein data protection, fundraising, NGO registration, elections/consultation, consumer/e-commerce, accessibility, data transfers aur cybersecurity obligations alag ho sakte hain. Website ko “GDPR compliant” ya kisi bhi country mein legally approved tab tak na likhein jab tak actual system ka legal review na ho.

## Important status disclosure
GPCCC abhi proposed independent research initiative / prototype hai. Yeh UN body, government institution, registered NGO ya official election authority nahi hai. Consultation future mein non-binding public opinion exercise hi hogi, jab tak relevant law aur authority kuch aur na establish kare.

## GitHub Pages limitation
GitHub Pages static hosting hai; yeh backend database, secret server-side keys, secure administrative workflows ya production-grade vote processing apne aap provide nahi karta. Login live karne ke liye external auth provider configuration zaroori hai. High-risk features ke liye backend, security audit aur legal review alag se chahiye.
