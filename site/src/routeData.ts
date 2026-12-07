// Starlight route middleware (https://starlight.astro.build/guides/route-data/).
// A page with fewer than two headings of its own has nothing to navigate, so
// its "On this page" column is dropped and the text gets the room. Starlight
// always adds an "Overview" entry (id "_top") that points to the page start;
// it is not counted. Pages with two or more headings keep the column, the
// same on every page.
import { defineRouteMiddleware } from '@astrojs/starlight/route-data';

export const onRequest = defineRouteMiddleware((context) => {
  const route = context.locals.starlightRoute;
  // A splash page (Home) has no sidebar by default, and with it a phone loses
  // the menu button and the theme and language pickers, which live in the
  // menu. Turning the sidebar on gives the phone its menu; site.css hides the
  // sidebar again from the width where the header shows the pickers.
  if (route.entry.data.template === 'splash') route.hasSidebar = true;
  if (!route.toc) return;
  const own = route.toc.items.filter((item) => item.slug !== '_top');
  if (own.length < 2) route.toc = undefined;
});
