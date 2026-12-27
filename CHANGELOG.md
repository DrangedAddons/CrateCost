# Changelog

## 0.67.1
- Shopping dock (ShoppingDock 0.17.1): hovering an item in the dock shows its tooltip.

## 0.67.0
- Shopping dock (ShoppingDock 0.17.0): right-click an item in the auction house results for **Add to shopping list**, then pick a list.

## 0.66.0
- Checklist: click a writ step (or Shipping Label, You're Hired!, Special Deliveries) to open its quest in the quest log, on the map. Uses OneMoreQuest's log when it's loaded, else the game's.
- Writ list: the Done column shows **active** for writs whose quest is in your log, and the **In quest log** check lists only those. Click an active writ to open its quest.

## 0.65.1
- Right-clicking a crate no longer gets CrateCost blocked ("only available to the Blizzard UI"): it tried to cancel the targeting hand, which addons may not do. The hand now stays up, and the window's Fill button puts the bundle in it, which fills that crate and clears the hand in one click.

## 0.65.0
- Fill crates and Make containers: after a click the bar shows "Filling crate..." (or "Making container...") with a moving pulse until the crate turns over, so you can see the click went through.
- Right-clicking an empty Waylaid Crate in your bags opens Fill crates with that crate picked, instead of the targeting hand. Shift-right-click still fills it the game's way. Setting: "Right-click a crate opens Fill crates" (on by default).

## 0.64.5
- Fill crates and Make containers: the click reaches the button that uses the items. It sat at the same layer as the window's button and lost the click to it, so Fill did nothing.

## 0.64.4
- `/cratecost debug fill` also reports when a click misses the Fill button's secure cover: where the button and cover are, and what the mouse is over.

## 0.64.3
- `/cratecost debug fill` prints what the Fill crates and Make containers buttons run on each click.

## 0.64.2
- Fill crates and Make containers buttons work again with the game's "cast on key down" option on (the default). The click was only caught on the release, which the game ignores with that option on.

## 0.64.1
- Shopping dock (ShoppingDock 0.16.2): Rescan list makes the scanned prices the list's expected prices, so they don't go stale.

## 0.64.0
- Turn-in pays is learned from the game: handing in a Sealed Crate saves the silver its quest paid, and every Turn-in pays line, cost and rating for that rank and kind uses it from then on. The built-in figures (from the beta) stay until you've turned that crate in once.

## 0.63.3
- Shopping dock (ShoppingDock 0.16.1): a shared list link's tooltip has thin rules between the heading, the materials and the total.

## 0.63.2
- Shopping dock (ShoppingDock 0.16.0): answers list links that other addons (CraftRoute's shift-click shopping lists) put in chat for someone else.

## 0.63.1
- Shopping dock (ShoppingDock 0.15.0): shared list links in chat are amber, not light blue.

## 0.63.0
- Shopping dock (ShoppingDock 0.14.0): a list shared in chat can be renamed and its amounts changed before you add it.

## 0.62.1
- Shopping dock (ShoppingDock 0.13.1): opened away from the auction house, the dock can be dragged and remembers where.

## 0.62.0
- Shopping dock (ShoppingDock 0.13.0): shift-click a shopping list name to share it in chat. Other players with the dock hover the link to see the list and prices, and click it to add the list to their own.

## 0.61.2
Checked against Wowhead's Craftsman's Writs guide (December 8, 2026 hotfixes):
- **Writ level requirements.** Expert writs need level 20 and Artisan writs level 35. The rep plan leaves out writs your level can't take, and their tooltip says so.
- **Hand-in NPCs.** 117 writs had no "Deliver to" line, and two were garbled (Heavy Bronze Mace, Explosive Sheep). They now come from Wowhead's list; 27 writs Wowhead hasn't placed yet stay blank.
- **Coin Pouch gold.** Writ tooltips show the most their Coin Pouch pays (1g Journeyman, 2g 50s Expert, 6g Artisan), and the rep plan's total adds "coin pouches up to". The pouch is random, so it's never taken off the cost.
- **Two professions.** Goblin Rocket Fuel (Alchemy or Engineering) and Gordok Ogre Suit (Leatherworking or Tailoring) count as craftable with either profession, in the plan and the "my professions" filter.
- Confirmed with no change: all 150 writs and their ranks, writ rep 175/225/300, each writ once per character, the Shipping Label (2,000 rep, 50 favor, no gold), You're Hired! (3,000 rep, 25 favor) and Special Deliveries (4,000 rep, 30 favor).

## 0.61.1
- Shopping dock (ShoppingDock 0.12.0): over-price warning. A buy costing 1.5x the planned price or more asks first; **Warn at** at the bottom of the dock sets the multiplier.

## 0.61.0
Rep maths updated for the reworked Merchant's Favor system (wow-professions.com, December 2026):
- **Writs give more rep and are once per character.** 175 Journeyman, 225 Expert, 300 Artisan (was 75/125/200). Each of the 150 writs can be done once ever, so the plan no longer treats them as dailies: writs you've done are left out for good, and "regenerate tomorrow" is gone. If what's left can't reach the target, the plan says so.
- **New camp quests in the rep plan.** After the Shipping Label come You're Hired! (fill 3 more crates: 3,000 rep, 25 favor, Friendly) and Special Deliveries (fulfil 3 writs: 4,000 rep, 30 favor, Honored). The plan does the ones you haven't done first. You're Hired!'s crates are the cheapest to fill from the AH, listed under the quest with their cost and on the shopping list. Their favor and the quests' favor count towards the receipts. The quests' crate and writ counts come from your quest log. Use writs off skips Special Deliveries; Use crates off skips the crate quests.
- The checklist has steps for each camp quest, and the container count works out what the quests paid. Home shows the camp quests done and the rep still in them.
- The favor plan counts You're Hired!'s 25 favor alongside the Shipping Label's 50.
- Artisan crate favor (20 raw, 40 crafted) is confirmed, no longer an estimate.
- Fixed: the Alliance Shipping Label item wasn't counted as in your bags.
- Writ list: the Writs and To target columns are gone (they assumed repeating one writ daily). The Today column is now Done.
- Checked against the guide with no change needed: every crate's bundles and amounts, and the whole favor vendor (308 recipes, mount, pet, tabards, license, certifications). The Advertising License is listed as a toy.

## 0.60.4
- The **Fill crates** and **Notarized Shipping Containers** windows close in combat, with the X or Esc. Their Fill / Make container button was a secure button inside the window, which made the game lock the whole window during a fight. The click now lands on a cover placed over the button from outside the window. The button looks and works the same out of combat; in combat it tells you to click again after the fight (the game doesn't let an addon use items in combat).

## 0.60.3
- Shopping dock (ShoppingDock 0.11.2): the Buy button's price is right-aligned, apart from the label.

## 0.60.2
- Shopping dock (ShoppingDock 0.11.1): items that don't stack are priced each. A row of 83 at 77s each was read as one stack of 83 for 77s, so the dock skipped cheaper groups, counted one purchase as the whole group, and "Buy all at or under" could buy over your limit. The Add item list takes clicks.

## 0.60.1
- Shopping dock (ShoppingDock 0.11.0): the Shopping List button at the auction house is always there. **New** makes a list in the dock and **Add item** searches as you type. **Buy all at or under** a price each, with a spend target, both as gold, silver and copper boxes. CrateCost's lists work as before.

## 0.60.0
- Rep plan: **Use writs** and **Use crates** ticks next to Scan AH (per character, both on by default). Untick one to plan with only the other: writs only, or Notarized Shipping Containers only. Containers need Friendly, so a crates-only plan below Friendly says to tick Use writs. One always stays ticked.

## 0.59.5
- Shopping dock (ShoppingDock 0.8.0): craft lists for addons that send one craft (CraftRoute's single-recipe cart). CrateCost's lists work as before.

## 0.59.4
- Plans no longer count the same materials twice. The bars (or any material) in your bags are shared out over the plan's steps in order: with an Artisan Ingots crate (Thorium Bars) and an Artisan Parts crate (Thorium Widgets) in one plan, the bars you hold go to the first step and only what's left goes to the next.
- Crafted bundles and crafted writ items now put their reagents on the shopping list (Thorium Bars and Runecloth for the widgets you don't have). Before, a crafted bundle added nothing, so the list asked for too few bars.
- The favor plan's pricing splits held materials between crate kinds that take the same bundle.
- Checklist fill lines show each step's share of your bags, with the reagents under a crafted bundle.

## 0.59.3
- Shopping dock (ShoppingDock 0.7.2): a purchase the AH answers with an error but still completes ("You won an auction for ..." in chat) now counts as bought instead of "didn't go through", so pressing Buy again no longer buys it twice.

## 0.59.2
- Shopping dock (ShoppingDock 0.7.1): **Reset list** also clears the rescan prices and the more/less-than-expected marks, and stops a rescan in progress.

## 0.59.1
- Shopping dock (ShoppingDock 0.7.0): **Reset list** starts a list over so you can buy it again; Forget list is now **Delete list**, bottom left with a trash icon.

## 0.59.0
- Notarized Shipping Containers work like Fill crates: the empty crates on top (scrolling, with a scrollbar when they don't fit), each ticked with how many, and a panel below with your receipts, how many containers that makes, and the Make button with its progress. No separate window.

## 0.58.0
- Fill crates is one window: the crate list on top scrolls (with a scrollbar when it doesn't fit), and the crate you pick shows in the panel below with How many, Max and the Fill button and its progress. No separate prompt or runner window.
- Fill crates: the bundle text no longer runs into "fills"; an item that stacks smaller than its bundle counts every stack.
- Hand in: after each hand-in the window says, in large text, to right-click the NPC for the next one (the game doesn't let addons reopen the dialog); each right-click hands in the next.

## 0.57.1
- Hand in: a crate whose item data wasn't loaded yet (Expert crates) was taken for "not yours" and the dialog closed. It now reads the quest's item ID, falls back to the name, and forgets the wrong answers 0.57.0 saved. When it does close a quest, chat says which quest and what it asked for.

## 0.57.0
- Fill crates: a Fill crates button on Home's Crates card (and `/crates fill`) lists every Waylaid Crate in your bags with the bundle that fills it and how many. Fill asks how many (all it can by default), then fills them, one click each.
- Make containers: pick which empty crates get a Forged Delivery Receipt and how many (`/crates containers`, the fill window, the rep checklist's Make button).
- Receipts: the receipt vendor asks how many Forged Delivery Receipts to buy, then buys them.
- Hand in: talking to Dokimi / Marcy Baker asks which Sealed Crates and containers to hand in, all ticked by default, amounts editable; Hand in talks through every quest. It learns which quest takes which item.
- Settings: both prompts can be turned off.

## 0.56.9
- Shopping dock (ShoppingDock 0.6.0): Forget list deletes the list, from the dock and from Auctionator, after asking. Lists forgotten earlier are deleted too.

## 0.56.8
- Shopping dock (ShoppingDock 0.5.5): the Shopping List button stays in the AH title bar while the dock is open, pressed in; click it to close the dock.

## 0.56.7
- Shopping dock (ShoppingDock 0.5.3): The plan has a scrollbar when it has more items than fit.

## 0.56.6
- Shopping dock (ShoppingDock 0.5.2): the Shopping List button sits in the AH window's title bar on every tab, labelled, with the items left and an arrow toward the dock.

## 0.56.5
- Shopping dock (ShoppingDock 0.5.1): the Shopping list button sits in the AH's bottom tab row, right of Auctionator's tabs, on every tab.

## 0.56.4
- Shopping dock (ShoppingDock 0.5.0): opens with the auction house at once; closed, it folds into a bag button inside the AH window instead of the Shopping list tab sticking out, and the button only shows while there are shopping lists.

## 0.56.3
- Shopping dock (ShoppingDock 0.4.1): the list arrows are gone; pick the list from the dropdown.

## 0.56.2
- Shopping dock (ShoppingDock 0.4.0): click any row in **The plan** to buy that item next; **Forget list** is back in place of Start over and Done with list.

## 0.56.1
- Shopping dock (ShoppingDock 0.3.0): the list picker is a solid dropdown grouped by the addon that made each list; Rescan list moved to the top right of the summary, Rescan item to the top right of the item; the dock no longer shows the AH through it.

## 0.56.0
- The buy panel is replaced by **ShoppingDock** (carried inside CrateCost as `ShoppingDock.lua`): the same dock beside the auction house, plus a menu on the list name to pick any Auctionator shopping list, **Rescan item**, and **Rescan list** (what each item costs now, on its row). The cart and rep plan lists still carry CrateCost's planned prices into it. With CraftRoute (or ShoppingDock) installed too, there's still one dock.
- Options: **Show shopping list dock** (on by default).
- Progress on a list bought with the old buy panel isn't carried over; the list itself is still in Auctionator.
- New file (ShoppingDock.lua): restart the game client, /reload isn't enough.

## 0.55.4
- Rep plan's shopping list follows the plan's steps: the writs to Friendly (each writ, then its fill), the favor crates and bundles, the empty crates, then the writs after Friendly. Buying from the top never gets ahead of a step you haven't reached.

## 0.55.3
- Buy panel: the button reads **Buy now ~(estimate)**, then **Confirm (exact price)** once the AH quotes it, as the AH's own Buy Now and confirm do.

## 0.55.2
- Buy panel: as tall as the auction house window and wider, so more of the list shows; the list stops above Forget list instead of running under it.
- Buy panel: the button never sits greyed out waiting for the AH's exact price. Where the price doesn't come by itself it reads **Get price ~(estimate)**: click it, then **Buy**.

## 0.55.1
- Favor plan: each wanted recipe has a red X to take it off the list (Buy sits beside it at its vendor).
- Auction house: a **Shopping list** button on the AH frame's right edge opens and closes the buy panel, which docks under it. The panel says when there's no list yet: lists made before it was installed aren't kept, so make them again.

## 0.55.0
- **Buy panel** beside the auction house: works through the last shopping list CrateCost made, one item at a time. It searches the item, shows what the rest of it costs now against the plan (over / under), and **Buy** buys the whole amount in one purchase (or an auction at a time, for items sold as separate auctions), then moves on. A running total shows what you've spent against what those items were planned to cost, and what's left. Skip, and Forget list. Opens with the AH while a list is unfinished, when a list is made at the AH, or with `/crates buy`. One click per item: the game only allows a purchase from a click.
- New file (BuyPanel.lua): restart the game client, /reload isn't enough.

## 0.54.1
- Cart and the shopping list review price each item up the scanned AH listings for its amount, as the plans do (before: Auctionator's lowest price x amount, which came out lower than the plan's up-front cost). ~ marks prices past what the scan read.

## 0.54.0
- Plans: **Create shopping list** (was Add plan to cart, which didn't add anything: fixed) gathers the whole plan's buys, merged by item: each writ and its fill (less what's in your bags), the containers' favor crates and bundles, the empty crates; or the favor plan's crates and bundles. It opens a review, as in CraftRoute: untick items, change amounts, name the list, then **Create Shopping List** makes the Auctionator list. Your cart isn't touched.
- The per-row cart buttons in the plans are gone: the plan is bought as a whole.

## 0.53.3
- Rep checklist: the Shipping Label step sits indented under the first writ, as "Deliver its Shipping Label to Marcy Baker / Dokimi" with +2,000 rep beside it, since starting that writ is what gives you the label.

## 0.53.2
- Favor plan's recipe browser: tidier (search and Hide learned on the first row, the filters on the second, headings on their own line), a scrollbar, and the Merchant view's filters: **profession** (or My professions), **type / slot**, **Stats** (tick a stat, optionally a minimum) and **Sort** by a stat (its value shows in place of the profession).
- Rep checklist: the empty crates counted for the containers leave out the crates the favor steps still have to fill, kind by kind.

## 0.53.1
- Checklists: a live favor step. Rep: **Favor for the receipts**, before buying them: the favor you have against 15 per receipt still to buy, so both go down as you buy and it stays green while you have enough. Favor: **Favor for the recipes**, the same against what the wanted recipes still to buy cost. Neither is ticked for good: it goes back to open if you fall short.

## 0.53.0
- Favor plan: the Merchant's recipe list down the left. Search it, show only your professions, hide what you've learned, hover for the recipe, **Add** to want it (or **Drop**). On the right, the wanted list comes first with each recipe's favor and a running total of what's still to buy, then how to get the favor. The target follows it.

## 0.52.0
- Rep plan: the containers' favor is planned crate by crate from the scanned listings, as the favor plan does: each next crate is the cheapest per favor, so a crate kind is dropped for another once its cheap crates or bundles run out. Step 1 is a row per kind ("Fill 24x Journeyman Fabrics", "Fill 34x Journeyman Ingots"), each with its favor, per favor, up-front cost and cart. The empty crates (step 3) come from what those leave of each kind's listings, so nothing is priced twice. The checklist follows, one step per kind.
- Checklist: Ctrl + mouse wheel scales around the cursor, so the window stays under it.

## 0.51.2
- Checklist: a scrollbar when there are more steps than fit, a resize grip (bottom right; the rows follow the height), and Ctrl + mouse wheel over it to scale it. Size and scale are kept per checklist.

## 0.51.1
- Scan AH: while it runs, the button turns into a progress bar with the status inside ("Reading listings 12 / 98"); click the bar to stop. The button comes back when the scan's done. On every view with a scan.

## 0.51.0
- Plans: a **Buy | Craft** switch (per character, shared, Craft by default). Buy buys everything, no crafting. Craft makes what your professions can (a writ's item at its skill, crafted crates' bundles) when it's cheaper, and buys the rest. Crafted rows say so and the cart leaves them out.

## 0.50.0
- Favor plan: the target follows your **wanted recipes** (the Merchant view's stars; **Add recipes** opens it), with what you have counted; untick **Target = wanted recipes** or type a number for your own. The wanted recipes are listed under the crates, with Buy while their vendor is open and right-click to drop one.
- Favor checklist: after reaching the target, a **Buy** step per wanted recipe, done when learned (or owned).
- **Buy** at the vendor: with a vendor open, the plan and checklist steps it sells (wanted recipes, Forged Delivery Receipts) get a Buy button that buys the right item, as many as the step still needs.
- Closing a view goes back to Home; closing Home closes the window.

## 0.49.2
- Home is tighter: less padding around and between the cards, no footer. "Open the plan with the AH" sits in the header bar by the buttons, and the version shows small and grey after the title.

## 0.49.1
- Checklist: steps about an item (writs, crates) show it as the game does, its icon and its name in its quality colour, and hovering shows the item's own tooltip. Under each writ and crate step not yet done, its fill: the item's icon and name, and how many you have of what the step still needs (green when you have enough). Darker: near-opaque panel, the stone only a hint, quieter highlights, grey and yellow dots for steps to come and the one you're on.

## 0.49.0
- Checklists tick themselves: no clicking. Steps with an amount count up as you go (crates filled, receipts, empty crates, containers handed in), read from your bags, favor and rep since the plan was made; quests and writs stay done once seen. A progress bar on top (rep to the target, or favor), the current step in gold, done steps green, counted steps filling as they go, and a stone and bronze look.
- The bar on every view is just **Home**, **Cart** and **Refresh**; Merchant moved onto the favor card.
- Both plans are narrower (860): shorter columns, and the tickboxes (use what you have, materials, show done, open with the AH) stacked bottom left.
- Home's art is brighter.

## 0.48.0
- Plan options, in both plans (per character, shared, on by default): **Use writs/crates you have** (held writs, crates and Sealed Crates count first; untick to plan as if you had none) and **Use materials in bags & bank** (untick to buy everything on the AH). The rep plan's container favor crates use them too, and the cart leaves out what you hold.

## 0.47.0
- **Checklists**: a small pop-out per plan (rep, favor) with just the steps, ticked as you go: quests, writs and Sealed Crates handed in, favor and the target reached tick themselves; buying receipts and crates you tick by clicking. Hover a step for details. Opens at the first open step, drags anywhere, reopens after a reload, starts fresh with a new plan. **Checklist** buttons on Home (rep header, favor tile) and in both plans' footers.
- New file (Checklist.lua): restart the game client, /reload isn't enough.

## 0.46.3
- Plans' money as a sum, top to bottom: Up front, Turn-ins pay back (-), a rule, then Net (or Net profit). Just Total when nothing comes back.

## 0.46.2
- Home: set the rep target (picker in the reputation header) and the favor target (box on the Merchant's Favor tile) right there; the plans follow. The window and cards are more see-through so the stone reads.
- Title rows no longer overlap with the eight-button nav bar: shorter titles (Waylaid Crates, Craftsman's Writs, Merchant), the crate list's favor and the writ list's standing sit right after their target, and each view's count ("30 of 30 crates") moved to the bottom right.

## 0.46.1
- Home: reputation across the top (the camp's name, a standing bar, target, Shipping Label quest, the rep plan and its cost, Open the rep plan), then three narrower tiles below: Crates, Merchant's Favor, Writs. Every card's button sits bottom centre. Narrower window; the art shows through more (lighter shade and panels).

## 0.46.0
- Plans' totals: **Up front** (what you pay to buy everything), **Turn-ins pay back** (the crates' turn-in silver, and the Sealed Crates' in your bags, which come after you've bought it all) and **Net** (or Net profit). Crate rows show what you pay up front; per favor / per rep stay net.
- Plans' footer: the summary, the money a size up and a big **Add plan to cart** button, centred.
- Home: narrower window and cards, the backdrop art much stronger.

## 0.45.1
- Home: smaller cards (the button sits in the title row, smaller text), and a faint backdrop behind them: profession art like the profession window's where the client has it, else the stone background, with a shade under the text. The window itself gets a faint stone texture.

## 0.45.0
- **Favor plan**: a view for a Merchant's Favor target. Your favor, Sealed Crates in your bags and the Shipping Label quest count first; then the cheapest crates to buy and fill, picked one by one by extra cost per favor up the AH listings, using crates you hold and materials in your bags first, less turn-in silver, only crates your level can fill. [+cart] per crate, Add plan to cart, Scan AH (deep enough for the plan, then remakes it), ~ where the scan didn't reach.
- Home: four cards in a 2x2 grid (Crates, Merchant's Favor, Writs, Rep), the favor card leading to the favor plan.
- **Open the plan with the AH** (Home and both plans, per character, on by default): opening the auction house opens the plan you used last.
- Rep plan: the containers' favor shows in the Rep column, grey with the favor icon (+ earned at step 1, - spent at step 2), not counted as rep. Nav bar: Rep plan and Favor plan.
- New file (FavorPlan.lua): restart the game client, /reload isn't enough.

## 0.44.2
- Plan view: **Scan AH** button next to the target, the same scan as the writs view (writs, items, and the crates and bundles the plan's containers need), then the plan is made again.

## 0.44.1
- `/crate`, `/crates`, `/cratecost`, `/writ` and `/writs` on their own all open Home. The words after them work the same on all of them (`list`, `writs`, `plan`, `merchant`, `cart`, `config`).

## 0.44.0
- **Home**: a landing view with three cards (Crates, Writs, Rep), each with where you stand and a button into its view. `/crates` and the minimap button open it; `/crates list` opens the crate list, `/crates plan` the plan.
- The plan is a full view of the window (Plan on the nav bar), with its own Target picker and standing line, instead of a popup.
- Nav bar: Home, Crates, Writs, Plan, Merchant, Cart, Refresh.
- New file (Home.lua): restart the game client, /reload isn't enough.

## 0.43.0
- Writ plan costs are scan-accurate. Writs Scan AH now also reads every crate and bundle deep enough for the plan's containers (the crates to fill for the favor, and the empty crates), then remakes the plan with what it read.
- Costs priced past what the scan read, or not scanned at all, are marked **~** with a note to Scan AH. A crate the scan only surveyed is no longer priced as if every listed one cost the lowest price; asking for more than the survey saw listed counts as short.
- Shipping Label row: names the writ that gets you the label (start the plan's first writ: no extra cost), or the crate to fill when the plan has no writ.

## 0.42.0
- Writ plan: the containers are laid out as steps. **1. Buy + fill** N of the crate that earns the favor cheapest, picked from the AH listings for that many crates and bundles, less the turn-in silver, with the favor you already have subtracted. **2. Buy** the receipts (your camp's scribe). **3. Buy** the cheapest empty crates. **4. Hand in** the containers. Steps 1 and 3 have [+cart]; each step's tooltip breaks it down.
- The containers are re-costed at the real favor price for that amount, so the writ / container split uses it.
- Shorter "To Friendly" heading.

## 0.41.0
- Writ plan: guides you to Friendly, then onwards. After the Shipping Label quest (assumed done), **To Friendly** is writs only; **Friendly onwards** is the cheapest mix of writs and **Notarized Shipping Containers** (empty crate + 15 Merchant's Favor = 50 rep, no daily limit).
- A container costs the cheapest empty crate on the AH (scanned listings, else Auctionator) plus 15 favor at the crate list's cheapest favor (crate + bundle - turn-in silver, per favor). The plan picks how many containers against how many writs for the lowest total.
- The container row shows the count, empty crates, favor, per rep and cost; its tooltip names your camp's scribe and the cheapest favor crate. [+cart] and Add plan to cart add the empty crates.

## 0.40.0
- Writ plan: if this character hasn't done the one-time Shipping Label quest (2,000 rep, 50 Merchant's Favor; quests 98247 / 98248), it's the plan's first step and the writs cover only the rest. Its row says to fill a crate or start a writ, or to deliver the label you already have; the tooltip names your camp's NPC.

## 0.39.0
- Writ plan: one day. The cheapest writs you can do now (not done today), each once; if they can't reach the target it says how far they get, and Regenerate the next day plans the rest. No day headings: the writs are listed best value first, with the totals at the bottom.

## 0.38.0
- Writ plan: writs done today are left out of the plan's cost and rep (they wait for tomorrow). The ones it would have picked for day 1 still show, in red as "already filled today", outside the cost and cart, so you can tell when the best writs are used up. Writs handed in after the plan was made show (done). **Show writs done today** hides them.
- **Scan AH** on the writs window: reads every writ's and item's listings, deep enough for the plan. Writ prices, ratings and the plan use them.
- Plan window: Rep, Per rep and Cost no longer overlap on long amounts (right-aligned slots, wider window).

## 0.37.0
- Writ plan: a **[+cart]** button on each writ adds the writ and its fill. **Add plan to cart** (was Add day 1 to cart) adds the whole plan's. The writ goes in unless you have it; the fill is the item, or the recipe's reagents when the plan crafts it. Writs on CD only when shown.

## 0.36.3
- Writ plan: a **Per rep** column (each writ, and each day's total) and column headings.

## 0.36.2
- Writ plan rows show the writ's full tooltip (ratings, cost lines, reagents, who to deliver to), as on the writ list, plus its day, route, cost, cost per rep and whether it's on cooldown.

## 0.36.1
- Writ plan: Today / Next day are gone. The plan ignores cooldowns and marks writs done today **(on CD today)**; **Show writs on CD** (per character, on by default) hides them. The summary line counts them.
- The plan is kept as made until **Regenerate** (or a new target), so it doesn't shift as you hand writs in. Days are numbered Day 1, Day 2, and each day's writs are sorted best value first (lowest cost per rep). **Add day 1 to cart** skips hidden writs.

## 0.35.0
- Writ plan: **Today | Next day** buttons. Next day plans from tomorrow, with every writ off cooldown again (rep as it is now); Today leaves out writs done today. The choice also drives the summary line under the envelopes.
- Writs done today are marked **(on CD today)** in the plan, and the window counts how many are on cooldown. The cart button adds the plan's first day (today or tomorrow).

## 0.34.0
- Writs: **Plan** button. The cheapest writs that reach your rep target in the fewest days: all today when today's writs can reach it, else the fewest days it takes, cheapest writs within them. Each writ once a day, not ones done today. Writs you hold are free, items in your bags count, items are crafted when you have the profession and it's cheaper, the rest is bought up the AH listings (Scan AH) or at Auctionator's price.
- The plan window lists each day's writs by hand-in NPC with rep and cost. **Add today to cart** adds today's writs and items to buy.
- The line under the envelopes sums up the plan (writs, cost, days) instead of naming one writ to repeat.

## 0.33.0
- **Scan AH** button on /crates (at the auction house). Reads the real listings for every crate and bundle material, deep enough for the list (bundle amount x crates + 25%, at least 100 units), so fills are priced up the listings instead of the cheapest price x amount. The list, crate tooltips and ratings all use it.
- Red bundle cost = not enough listed; a bundle the AH can fully supply wins over one it's short of.
- Listings are kept per realm for 30 minutes, then prices fall back to Auctionator's. The footer says which is in use.
- New file (Depth.lua): restart the game client, /reload isn't enough.

## 0.32.1
- Fixed owned counts doubling with Syndicator (Baganator) on Forever: Syndicator saves the realm as the ruleset name ("PvP"), so this character wasn't recognised and was counted twice, live and as an alt. It now asks Syndicator which character is current.

## 0.32.0
- The turn-in silver each Sealed Crate pays back (2s 50c a rank for white, double for green; Artisan estimated) now comes off the crate's cost. /crates has a green **Turn-in** column; Total cost, Per favor and every rating (to Buy, to Fill, the craft lines) are net of it.
- Waylaid Crate tooltips show a "Turn-in pays" line under Merchant's Favor.

## 0.31.0
- Sealed Crate tooltips. Each rank has a white and a green Sealed Crate with the same name; the tooltip says which one it is (raw or crafted crate), the Merchant's Favor and silver its turn-in pays, and the total for a stack in your bags. Artisan values are estimates, marked "~".

## 0.30.3
- Owned view: **Who** is the first column. Crate / Crates (Writ .. Rep on the writ list) move right into the space the cost column left; Buy puts them back.

## 0.30.2
- Owned view: the crate / writ cost column becomes **Who**, the character that has it (yours in green, "+N" when more characters have some; the row tooltip lists them all). Sortable, this character first.

## 0.30.1
- Owned counts read the bag addons' records, so alts and their banks show up without logging each one in first: Syndicator (Baganator) first, with mail; else EllesmereUI Bags' offline bank. CrateCost's own records are the fallback. Only one source is used, so nothing counts twice; this character's bags are always read live.
- Row tooltips drop the "Amounts from the beta guide" and "Shift-click: search in Auctionator" lines.

## 0.30.0
- **Buy | Owned** replaces Market / My cost, on both lists (per character). Buy: crates or writs to buy. Owned: only the ones you have, on this character, its bank, the warband bank or alts, costed as the fill alone. Together with Buy / Craft bundles (items) it picks one cell of the tooltip grid, and the Rating column shows that cell. The target is hidden in Owned.
- Alts: each character's crates and writs (bags + bank) are saved when it logs in and when its bags change. The Have column counts all of them; the row tooltip says where ("2 here, 1 on Alty"). Item tooltips count them too.
- Writs: the "Writs I have" checkbox is gone (Owned does that).
- Crates, Writs and Merchant are one window now: the nav buttons swap the view in place instead of opening another window. They share one position and the same width.

## 0.29.0
- The Crates, Writs and Merchant windows now share one layout (new UI.lua): the same window shell, a title row with the target and status on the left and the same nav bar on the right (Crates, Writs, Merchant, Cart (n), Refresh; the current window greyed out), and a filter row with search and filters on the left and gold two-part toggles on the right.
- Crates: the Target favor box moves to the title row, next to how much favor you have, and the window shows how many crates match. View and Bundles become toggles (Market | My cost, Buy bundles | Craft bundles). Same width as the Writs window, columns grouped the same way.
- Crates window position is remembered, like the others.
- Writs footer brought up to date (AH vs crafted item, data from wow.gg and endgametools.com).

## 0.28.0
- /crates: **Bundles: Buy / Craft** toggle (per character), next to View. Craft prices the Fabrics, Ingots and Parts bundles from their reagents; the bundle columns read "Cheapest to craft" / "Craft cost" and total, per favor and rating follow. Raw crates don't change.
- A crafted crate whose bundles aren't on the AH (often engineering parts) still gets its craft ratings in the tooltip grid.

## 0.27.0
- Crafted crates (Fabrics, Ingots, Parts) get the writ treatment: a 2x2 rating grid under the name, Buy crate / Have crate by Buy bundle / Craft bundle, and four cost lines. Crafting uses whichever bundle is cheapest to make, named under the lines. Raw crates keep "to Buy / to Fill".
- Recipe data now covers the crafted crates' bundle items (bolts, cured hides, engineering parts, and bars: classic smelting added by hand, the source has none). Writ craft costs can use smelting too, when ore is cheaper than the bar.

## 0.26.0
- Writ tooltips rate all four ways to do a writ, as a 2x2 grid under the name: Buy writ / Have writ by Buy item / Craft item. New: buy the writ and craft the item. All four are measured against the cheapest rep you can buy outright. "?" = a price is missing, "-" = no recipe data.
- Four cost lines to match ("Buy writ + craft item (Engineering)" etc.), per rep and against the cheapest buy. The ones for your situation are white: whether you hold the writ, and craft lines only if this character has the profession.

## 0.25.0
- Writs window: a **Buy items | Craft items** toggle (per character) replaces the separate craft columns. One set of columns (item, total, per rep, rating, target) follows the toggle; craft mode rates writ + crafted item per rep against every writ's crafted cost. The window is back to its narrower width.
- Columns are grouped: the writ | the route | the rep target | what you have.

## 0.24.0
- Writs window: new **Total (craft)** and **Per rep (craft)** columns (writ + the crafted item), sortable like the rest.
- Columns are grouped by route with a gap between groups: the writ | Buy item, Total (buy), Per rep (buy), Rating | Craft item, Total (craft), Per rep (craft) | Writs, To target | Have, Today. The window is wider to fit them.

## 0.23.0
- Writ tooltips have three ratings under the name: **to Buy**, **to Fill** and **to Craft**. to Craft = a writ you have, filled by crafting the item, against the same cheapest-buy baseline as the other two. Shown for every writ with recipe data ("?" while a reagent has no price).
- The "Craft it" line becomes the third cost line, "If you craft it (profession)": cost per rep and how it compares with the cheapest buy. White if this character has the profession.

## 0.22.0
- Writ ratings, totals, per rep, the to-target costs and the Sealed odds use the item's AH price only. They used the cheaper of buying or crafting, which assumed everyone has the profession and recipe.
- Writ tooltips add a **Craft it (profession)** line when crafting is cheaper than buying: cost per rep and how much it saves a writ. White if this character has the profession, grey if not. The Buy / Craft columns in the list still show both.
- A writ whose item has no AH price shows "? to Buy / ? to Fill".

## 0.21.0
- **to Fill** is now measured against the cheapest favor (crates) or rep (writs) you can buy outright, the same number as **to Buy**, instead of against the cheapest fill of any other crate or writ. It answers "I have this, is filling it cheaper than buying elsewhere?": Best = at or under the cheapest buy, then the usual tiers. One near-free fill can no longer push every other fill to Poor.
- Both cost lines say how they compare with the cheapest buy ("0.4x the cheapest buy"). The fill line no longer has a rank.

## 0.20.0
- Writ tooltips get the crate treatment: "X to Buy" / "Y to Fill" under the name, same size. to Buy = writ + fill per rep (the list's rating); to Fill = the fill alone per rep against the cheapest fill of any writ. A writ with no AH price shows "? to Buy".
- The cost per rep shows both ways: "If you buy it" and "If you have it" ("You have N" when you hold the writ), the one that applies to you in white.

## 0.19.1
- "to Buy" and "to Fill" are the same size under the crate name (no bigger row for the one that applies to you).

## 0.19.0
- Crate tooltips show two ratings under the name: **to Buy** (crate + cheapest bundle per favor, the rating so far) and **to Fill** (cheapest bundle per favor against the cheapest fill of any crate). A crate can be Poor to Buy and Great to Fill. Both are the same for everyone; the one that applies to you is drawn bigger (Fill if you have the crate in bags or bank).
- The cost per favor shows both ways: "If you buy it" and "If you have it" ("You have N" when you do), each with its rank. The one that applies to you is white, the other grey.
- A crate with no AH price of its own shows "? to Buy" instead of a rating based on its bundle alone.

## 0.18.9
- Shift-click links are reliable: the crate and writ windows ask the server for all their items when they open, so links are ready before you click. A click on an item that still isn't loaded waits up to 5 seconds (and polls, in case the load callback never fires) instead of 1.
- Chat no longer gets the bare name in place of a link. If an item really won't load, CrateCost says so and you shift-click again. Search boxes still get the name.

## 0.18.8
- Shift-click works like the game's own item shift-click everywhere (crate list, writ list, sealed envelope lines, recipe list): it puts a real item link in an open chat box, and the AH / Auctionator search take it as a name. Any other focused edit box gets the plain name typed in.
- Items the client hadn't cached yet (crates, writs or mats only seen on the AH) used to go in as plain text. They're loaded first now, so they link too.

## 0.18.7
- Artisan crates get an estimated Merchant's Favor (20 raw, 40 crafted: the 5/10/15 and 10/20/30 pattern continued), so they're priced per favor and rated instead of "unknown yet". The estimate shows as "~20" in the tooltip ("Merchant's Favor (estimate)") and the /crates list. Swap in the real numbers in Data.lua once they're published.

## 0.18.6
- Sealed writ tooltip odds: the likeliest tier is drawn bigger than the title and the others smaller, so the most probable outcome stands out. Tiers stay in quality order and the columns still line up. A tie draws all tied tiers big.

## 0.18.5
- Fixed "writ tooltip error: attempt to perform arithmetic on a secret number value" on Sealed writ tooltips. The odds columns are measured on CrateCost's own font string (a tooltip's report secret widths on Forever), and if the tooltip's position comes back secret the odds stay under the name instead of erroring.

## 0.18.4
- Sealed writ tooltip odds sit at the right, as two columns: the rating (right-justified) then its percent (left-justified, lined up).
- The odds read rating first everywhere ("Best 76%"), including the Writs window's envelope lines.

## 0.18.3
- Sealed writ tooltips stack the tier odds one per line under the name.

## 0.18.2
- Sealed writ tooltips put the tier odds right under the envelope's name ("76% Best  9% Good  16% Fair"), above the Use text, instead of in a list near the bottom. The details stay below with a one-line note on how they're worked out.

## 0.18.1
- Sealed writ envelopes no longer get one rating (the writ inside is random). Each shows the odds of each tier instead, e.g. "10% Great  30% Good  60% Poor": every writ of that rank rated as if it came out of the envelope (envelope price + its fill, per rep). Writs with no price yet are counted separately.
- The envelope lines are stacked one per rank, full width.

## 0.18.0
- Writs window shows your standing with the trade camp (Azeroth Commerce Authority / Durotar Supply and Logistics), e.g. "Neutral 1,200 / 3,000". If the camp isn't in your reputation list yet it counts as Neutral 0.
- **Target** dropdown (Friendly, Honored, Revered, Exalted; per character): shows the rep still needed, and each writ gets **Writs** (how many of it reach the target) and **To <target>** (what that many cost). Both sort.
- A line under the list names the cheapest shown writ to repeat until the target, with its total and the days it takes (each writ is a daily).
- Writ and Sealed writ tooltips show how many writs or envelopes reach the target and the cost.

## 0.17.1
- `/writs` and `/writ` open the writ list.

## 0.17.0
- **Writs** window (`/crates writs`, the Writs button on `/crates`, or ctrl-click the minimap button): all 150 Craftsman's Writs with the writ's AH price, the required item's AH price, the cost to craft it, the total, cost per reputation and a rating.
- Craft cost prices each reagent at Auctionator's vendor price, else its AH price, or crafts it when that's cheaper (bolts, cured leather and so on). The cheaper of buying and crafting the item is gold and counts toward the total.
- Ratings use the crate tiers (Best, Great, Good, Fair, Poor, Worst) on cost per reputation. Writs without an AH price are rated on the item alone and marked *.
- Under the list: each Sealed writ envelope's price plus that rank's average fill cost, as an expected cost per reputation.
- Columns for rank, skill, rep, what you hold (W = the writ, then the item count) and whether it's done today (each writ is a daily). Filter by profession, rank, writs on the AH, writs you have, or hide those done today.
- Writ and Sealed writ item tooltips show the same breakdown and rating (setting: "Rate Craftsman's Writs on their tooltips").
- Data: the writs come from wow.gg's Merchant's Favor guide and the recipes from endgametools.com, built by `tools/writs.py`. No other addon is needed.
- The rating setting's tooltip no longer says 0-10.

## 0.16.0
- Merchant list: **Sort by stat** dropdown, like CraftRoute's. Pick a stat (under Attributes, Spell, Physical, Defense, Resistances, Bags; only stats something in the list has) and switch between highest and lowest first. The stat's value leads each row's Effect cell, rows without it go last, and clicking a column header returns to column sorting.

## 0.15.0
- **Best** and **Worst** are kept for the single cheapest and dearest crate per favor (and any within 10c per favor of them), in their own colours: purple and deep crimson.
- The top ratio tier (up to 1.25x the cheapest) is now **Great**.

## 0.14.0
- Rating is four tiers with fixed, distinct colours instead of a 0-10 gradient: **Best** (up to 1.25x the cheapest favor, blue), **Good** (up to 1.75x, yellow), **Fair** (up to 3x, orange), **Poor** (over 3x, red).
- Tiers are set by the ratio to the cheapest crate, so crates sharing a label cost about the same per favor and one very expensive crate doesn't shift everyone else's rating.
- The `/crates` Rating column shows the tier and sorts by the ratio.

## 0.13.7
- The rating label moves to the right, under the crate name's row and above the bundle prices, lined up with the price column.

## 0.13.6
- Rating colours run red, orange, pale cream, then blue for the best, instead of ending in green (too close to the game's own green tooltip text).

## 0.13.5
- The crate list is built once and kept: names, bundles, item IDs and favor only change when a hovered crate shows new amounts or a new crate ID is found. Each refresh only re-prices it and recounts what you own, reusing the same tables.
- Auctionator prices are kept for one second, so a crate list refresh, its ratings and a crate tooltip don't look up the same items over and over.

## 0.13.4
- Efficiency pass:
  - Item tooltips that aren't Waylaid Crates are skipped by item ID before any work.
  - Crate ratings are cached (one crate tooltip used to work them out twice, on every tooltip refresh) and recomputed when crate data changes or after 5 seconds for new prices.
  - Hovering a crate only writes saved data when its bundles changed.
  - Crate item IDs ship with the addon, so the login scan of 200 item IDs is skipped (the crate list's Refresh button still scans).
  - Merchant list: learned recipes are checked when the window opens or you learn something, not on every keystroke; sort keys are worked out once per refresh; currency updates for other currencies no longer refresh it.

## 0.13.3
- The rating label sits right under the crate's name instead of at the top right, still big and outlined.

## 0.13.2
- The title-row rating is just the label (Best, Great, Good...) in a bigger outlined font. The score number is gone from it.

## 0.13.1
- The rating sits on the crate tooltip's title row, right of the name ("8.2 Great"). The rank and per-favor line stays under the favor line.

## 0.13.0
- Crate rating, 0-10, on crate tooltips, the `/crates` row tooltip and a sortable Rating column. It compares the crate's market cost per Merchant's Favor (crate + cheapest bundle) with every other crate on a log scale: 10 = the cheapest favor, 0 = the dearest. Labels: Best, Great, Good, Fair, Poor, Worst. The tooltip also shows its rank and how many times the cheapest favor it costs.
- Setting to hide the rating line.

## 0.12.1
- The Merchant list opens below and right of the crate list instead of on top of it, and remembers where you drag it. Clicking either window brings it to the front.

## 0.12.0
- Merchant list: separate Slot and Effect columns. Gear shows its stats (from CraftRoute's data) and its Equip / Use lines; Type shows the armor type.
- Stats filter like CraftRoute's: tick stats, optionally with a minimum. Search understands short forms (int, sp, mp5) and amounts ("+9 int").
- Favorites: click a row's star (per character), tick Favorites only, or sort favorites first.
- Hovering a row shows the crafted item's tooltip.

## 0.11.4
- The recipe list is now the **Merchant** list: Merchant button on `/crates` and in settings, `/crates merchant` (`/crates recipes` still works).

## 0.11.3
- Fixed: the X buttons on the crate list, recipe list, cart and settings windows now close them.

## 0.11.2
- Fixed: the recipe list opened as a blank window that wouldn't close. It registered an event this client doesn't have.

## 0.11.1
- `/crate` works as well as `/crates`.

## 0.11.0
- Renamed to **CrateCost** (was CrateValue). Settings: `/cratecost config`. `/crates` is unchanged.
- Merchant's Favor recipe list: every recipe the favor vendors sell, plus the mount, pet, tabard, title and certifications. Search, sort by any column, filter by profession or your own professions, hide learned recipes, or show only what you can afford. Open it from the Recipes button on `/crates`, `/crates recipes`, or shift-click the minimap button.

## 0.10.0
- Icon: the game's Merchant's Favor coin.
- Minimap button (left-click: crate list, right-click: settings) and an AddOn compartment entry.
- Settings window: `/cratevalue config`, the minimap button, or Options > AddOns > CrateValue. Turn the tooltip prices, cheapest-first order, gold highlight and Merchant's Favor line on or off, and hide the minimap button.

## 0.9.0
- Target favor: type how much Merchant's Favor you want and every cost, the new Crates column and the cart cover the crates needed to reach it.
- The row cart button is a red [+cart] button.

## 0.8.0
- Shopping cart: [+cart] on a `/crates` row adds the crate and its best bundle. The cart makes an Auctionator shopping list.
- Best bundle shows material, amount and unit price in aligned columns.

## 0.7.0
- Shift-click a `/crates` row to search Auctionator for the crate or its material.
- Column order: Crate, Crate cost, Best bundle, Bundle cost, Total cost.

## 0.6.0
- Crate tooltips list the cheapest bundle first.
- `/crates`: Bundle cost column, and a dropdown filtering by crate type or the profession a material comes from.

## 0.5.0
- Tooltip prices sit on their bundle's row, with gold, silver and copper in fixed columns.
- `/crates`: sortable columns, search, the crate's own AH price in the total, and a Market / My cost view.

## 0.4.0
- `/crates` window: every Waylaid Crate sorted by cost per Merchant's Favor.

## 0.1.0
- Auctionator price for each bundle on a Waylaid Crate tooltip, and the crate's Merchant's Favor.
