# Rewards verification — issuer first, CreditCards.com backup

Ledgerly is a local/offline app: it never fetches card data at runtime.
“Pulling” rewards means matching your account name/institution to a built-in
summary in `accountRewardsInfo()` (`index.html`). Those summaries are
**checked against the issuer's own website**, with **CreditCards.com as the
backup source**, and each rewards card in the app shows:

- `✓ Rewards checked Dec 31, 2026 against … (issuer site). Verify at issuer ↗ · CreditCards.com backup ↗`
- The *Verify at issuer* link opens the live issuer page (in Electron, the
  system browser) so you can re-check current terms yourself.
- Unrecognized cards show `⚠ Not verified yet` until the account is renamed
  to the exact card name.

**Last verified: 2026-12-31** (`REWARDS_VERIFIED_ON` in `index.html`).

## Verified entries

| App entry | Issuer source (primary) | CreditCards.com backup |
|---|---|---|
| Chase Sapphire Reserve | creditcards.chase.com/rewards-credit-cards/sapphire/reserve | creditcards.com/reviews/chase-sapphire-reserve-card-review/ |
| Chase Sapphire Preferred | creditcards.chase.com/rewards-credit-cards/sapphire/preferred | creditcards.com/reviews/chase-sapphire-preferred-card-review/ |
| Chase Sapphire (generic) | creditcards.chase.com/rewards-credit-cards/sapphire | chase-sapphire-preferred-card-review |
| Chase Freedom Unlimited | creditcards.chase.com/cash-back-credit-cards/freedom/unlimited | creditcards.com/reviews/chase-freedom-unlimited-card/ |
| Chase Freedom Flex | creditcards.chase.com/cash-back-credit-cards/freedom/flex | creditcards.com/reviews/chase-freedom-credit-card-review/ |
| Chase Freedom (legacy) | creditcards.chase.com/cash-back-credit-cards/freedom/flex | chase-freedom-credit-card-review |
| Bank of America Customized Cash Rewards | bankofamerica.com/credit-cards/products/cash-back-credit-card/ | creditcards.com/reviews/bankamericard-cash-rewards-card-review/ |
| Bank of America Unlimited Cash Rewards | bankofamerica.com/credit-cards/products/unlimited-cash-back-credit-card/ | creditcards.com/reviews/bank-of-america-unlimited-cash-card-review/ |
| Bank of America Premium Rewards | bankofamerica.com/credit-cards/products/premium-rewards-credit-card/ | creditcards.com/reviews/bank-of-america-premium-rewards-card-review/ |
| Bank of America Travel Rewards | bankofamerica.com/credit-cards/products/travel-rewards-credit-card/ | creditcards.com/reviews/bankamericard-travel-rewards-credit-card-review/ |
| Bank of America (generic) | bankofamerica.com/credit-cards/products/cash-back-credit-card/ | creditcards.com/cash-back/ |
| Costco Anywhere Visa (Citi) | citi.com/credit-cards/costco-anywhere-visa-card | creditcards.com/reviews/costco-anywhere-visa-card-by-citi-review/ |
| Amazon Prime Visa (Chase) | creditcards.chase.com/cash-back-credit-cards/amazon-prime-rewards | creditcards.com/reviews/amazon-prime-rewards-visa-signature-card-review/ |
| Delta SkyMiles (Amex) | americanexpress.com/us/credit-cards/card/delta-skymiles-gold-american-express-card/ | creditcards.com/reviews/gold-delta-skymiles-from-american-express-review/ |
| United MileagePlus (Chase) | creditcards.chase.com/travel-credit-cards/united/united-explorer | creditcards.com/reviews/united-mileageplus-explorer-card-review/ |
| Southwest Rapid Rewards (Chase) | creditcards.chase.com/travel-credit-cards/southwest/priority | creditcards.com/reviews/southwest-rapid-rewards-priority-credit-card-review/ |
| Hotel co-brand (generic) | varies by issuer — no single source | creditcards.com/reviews/hotel/ |
| Citi Double Cash | citi.com/credit-cards/citi-double-cash-credit-card | creditcards.com/reviews/citi-double-cash-credit-card-review/ |
| Citi Custom Cash | citi.com/credit-cards/citi-custom-cash-card | creditcards.com/reviews/citi-custom-cash-card-review/ |
| Citi (generic) | citi.com/credit-cards | creditcards.com/citi/ |
| Capital One Venture X | capitalone.com/credit-cards/venture-x/ | creditcards.com/reviews/capital-one-venture-x-review/ |
| Capital One Venture | capitalone.com/credit-cards/venture/ | creditcards.com/reviews/capital-one-venture-rewards-credit-card-review/ |
| Capital One (generic) | capitalone.com/credit-cards/travel-and-miles/ | creditcards.com/capital-one/ |
| Discover it Cash Back | discover.com/credit-cards/cash-back/it-card.html | creditcards.com/reviews/discover-it-cash-rewards-card-review/ |
| Wells Fargo Active Cash | wellsfargo.com/credit-cards/active-cash/terms/ (issuer terms) | creditcards.com/reviews/wells-fargo-active-cash-card-review/ |
| Wells Fargo (generic) | wellsfargo.com/credit-cards/ | creditcards.com/cash-back/ |
| U.S. Bank Cash+ | usbank.com/credit-cards/cash-plus-visa-signature-credit-card.html | creditcards.com/cash-back/ (no standalone review found) |
| U.S. Bank (generic) | usbank.com/credit-cards.html | creditcards.com/cash-back/ |
| American Express Platinum | americanexpress.com/us/credit-cards/card/platinum/ | creditcards.com/credit-cards/the-platinum-card-from-american-express/ |
| American Express Gold | americanexpress.com/us/credit-cards/card/gold-card/ | creditcards.com/reviews/american-express-gold-card-review/ |
| American Express (generic) | americanexpress.com/us/rewards/membership-rewards/terms/ | creditcards.com/american-express/ |
| Apple Card | apple.com/apple-card/ | creditcards.com/reviews/apple-card/ |

Full URLs are stored per-entry in `accountRewardsInfo()` in `index.html`
(`sourceUrl`/`sourceLabel`/`backupUrl`/`backupLabel`).

## Corrections found during the 2026-12-31 verification

- **Bank of America Travel Rewards** — was “1.5 pts/$1 on travel purchases”;
  BofA lists **1.5 pts on all everyday purchases** and **3 pts on travel booked
  through BofA Travel**. Fixed.
- **Southwest Rapid Rewards** — was “Two free checked bags”; Chase now lists
  a **free first checked bag** for the Cardmember + up to 8 passengers on the
  same reservation, plus a Group 5 boarding benefit. Fixed.
- **Chase Freedom Flex** — added **5% on Chase Travel** and the **$1,500/quarter**
  cap on rotating categories; Discover's 5% likewise capped at $1,500/quarter.
- **Chase Sapphire** — split into **Reserve** (8X Chase Travel, 4X direct
  flights/hotels, 3X dining) and **Preferred** (5X Chase Travel, 2X other
  travel, 3X select categories) instead of one vague entry.
- **Costco Anywhere Visa** — gas is **5% at Costco / 4% elsewhere on the first
  $7,000/yr combined**, plus 3% restaurants/travel, 2% Costco, 1% other.
- **Amazon Prime Visa** — 5% tier also covers **Chase Travel** and Prime Video;
  2% also includes local transit/commuting.
- **Citi Double Cash** — added **5% total via Citi Travel** (hotels/car
  rentals/attractions); added a separate **Citi Custom Cash** entry
  (5% top category up to $500/cycle).
- **U.S. Bank Cash+** — spelled out **5% on first $2,000/quarter in two chosen
  categories** (must activate each quarter), 2% chosen everyday category, 1% other.
- **Capital One Venture** — added **5X on hotels/vacation rentals/rental cars
  via Capital One Travel**; added a separate **Venture X** entry (10X/5X
  Capital One Travel rates).
- **Delta SkyMiles Amex** — first bag free worldwide + **second bag free on
  domestic** flights (Basic Card Member, eligible cards), Zone 5 boarding.
- **Wells Fargo Active Cash** — issuer terms page (the marketing landing page
  did not resolve for the checker) credits **$0.02 per $1** of net purchases =
  unlimited 2%; backup is the CreditCards.com Active Cash review.
- Co-brand cards are now matched **before** generic issuer entries, so e.g. a
  Delta Amex or Costco Citi card shows its own benefits instead of the generic
  Amex/Citi summary; Amex Gold/Platinum also have their own entries.

## Re-verifying

When issuers change terms, update the perk strings plus `sourceUrl` /
`backupUrl` for that entry and bump `REWARDS_VERIFIED_ON` /
`REWARDS_VERIFIED_LABEL` in `index.html` (and the date at the top of this
file). Prefer the issuer's product/terms page; fall back to the
CreditCards.com review/backup listed above when the issuer page is
unavailable, then note which source was actually checked.
