# FIX-RT-PressureLawsAndTaggedPacketsPartXI~1

Repair of red-team round 1: review a (one finding F01 (P2); corrections C01–C04, notes N01–N02) and review b (no finding; corrections C01–C05, notes N01–N03). Overlaps were merged: a/F01 = b/C01; a/C04 = b/C04 (b's version is wider and was applied); a/N01 = b/C03; a/N02 and b/N03 concern the same Conventions line.

## RT-PressureLawsAndTaggedPacketsPartXI~1a/F01, RT-PressureLawsAndTaggedPacketsPartXI~1b/C01 (P2) — applied

Verified: the library's theorem carries `[Laws P]` beside WAPI, Gaussian, Harvest and Destruction (OAI26lib, Sharp/Protocols/Seed.lean, `Kite.seed`; OAI26lib line 68), and README 5.14(e) stands under Layer 5's "Assume Laws". `Suggested.lean`, module docstring, third "not statable" bullet: "under the world and tag rules, Gaussian coupons, Harvest and Destruction" → "under the pressure laws, the world and tag rules, Gaussian coupons, Harvest and Destruction". Pattern: the other two bullets (swap balance, descent) and the Summary's seed law already name the pressure laws; nothing else changed.

## RT-PressureLawsAndTaggedPacketsPartXI~1a/C01 (small correction) — disputed

The paragraph in "Scope and ownership" assigns WAPI to PressureLawsAndTaggedPacketsPartIII and the pressure laws, Harvest, Rebates and Gaussian to PressureLawsAndTaggedPacketsPartIV. The family's filed texts on the board bear this out: Part III's filed text says it proves the world rules and the tag rule, "the class WAPI that Part I §4 states (§§4–5, 9)", and its §9(d) is "WAPI holds" (the composition of §9(c), WAPI under its prism statement, with §8, the prism statement holds). Part IV's filed text says it states the library's instances of the pressure laws, the harvest, the rebates and the Gaussian coupons (its §§2–3, 6, 7, 8–9). The paragraph therefore states the family's plan correctly and is not changed. The two owners a reader meets come from the supplier's own paragraphs (PressureLawsAndTaggedPackets, "Downstream consumers" and "Scope and ownership" at the head of its open pull request), which name a planned Part II for these instances and a planned Part III for the coarse input; this roadmap's filed text puts the coarse step in Part XII §10. That numbering is the supplier's text, which no edit of this package can change: it is for the supplier's next revision (maintainer note below).

## Small corrections and notes applied

- a/C02: "the statement P of RankAndOrderOfVanishing §4.1" → "the statement P(1/2) of …" (that roadmap's §4.1 defines P(σ) for real σ; the supplier's §2.11 elimination clause gives P(1/2)).
- a/C03: 3.8(a) now defines a deck (a context with starts and a map on its symbol set, up to reindexing the desks and adjoining desks the map does not read; the sum is the deck of the product context with the sum of the maps), says combine is the flow entropy of the sum of the decks given by x, start 0, X and y, start 0, Y, and that no statement here uses decks. Checked in OAI26lib RC/Flow/Deck.lean (`Var`, `Var.Rel` with its reindex and drop clauses, `Deck.mk`, the `Add` instance) and SP/Mixing.lean (`combine.deck`); RC/Flow/Deck.lean added to the locator of 3.8, to the References entry and to the manifest's locator. The Scope paragraph's "no deck is used" now points to 3.8(a).
- a/C04, b/C04: PressureLawsAndTaggedPackets §2.5 (Laws, the standing assumption of Layers 3 and 5) added to the needs lines of 3.9, 3.10, 5.13 and 5.14, and §2.12 (r_K, which 3.10(c), 5.13(c) and 5.14(a), (c), (d) contain) to those of 3.10, 5.13 and 5.14; the Dependencies paragraphs of Layers 3 and 5 likewise. Pattern: every other section under an "Assume Laws" (2.5–2.7, 3.8, 4.11) already lists §2.5, and every other section naming r_K (1.4, 4.11) already lists §2.12.
- a/N01, b/C03: the one-pair Check of 4.12 now reads "Hard(R, M, C, c) holds for M > 0, C ≥ 0 and every c ≥ 0 (the theorem has C ≥ 1 and M ≥ e^(t/10))". Witness of the need: C = −1, M = 1, g = 1, c = 0 gives −(e^(−1) + 1) < 0.
- a/N02, b/N03: Conventions, Junk values: "B_A(s) of 4.12(c) … where it is attained or bounded below by 0" → "B_A(s) of 4.12(a) … where the values x_h + s(d_h + 1) for h ∈ A form a nonempty set bounded below by 0, so that the infimum is that of a nonempty set bounded below".
- b/C02: verified at OAI26RHE 3.6.9 (OAI26RHE lines 13330–13335: the copies' radix sum is revealed first, then the quotients). "Compared only": "…; 4.11 uses the radix register instead" → "…also reveals a radix sum of independent copies first, and then their quotients by the ceiling of the ratio of the sides, …; 4.11 keeps the register and replaces the quotients by rounded digits".
- b/C05: Check "Caps at T = 0": "which is why (c′) holds only for large w" → "which is why the bound −ε of (c′) holds only for large w" ((c′) states −Te^(−w)/L at every w).
- b/N01: Summary, second paragraph: "The eleventh of twelve parts restating the formal library behind the pressure chapter of a machine-written manuscript" → "The eleventh of the twelve parts of the PressureLawsAndTaggedPackets family".
- b/N02: Check of 2.6: "Refundable(id, 0, ρ) fails for every ρ > 0" now holds on an alphabet α with at least two points, with an injective π from the two points of the fresh desk into α; the receipt kills π, hence the identity of the two points (1.2(d)(i)), then e_k = 0 as before.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 3.8(a) deck clause | Y constant; library `Add` of decks | sum of mk(x, 0, X) and mk(y, 0, Y) = deck of the product context, starts (0, 0), map X(a) + Y(b) = join(X, Y); its entropy ent_c(join) = combine; Y ≡ c gives H_x(X), as the Check of 3.8 | consistent with the definition of combine and its Check | clause added |
| 2.6 Check | α with two points, π = id; ρ = 1 | e_y = log 2, e_k = 0, income = log 2; ht_k + log 2 ≤ 0 impossible as ht_k ≥ 0 | true for every ρ > 0 when #α ≥ 2 | range stated |
| 4.12 one-pair Check | (C, M, c) = (1, 1, 0); (−1, 1, 0); (1, −1/2, 0), g = 1 | right side of the cost clause: e^(−1) + 1 ≥ 0; −(e^(−1) + 1) < 0; e^(−1) − 2 < 0 | holds exactly in the stated ranges | ranges added |
| Junk values, B_A | A = {(0, 3), (2, −1)}, s = 0, 3 | values {0, 2} and {12, 2}: nonempty, ≥ 0; inf = 0 and 2 | bounded below by 0 for okay A and s ≥ 0 | reworded |
| 5.13 Check, caps | T = 0; T = 1, L = 1, w = 0 and w = 10 | floor 0; −1 and −4.5·10⁻⁵ | the floor is at every w, the bound −ε (ε = 10⁻³) only for large w | reworded |
| Needs lines | the supplier at its head | §2.5 "Sensors and the pressure laws", §2.12 "Packet estimates" (r_F) exist | sections exist and state what is used | §§2.5, 2.12 added |
| `Suggested.lean` docstring | `Kite.seed` instances | WAPI, IsGalois, Laws, Gaussian, Harvest, Destruction | docstring list = README 5.14(e) with Layer 5's assumption | pressure laws added |

## Checks

- `lake env lean packages/PressureLawsAndTaggedPacketsPartXI/Suggested.lean` (from the content checkout): elaborates; only the two `declaration uses 'sorry'` warnings (lines 115 and 127, `programme_coarse` and `programme_sharp`).
- `#check @name` for all ten declarations in one scratch file: types unchanged and equal to README 4.12(a)–(b) (only the module docstring changed; no binder lost, the file has no `variable`).
- Dependency check:

      depcheck: 96 roadmaps, 413 edges, 0 problem(s)

- Section check:

      sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd)
      sections: 0 finding(s) against 9bf27c964625 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

- `roadmaps resolve` on the README: no cross-roadmap citation and no Lean name found nowhere.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 3.9 | PressureLawsAndTaggedPackets §2.5 | yes | yes | Laws, the layer's standing assumption |
| 3.9 | PressureLawsAndTaggedPackets §2.9 | yes | yes | Free (unchanged) |
| 3.10 | PressureLawsAndTaggedPackets §2.5 | yes | yes | Laws |
| 3.10 | PressureLawsAndTaggedPackets §2.12 | yes | yes | the tiling radius r_F in 3.10(c) |
| 5.13 | PressureLawsAndTaggedPackets §2.5 | yes | yes | Laws in (a) and (c″) |
| 5.13 | PressureLawsAndTaggedPackets §2.12 | yes | yes | r_K in (c) |
| 5.14 | PressureLawsAndTaggedPackets §2.5 | yes | yes | Laws |
| 5.14 | PressureLawsAndTaggedPackets §2.12 | yes | yes | r_K in (a), (c), (d) |
| Scope and ownership | RankAndOrderOfVanishing §4.1 | yes (head of its open pull request) | yes | defines P(σ); P(1/2) is clause (b)'s conclusion |

## For the maintainer

- No Lean name and no section id changed; no supplier addition (`additions.json` stays empty); the plan is unchanged.
- PressureLawsAndTaggedPackets (open pull request) assigns, in its "Downstream consumers" and "Scope and ownership", the instances of WAPI, the pressure laws, harvest, rebates and Gaussian coupons to a planned Part II and the coarse input to a planned Part III, while the family's filed texts on the board give WAPI to Part III (its §9(d)), the four classes to Part IV and the coarse step to Part XII §10. The supplier's paragraphs are the ones to bring into line at its next revision.
- Ownership against open pull requests: the changed text adds no construction; the deck clause describes the library's notion and states nothing about it.

## Filed text

| Filed | Here | Carried |
| --- | --- | --- |
| Scope paragraph | Summary, second paragraph | reworded ("restating the formal library" removed; the family named) |
| The analytic input | Scope and ownership, "The analytic input" | corrected: RT-PressureLawsAndTaggedPacketsPartXI~1a/C02 (filed "the statement P of RankAndOrderOfVanishing §4.1" → "the statement P(1/2) of RankAndOrderOfVanishing §4.1") |
| §8 | 3.8(a) | reworded: filed "the deck entropy of mk(x, 0, X) + mk(y, 0, Y) (Part V §1(c))" now carried with the deck defined in the section; the citation of Part V stays out, as the section check refuses it |
| §9 | 3.9 | same statement; needs line adds PressureLawsAndTaggedPackets §2.5 |
| §10 | 3.10 | same statement; needs line adds PressureLawsAndTaggedPackets §§2.5 and 2.12 |
| §13 | 5.13 | same statement; needs line adds PressureLawsAndTaggedPackets §§2.5 and 2.12; a Check reworded |
| §14 | 5.14 | same statement; needs line adds PressureLawsAndTaggedPackets §§2.5 and 2.12 |

## Beyond the filed text

- The definition of a deck in 3.8(a) and the locator RC/Flow/Deck.lean (OAI26lib).
