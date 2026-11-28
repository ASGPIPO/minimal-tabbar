-- Keep only the tab strip in the top bar, kitty-style: tabs grow to 220px
-- each, then stay left-aligned, and below that split the row and shrink.
-- The skins give the bar's pill and tabs `flex: none`, and the `.tb-sp` spring
-- is `flex: 1`, so it would take half the row once everything else is hidden;
-- both are overridden here. Window controls, the per-tab close button and the
-- active-tab pill go away: the last two are sized by JS from natural tab
-- widths, which the stretch invalidates. Close tabs with Ctrl+Shift+W.
tern.css("tabbar", [=[
/* Keep only the tab strip: hide every other direct child of the bar's row
   (host avatar, session switcher, new tab, block launchers, tools, inbox),
   whatever their class. The .tb-sp spring must go too: it is `flex: 1`, and
   leaving it in makes it split the row with the tab strip 50/50. */
html #tabbar > .tb-in > :not(.tb-tabs) {
	display: none !important;
}

/* lay-float / lay-dock render the bar as a centred pill sized to its content
   (`flex: 0 1 auto; max-width: var(--dock-w)`), so stretching the tabs alone
   does nothing: take the pill itself to full width first. */
html #tabbar > .tb-in {
	flex: 1 1 auto !important;
	max-width: none !important;
}

/* The strip takes the row so its tabs can shrink into it; with the per-tab cap
   below, it simply stays left-aligned when they don't fill it. */
html #tabbar > .tb-in > .tb-tabs {
	flex: 1 1 0 !important;
	width: auto !important;
	max-width: none !important;
	min-width: 0;
	justify-content: flex-start;
}

/* Grow up to 220px each, then stop and stay left-aligned; below that, split
   the row evenly and shrink, kitty-style. `flex-basis` is the cap because
   flex-grow would otherwise keep stretching past any max-width. */
html #tabbar .tb-tabs > .tt {
	flex: 0 1 calc(220px / var(--tn-zoom, 1)) !important;
	max-width: calc(220px / var(--tn-zoom, 1)) !important;
	min-width: 0;
	justify-content: flex-start;
}

/* No 220px title cap, but don't let the text column swallow the tab: the
   active background would shrink to just icon + title. */
html #tabbar .tt > .tx {
	flex: 0 1 auto !important;
	min-width: 0;
}

html #tabbar .tt .nm {
	max-width: none !important;
}

/* JS sizes the close button and the active pill from the natural tab widths,
   which the flex stretch invalidates; drop both. Close tabs with Ctrl+Shift+W. */
html #tabbar .tb-pill,
html #tabbar .tt > .tn-tx {
	display: none !important;
}

/* The window controls are gone, so drop the 112px the bar reserved for them,
   but keep a margin at the right edge: that padding carried the skin's 8px. */
html.csd #tabbar {
	padding-right: 8px !important;
}

.csd-ctl,
.tl-ctl {
	display: none !important;
}
]=])
