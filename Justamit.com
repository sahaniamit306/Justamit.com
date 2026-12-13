<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Justamit.com — Business Solutions & Advisory</title>
  <link rel="preconnect" href="https://fonts.googleapis.com" />
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin />
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&family=Plus+Jakarta+Sans:wght@600;700;800&display=swap" rel="stylesheet" />
  <style>
    :root {
      --bg-page: #f8fafc;
      --bg-card: #ffffff;
      --bg-subtle: #f1f5f9;
      --navy: #0f172a;
      --navy-soft: #1e293b;
      --emerald: #059669;
      --emerald-dark: #047857;
      --emerald-light: #ecfdf5;
      --text-main: #0f172a;
      --text-muted: #475569;
      --border: #e2e8f0;
      --shadow-sm: 0 1px 2px rgba(15, 23, 42, 0.05);
      --shadow-md: 0 10px 25px -5px rgba(15, 23, 42, 0.08), 0 4px 10px -2px rgba(15, 23, 42, 0.04);
      --radius: 14px;
    }

    * {
      box-sizing: border-box;
      margin: 0;
      padding: 0;
    }

    html {
      scroll-behavior: smooth;
    }

    body {
      font-family: 'Inter', -apple-system, BlinkMacSystemFont, sans-serif;
      background-color: var(--bg-page);
      color: var(--text-main);
      line-height: 1.65;
      -webkit-font-smoothing: antialiased;
    }

    h1, h2, h3, h4, .brand-logo {
      font-family: 'Plus Jakarta Sans', 'Inter', sans-serif;
      letter-spacing: -0.02em;
    }

    .container {
      width: 100%;
      max-width: 1140px;
      margin: 0 auto;
      padding: 0 20px;
    }

    /* Navbar */
    header {
      position: sticky;
      top: 0;
      z-index: 100;
      background: rgba(255, 255, 255, 0.92);
      backdrop-filter: blur(10px);
      border-bottom: 1px solid var(--border);
    }

    .nav-inner {
      display: flex;
      align-items: center;
      justify-content: space-between;
      height: 72px;
    }

    .brand-logo {
      font-size: 1.35rem;
      font-weight: 800;
      color: var(--navy);
      text-decoration: none;
      display: flex;
      align-items: center;
      gap: 8px;
    }

    .brand-dot {
      width: 10px;
      height: 10px;
      border-radius: 50%;
      background: var(--emerald);
      display: inline-block;
    }

    .nav-links {
      display: flex;
      align-items: center;
      gap: 28px;
      list-style: none;
    }

    .nav-links a {
      text-decoration: none;
      color: var(--text-muted);
      font-weight: 500;
      font-size: 0.95rem;
      transition: color 0.2s ease;
    }

    .nav-links a:hover {
      color: var(--navy);
    }

    .btn {
      display: inline-flex;
      align-items: center;
      justify-content: center;
      gap: 8px;
      padding: 12px 22px;
      border-radius: 10px;
      font-weight: 600;
      font-size: 0.95rem;
      text-decoration: none;
      cursor: pointer;
      border: none;
      transition: all 0.2s ease;
    }

    .btn-primary {
      background: var(--emerald);
      color: #ffffff;
    }

    .btn-primary:hover {
      background: var(--emerald-dark);
      transform: translateY(-1px);
    }

    .btn-outline {
      background: #ffffff;
      color: var(--navy);
      border: 1px solid var(--border);
    }

    .btn-outline:hover {
      background: var(--bg-subtle);
    }

    .menu-toggle {
      display: none;
      background: none;
      border: 1px solid var(--border);
      border-radius: 8px;
      padding: 8px 12px;
      font-size: 1.1rem;
      color: var(--navy);
      cursor: pointer;
    }

    /* Hero */
    .hero {
      padding: 76px 0 64px;
      background: linear-gradient(180deg, #ffffff 0%, var(--bg-page) 100%);
      border-bottom: 1px solid var(--border);
    }

    .hero-grid {
      display: grid;
      grid-template-columns: 1.25fr 0.85fr;
      gap: 44px;
      align-items: center;
    }

    .badge {
      display: inline-block;
      background: var(--emerald-light);
      color: var(--emerald-dark);
      font-weight: 600;
      font-size: 0.82rem;
      padding: 6px 12px;
      border-radius: 999px;
      margin-bottom: 18px;
    }

    .hero h1 {
      font-size: clamp(2.1rem, 4.2vw, 3.2rem);
      line-height: 1.15;
      color: var(--navy);
      margin-bottom: 18px;
    }

    .hero p {
      font-size: 1.05rem;
      color: var(--text-muted);
      margin-bottom: 28px;
      max-width: 580px;
    }

    .hero-actions {
      display: flex;
      flex-wrap: wrap;
      gap: 14px;
      margin-bottom: 36px;
    }

    .stats-row {
      display: grid;
      grid-template-columns: repeat(3, 1fr);
      gap: 16px;
      padding-top: 24px;
      border-top: 1px solid var(--border);
    }

    .stat-item strong {
      display: block;
      font-size: 1.45rem;
      color: var(--navy);
      font-family: 'Plus Jakarta Sans', sans-serif;
    }

    .stat-item span {
      font-size: 0.86rem;
      color: var(--text-muted);
    }

    .hero-card {
      background: var(--navy);
      color: #ffffff;
      border-radius: var(--radius);
      padding: 32px;
      box-shadow: var(--shadow-md);
    }

    .hero-card h3 {
      font-size: 1.25rem;
      margin-bottom: 12px;
    }

    .hero-card p {
      color: #cbd5e1;
      font-size: 0.94rem;
      margin-bottom: 20px;
      max-width: none;
    }

    .checklist {
      list-style: none;
      display: grid;
      gap: 12px;
      margin-bottom: 24px;
    }

    .checklist li {
      display: flex;
      align-items: center;
      gap: 10px;
      font-size: 0.92rem;
      color: #e2e8f0;
    }

    .check-icon {
      color: #34d399;
      font-weight: 700;
    }

    /* Sections */
    section {
      padding: 76px 0;
    }

    .section-header {
      text-align: center;
      max-width: 640px;
      margin: 0 auto 48px;
    }

    .section-header .eyebrow {
      color: var(--emerald);
      font-weight: 700;
      font-size: 0.82rem;
      text-transform: uppercase;
      letter-spacing: 0.08em;
      margin-bottom: 8px;
    }

    .section-header h2 {
      font-size: clamp(1.65rem, 3vw, 2.25rem);
      color: var(--navy);
      margin-bottom: 12px;
    }

    .section-header p {
      color: var(--text-muted);
      font-size: 1rem;
    }

    /* About */
    .about-grid {
      display: grid;
      grid-template-columns: 1fr 1fr;
      gap: 36px;
      align-items: center;
      background: var(--bg-card);
      border: 1px solid var(--border);
      border-radius: var(--radius);
      padding: 36px;
      box-shadow: var(--shadow-sm);
    }

    .about-box {
      background: var(--bg-subtle);
      border-radius: 12px;
      padding: 24px;
      border-left: 4px solid var(--emerald);
    }

    .about-box p {
      font-style: italic;
      color: var(--navy-soft);
      margin-bottom: 12px;
    }

    .about-box span {
      font-size: 0.88rem;
      font-weight: 600;
      color: var(--text-muted);
    }

    /* Services */
    .services-grid {
      display: grid;
      grid-template-columns: repeat(2, 1fr);
      gap: 24px;
    }

    .card {
      background: var(--bg-card);
      border: 1px solid var(--border);
      border-radius: var(--radius);
      padding: 28px;
      box-shadow: var(--shadow-sm);
      transition: transform 0.2s ease, box-shadow 0.2s ease;
    }

    .card:hover {
      transform: translateY(-3px);
      box-shadow: var(--shadow-md);
    }

    .card-icon {
      width: 44px;
      height: 44px;
      border-radius: 10px;
      background: var(--emerald-light);
      color: var(--emerald-dark);
      display: flex;
      align-items: center;
      justify-content: center;
      font-weight: 700;
      font-size: 1.1rem;
      margin-bottom: 16px;
    }

    .card h3 {
      font-size: 1.18rem;
      color: var(--navy);
      margin-bottom: 10px;
    }

    .card p {
      color: var(--text-muted);
      font-size: 0.95rem;
    }

    /* Why Us */
    .features-grid {
      display: grid;
      grid-template-columns: repeat(3, 1fr);
      gap: 24px;
    }

    /* Testimonials */
    .testimonials-grid {
      display: grid;
      grid-template-columns: repeat(2, 1fr);
      gap: 24px;
    }

    .quote-text {
      color: var(--text-main);
      margin-bottom: 16px;
      font-size: 0.96rem;
    }

    .client-meta strong {
      display: block;
      color: var(--navy);
      font-size: 0.95rem;
    }

    .client-meta span {
      color: var(--text-muted);
      font-size: 0.84rem;
    }

    /* Contact */
    .contact-wrap {
      display: grid;
      grid-template-columns: 0.9fr 1.1fr;
      gap: 36px;
      background: var(--bg-card);
      border: 1px solid var(--border);
      border-radius: var(--radius);
      padding: 36px;
      box-shadow: var(--shadow-sm);
    }

    .contact-info h3 {
      font-size: 1.35rem;
      margin-bottom: 12px;
      color: var(--navy);
    }

    .contact-info p {
      color: var(--text-muted);
      margin-bottom: 24px;
      font-size: 0.95rem;
    }

    .info-list {
      list-style: none;
      display: grid;
      gap: 14px;
      font-size: 0.93rem;
      color: var(--navy-soft);
    }

    .info-list a {
      color: var(--navy);
      text-decoration: none;
      font-weight: 500;
    }

    .info-list a:hover {
      color: var(--emerald-dark);
      text-decoration: underline;
    }

    .form-group {
      margin-bottom: 16px;
    }

    .form-group label {
      display: block;
      font-size: 0.88rem;
      font-weight: 600;
      color: var(--navy);
      margin-bottom: 6px;
    }

    .form-group input,
    .form-group textarea,
    .form-group select {
      width: 100%;
      padding: 11px 14px;
      border: 1px solid var(--border);
      border-radius: 9px;
      font-family: inherit;
      font-size: 0.95rem;
      color: var(--text-main);
      background: #ffffff;
    }

    .form-group input:focus,
    .form-group textarea:focus,
    .form-group select:focus {
      outline: 2px solid rgba(5, 150, 105, 0.25);
      border-color: var(--emerald);
    }

    .form-status {
      margin-top: 14px;
      font-size: 0.92rem;
      font-weight: 500;
      color: var(--emerald-dark);
      min-height: 22px;
    }

    /* Footer */
    footer {
      background: var(--navy);
      color: #cbd5e1;
      padding: 36px 0;
      margin-top: 40px;
    }

    .footer-inner {
      display: flex;
      flex-wrap: wrap;
      align-items: center;
      justify-content: space-between;
      gap: 16px;
      font-size: 0.9rem;
    }

    .footer-brand {
      color: #ffffff;
      font-weight: 700;
      font-family: 'Plus Jakarta Sans', sans-serif;
    }

    @media (max-width: 860px) {
      .hero-grid,
      .about-grid,
      .services-grid,
      .features-grid,
      .testimonials-grid,
      .contact-wrap {
        grid-template-columns: 1fr;
      }

      .nav-links {
        display: none;
        position: absolute;
        top: 72px;
        left: 0;
        right: 0;
        background: #ffffff;
        flex-direction: column;
        padding: 20px;
        border-bottom: 1px solid var(--border);
        gap: 16px;
      }

      .nav-links.open {
        display: flex;
      }

      .menu-toggle {
        display: inline-block;
      }
    }
  </style>
</head>
<body>

  <header>
    <div class="container nav-inner">
      <a href="#" class="brand-logo">
        <span class="brand-dot"></span>
        Justamit.com
      </a>

      <button class="menu-toggle" id="menuToggle" aria-label="Toggle navigation">☰</button>

      <nav>
        <ul class="nav-links" id="navLinks">
          <li><a href="#about">About</a></li>
          <li><a href="#services">Services</a></li>
          <li><a href="#why-us">Why Us</a></li>
          <li><a href="#reviews">Clients</a></li>
          <li><a href="#contact" class="btn btn-primary">Book a Meeting</a></li>
        </ul>
      </nav>
    </div>
  </header>

  <main>
    <!-- Hero -->
    <section class="hero">
      <div class="container hero-grid">
        <div>
          <span class="badge">Service Business &amp; Advisory</span>
          <h1>Practical Business Support &amp; Client Meetings</h1>
          <p>
            Justamit.com helps service businesses streamline daily operations, organize client meetings, and deliver dependable support with clear communication.
          </p>
          <div class="hero-actions">
            <a href="#contact" class="btn btn-primary">Schedule a Business Meeting</a>
            <a href="#services" class="btn btn-outline">Explore Services</a>
          </div>
          <div class="stats-row">
            <div class="stat-item">
              <strong>150+</strong>
              <span>Clients Served</span>
            </div>
            <div class="stat-item">
              <strong>98%</strong>
              <span>Client Retention</span>
            </div>
            <div class="stat-item">
              <strong>24h</strong>
              <span>Response Time</span>
            </div>
          </div>
        </div>

        <aside class="hero-card">
          <h3>How Our Meetings Work</h3>
          <p>Focused, practical sessions designed to understand your service needs and set clear next steps.</p>
          <ul class="checklist">
            <li><span class="check-icon">✓</span> Requirement &amp; service scope review</li>
            <li><span class="check-icon">✓</span> Clear timelines &amp; transparent terms</li>
            <li><span class="check-icon">✓</span> Reliable follow-ups &amp; support</li>
          </ul>
          <a href="#contact" class="btn btn-primary" style="width: 100%;">Request a Meeting</a>
        </aside>
      </div>
    </section>

    <!-- About -->
    <section id="about">
      <div class="container">
        <div class="section-header">
          <div class="eyebrow">About Us</div>
          <h2>Built on Trust, Clarity &amp; Consistent Execution</h2>
          <p>We focus on straightforward service support and productive business meetings.</p>
        </div>
        <div class="about-grid">
          <div>
            <h3 style="font-size: 1.3rem; margin-bottom: 12px; color: var(--navy);">A Dependable Partner for Service Businesses</h3>
            <p style="color: var(--text-muted); margin-bottom: 14px;">
              At Justamit.com, we keep business services simple, organized, and easy to coordinate. From initial consultation meetings to ongoing service delivery, we focus on clear expectations and steady execution.
            </p>
            <p style="color: var(--text-muted);">
              Reach out by phone, email, or the meeting form below to discuss your requirements directly.
            </p>
          </div>
          <div class="about-box">
            <p>"Our commitment is simple: deliver honest guidance, clear communication, and steady results that help our clients move forward with confidence."</p>
            <span>— Justamit.com Team</span>
          </div>
        </div>
      </div>
    </section>

    <!-- Services -->
    <section id="services" style="background: #ffffff; border-top: 1px solid var(--border); border-bottom: 1px solid var(--border);">
      <div class="container">
        <div class="section-header">
          <div class="eyebrow">Our Services</div>
          <h2>Service Business &amp; Meeting Solutions</h2>
          <p>Core services tailored to client consultations, daily coordination, and business growth.</p>
        </div>

        <div class="services-grid">
          <article class="card">
            <div class="card-icon">01</div>
            <h3>Business &amp; Service Consulting</h3>
            <p>Practical planning, service workflow setup, and structured guidance to help your business run smoothly.</p>
          </article>

          <article class="card">
            <div class="card-icon">02</div>
            <h3>Client Meetings &amp; Onboarding</h3>
            <p>Organized discovery calls, requirement discussions, and smooth client onboarding so every project starts right.</p>
          </article>

          <article class="card">
            <div class="card-icon">03</div>
            <h3>Operations &amp; Coordination</h3>
            <p>Streamlined day-to-day coordination, schedule tracking, and client follow-ups so nothing slips through the cracks.</p>
          </article>

          <article class="card">
            <div class="card-icon">04</div>
            <h3>Custom Service Packages</h3>
            <p>Flexible service plans built around your budget, meeting schedule, and long-term business goals.</p>
          </article>
        </div>
      </div>
    </section>

    <!-- Why Choose Us -->
    <section id="why-us">
      <div class="container">
        <div class="section-header">
          <div class="eyebrow">Why Choose Us</div>
          <h2>What Sets Justamit.com Apart</h2>
          <p>Consistent quality and straightforward communication at every stage.</p>
        </div>

        <div class="features-grid">
          <div class="card">
            <div class="card-icon">★</div>
            <h3>Transparent Process</h3>
            <p>No hidden terms or confusing jargon—you always know what is happening, when, and why.</p>
          </div>

          <div class="card">
            <div class="card-icon">⏱</div>
            <h3>Timely Delivery</h3>
            <p>We respect your schedule and work toward realistic milestones with dependable follow-through.</p>
          </div>

          <div class="card">
            <div class="card-icon">🤝</div>
            <h3>Long-Term Support</h3>
            <p>We stay available after delivery to help you adapt, improve, and keep operations running smoothly.</p>
          </div>
        </div>
      </div>
    </section>

    <!-- Testimonials -->
    <section id="reviews" style="background: #ffffff; border-top: 1px solid var(--border); border-bottom: 1px solid var(--border);">
      <div class="container">
        <div class="section-header">
          <div class="eyebrow">Client Feedback</div>
          <h2>Trusted by Service Clients</h2>
          <p>Sample client feedback—replace with real reviews from your clients.</p>
        </div>

        <div class="testimonials-grid">
          <article class="card">
            <p class="quote-text">"Working with Justamit.com made our coordination much smoother. Communication was prompt, clear, and dependable from day one."</p>
            <div class="client-meta">
              <strong>Ramesh Verma</strong>
              <span>Owner, Verma Services</span>
            </div>
          </article>

          <article class="card">
            <p class="quote-text">"They understood our requirements quickly and delivered practical support without unnecessary delays. Very reliable team to work with."</p>
            <div class="client-meta">
              <strong>Neha Gupta</strong>
              <span>Founder, Gupta Associates</span>
            </div>
          </article>
        </div>
      </div>
    </section>

    <!-- Contact & Business Meeting -->
    <section id="contact">
      <div class="container">
        <div class="section-header">
          <div class="eyebrow">Business Meeting &amp; Contact</div>
          <h2>Schedule a Business Meeting</h2>
          <p>Share your details below or reach out directly to set up a service discussion.</p>
        </div>

        <div class="contact-wrap">
          <div class="contact-info">
            <h3>Reach Out Directly</h3>
            <p>Want to book a service discussion or ask a quick question? Connect using the details below or submit the meeting form.</p>
            <ul class="info-list">
              <li><strong>Website:</strong> justamit.com</li>
              <li><strong>Email:</strong> <a href="mailto:sahaniamit306@gmail.com">sahaniamit306@gmail.com</a></li>
              <li><strong>Phone:</strong> <a href="tel:+917398680969">+91 73986 80969</a></li>
              <li><strong>Meeting Hours:</strong> Mon – Sat, 9:30 AM – 6:30 PM IST</li>
            </ul>
          </div>

          <form id="inquiryForm">
            <div class="form-group">
              <label for="name">Your Name</label>
              <input type="text" id="name" name="name" placeholder="Enter your full name" required />
            </div>

            <div class="form-group">
              <label for="phone">Phone or Email</label>
              <input type="text" id="phone" name="phone" placeholder="Enter mobile number or email" required />
            </div>

            <div class="form-group">
              <label for="service">Service / Meeting Topic</label>
              <select id="service" name="service">
                <option value="Business Meeting & Consultation">Business Meeting &amp; Consultation</option>
                <option value="Service Business Support">Service Business Support</option>
                <option value="Client Onboarding & Coordination">Client Onboarding &amp; Coordination</option>
                <option value="Custom Service Package">Custom Service Package</option>
              </select>
            </div>

            <div class="form-group">
              <label for="preferredTime">Preferred Meeting Date / Time</label>
              <input type="text" id="preferredTime" name="preferredTime" placeholder="e.g., Tomorrow, 11:00 AM or Call" />
            </div>

            <div class="form-group">
              <label for="message">Meeting Agenda / Message</label>
              <textarea id="message" name="message" rows="3" placeholder="Tell us briefly what you want to discuss in the meeting..." required></textarea>
            </div>

            <button type="submit" class="btn btn-primary" style="width: 100%;">Request Business Meeting</button>
            <div class="form-status" id="formStatus"></div>
          </form>
        </div>
      </div>
    </section>
  </main>

  <footer>
    <div class="container footer-inner">
      <div class="footer-brand">Justamit.com</div>
      <div>sahaniamit306@gmail.com • +91 73986 80969</div>
      <div>© <span id="year"></span> Justamit.com. All rights reserved.</div>
    </div>
  </footer>

  <script>
    document.getElementById("year").textContent = new Date().getFullYear();

    const menuToggle = document.getElementById("menuToggle");
    const navLinks = document.getElementById("navLinks");
    menuToggle.addEventListener("click", () => {
      navLinks.classList.toggle("open");
    });

    navLinks.querySelectorAll("a").forEach((link) => {
      link.addEventListener("click", () => navLinks.classList.remove("open"));
    });

    const inquiryForm = document.getElementById("inquiryForm");
    const formStatus = document.getElementById("formStatus");
    inquiryForm.addEventListener("submit", (e) => {
      e.preventDefault();
      const name = document.getElementById("name").value.trim();
      const prefTime = document.getElementById("preferredTime").value.trim();
      const timeNote = prefTime ? ` (${prefTime})` : "";
      formStatus.textContent = `Thank you, ${name}! Your business meeting request${timeNote} has been noted. (Connect Formspree/backend to receive live form emails.)`;
      inquiryForm.reset();
    });
  </script>
</body>
</html>
