// Open a locally served Flutter web build in Playwright CLI, then run
// playwright-cli run-code --filename test/web/startup.js
async page => {
  const context = await page.context().browser().newContext({
    viewport: { width: 390, height: 844 },
    deviceScaleFactor: 2,
    isMobile: true,
    hasTouch: true,
    reducedMotion: 'no-preference',
  });
  const check = (ok, message) => {
    if (!ok) throw new Error(message);
  };
  try {
    const mobile = await context.newPage();
    // Control the first-frame callback and font response independently.
    await mobile.route('**/flutter_bootstrap.js', route =>
      route.fulfill({ contentType: 'application/javascript', body: '' }));
    await mobile.addInitScript(() => {
      window.fetch = window.testFetch = async () => new Response();
    });
    await mobile.clock.install({ time: new Date('2026-01-01T00:00:00Z') });
    await mobile.clock.pauseAt(new Date('2026-01-01T00:00:10Z'));
    const advance = ms => mobile.clock.fastForward(ms);
    const covered = () => mobile.evaluate(() => !!document.querySelector('#startup'));
    const cleaned = () => mobile.evaluate(() =>
      !document.querySelector('#startup') && !window.portfolioStartup &&
      window.fetch === window.testFetch);

    await mobile.goto(page.url());
    check(await mobile.evaluate(() => {
      const bar = document.querySelector('#startup > span').getBoundingClientRect();
      return visualViewport.scale === 1 && bar.width === 160 && bar.height === 2;
    }), 'The loader must be 160 × 2 before Flutter starts');

    await advance(9500);
    check(await covered(), 'Slow startup used the font timeout');
    await mobile.evaluate(async () => {
      // Keep one body unread while another font triggers a second check.
      await fetch('https://fonts.gstatic.com/s/noto-pending');
      window.portfolioStartup.check(0);
    });
    await advance(1000);
    await mobile.evaluate(async () => {
      const font = await fetch('https://fonts.gstatic.com/s/noto-loaded');
      await font.arrayBuffer();
      window.portfolioStartup.check(1);
    });
    await advance(1749);
    check(await mobile.evaluate(() => document.elementFromPoint(20, 20)?.id === 'startup'),
      'The cover must block input until the fade starts');
    await advance(1);
    check(await mobile.evaluate(() =>
      !!document.querySelector('#startup.leaving') &&
      !document.elementFromPoint(20, 20)?.closest('#startup')),
      'Fade must pass input through 2750ms after the first frame');
    await advance(250);
    check(await cleaned(), 'Font timeout did not clean up after 3s');

    await mobile.reload();
    await advance(9999);
    check(await covered(), 'Startup ended before its independent timeout');
    await advance(1);
    check(await cleaned(), 'Missing first frame did not clean up after 10s');

    await mobile.emulateMedia({ reducedMotion: 'reduce' });
    await mobile.reload();
    await advance(3500);
    await mobile.evaluate(async () => {
      await fetch('https://fonts.gstatic.com/s/noto-pending');
      window.portfolioStartup.check(0);
    });
    await advance(2749);
    check(await covered(), 'Reduced motion lost the cover before the font timeout');
    await advance(1);
    check(await cleaned(), 'Reduced motion must skip the fade');
  } finally {
    await context.close();
  }
}
