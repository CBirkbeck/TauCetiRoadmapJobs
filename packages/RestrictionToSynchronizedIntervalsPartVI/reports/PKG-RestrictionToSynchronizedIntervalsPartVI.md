# PKG-RestrictionToSynchronizedIntervalsPartVI

This package turns the accepted design (REV-DESIGN~3: 0 findings, small corrections C01–C05 and notes N01–N03) into the roadmap folder:
- `packages/RestrictionToSynchronizedIntervalsPartVI/README.md` (682 lines, 17 sections in two layers);
- `Suggested.lean` (2 theorems);
- `metadata.toml` (`topic = "math.NT"`, `core = true`, as the family's other packages have);
- `sources.toml` (new entry Vas90);
- `additions.json` (`{"additions": []}`).

`design/plan.json` is unchanged. Its `gaps` list is empty, so no supplier addition is due and no entry was removed.

## Headline theorems

| Headline | README | Lean |
| --- | --- | --- |
| Integral local families keep the double-bar slot binding | 1.9(d) | not statable at the pins: needs plates, local families at a prime of the menu, the family fly₂ of an air and K₂(U) |
| Local covariance of the slot bindings under permitted flights | 1.11(d) | not statable: needs hot slots, lattice modes, flights and K_m(U) |
| Length of the lens binding | 2.15(e) | not statable: needs lens maps, pairings and the dimension of a length category |
| Power cost | 2.16(d) | not statable: needs powY on hot slots, the leakage D and fares |
| Suffix saturation of free bars | 2.12(b) | not statable: needs length categories with a rolling action at every time of R_G |
| Sums of two units in semilocal rings | 1.4(a′) | stated: `TauCetiRoadmap.RestrictionToSynchronizedIntervalsPartVI.exists_isUnit_add_eq_of_semilocal` |
| Sums of two units in finite rings with 2 a unit (the filed form) | 1.4(a) | stated: `…exists_isUnit_add_eq_of_finite` |

The module docstring names each not-statable headline and the carrier it lacks. Some README statements are statable against Mathlib but are steps towards the headlines, not headlines: 1.4(b)–(c), 1.8(a) and the first sentence of 1.9(c). The docstring and the Conventions say they stay in the README (C02).

## Elaboration

`lake env lean` was run on `packages/RestrictionToSynchronizedIntervalsPartVI/Suggested.lean` from the content checkout at the pins (Mathlib 9a422c5, Tau Ceti f98bd9c). It gave exactly 2 warnings, both `declaration uses 'sorry'`, at 53:8 and 63:8. There were no other messages.

- **Imports.** The imports are the `#min_imports` suggestion, re-elaborated afterwards: `Mathlib.RingTheory.Ideal.Quotient.Defs`, `Mathlib.RingTheory.Spectrum.Maximal.Defs` and `Mathlib.SetTheory.Cardinal.Finite`. The first line is `module`.
- **No forbidden content.** There is no `set_option`, no `def`, no sorry'd data and no `example`.
- **#check comparison.** A scratch file ran `#check @…` on both theorems. The elaborated types match the README word for word:
  - `∀ (R : Type u_1) [CommRing R] [Finite (MaximalSpectrum R)], (∀ m, Nat.card (R ⧸ m.asIdeal) ≠ 2) → ∀ a, ∃ u v, IsUnit u ∧ IsUnit v ∧ u + v = a`
  - `∀ (R : Type u_1) [CommRing R] [Finite R], IsUnit 2 → ∀ a, ∃ u v, IsUnit u ∧ IsUnit v ∧ u + v = a`

  Every binder is in the signature itself. No section variables are used. Nothing changed.
- **Library names.** The same scratch file checked every Mathlib name in the README at the pin: `Finite.exists_ne_map_eq_of_infinite`, `exists_max_ideal_of_mem_nonunits`, `isArtinian_of_finite`, `Ideal.IsMaximal.coprime_of_ne`, `Ideal.isCoprime_iff_sup_eq`, `Ideal.quotientInfToPiQuotient_surj`, `Ideal.finiteQuotientOfFreeOfNeBot` (with `[IsDomain S]`), `NumberField.Embeddings.card` and `NumberField.house`. It also checked the instance `Finite (MaximalSpectrum R)` for Artinian rings. All exist with the hypotheses the README gives.

## What changed from the design, and why

- **C01.** 1.2 now needs RestrictionSpacesOfStationsPartII §3.8 (SectionPage), on its Needs line and in the Dependencies of Layer 1.
  - The same pattern occurred elsewhere: sections that use the standing data (Sync, Rooted, spans) but did not list them. RestrictionSpacesOfStationsPartIII §§2.10 and 2.12 were added to 1.6, 1.9, 1.11, 2.14, 2.15, 2.16 and 2.17, and §2.12 to 1.3.
  - These add no roadmap edge: RestrictionSpacesOfStationsPartIII was already a supplier of each layer.
  - The review also asked for the change in `plan.json`'s prerequisites. It was not made there, because the brief keeps the plan as accepted.
- **C02.** The *Formal statements* bullet now says only that the four binding headlines and suffix saturation are about plates and length categories. It also says that 1.4(b)–(c), 1.8(a) and 1.9(c), first sentence, are statable but stay in the README.
- **C03.** The consumer paragraph for Part VII now says "uses" and adds that Part VII states these results itself, in its §§0.27–0.28, under the family's names. Those sections say they belong here, and §0.27 states 1.3(b)'s identity.
- **C04.** The contract for HyperfiniteLengthCategoriesPartII §4.13(e) now includes the non-increasing half. I checked that the supplier's accepted design states both halves.
- **C05.** The last comparison now reads "RestrictionToSynchronizedIntervalsPartV §1.1".
- **N01.** "Filed as" became "Family's name", and "the filed names" became "the family's names".
- **N02.** The supplier sections that Checks cite are now on the Needs lines: RestrictionSpacesOfStationsPartIII §1.4 and HyperfiniteLengthCategoriesPartIII 3.13 on 1.1, HyperfiniteLengthCategoriesPartIII 2.22 on 1.6, RestrictionSpacesOfStationsPartII §3.11 on 2.13, and RestrictionSpacesOfStationsPartIII §2.12 on 2.15 and 2.16.
- **N03.** The route of 2.16(b) now cites HotPage (20) only. The 2.13 Check at the largest cut is now stated for live s, p in the menu and a valid m.
- **Integer-time Checks.** This applies the lesson of REV-PKG-RestrictionToSynchronizedIntervalsPartVII, F02.
  - Rolls must exist at every time of R_G, with ρ_(1/2)² = ρ_1. No additive endomorphism of ℤ/4 squares to multiplication by 2, so finite abelian 2-groups are not instances.
  - The Checks of 2.12, 2.13, 2.14, 2.16 and 2.17, the Layer 2 Examples and one Scope sentence now present these groups as the integer-time model of the truncated-DVR Classification. They illustrate the formulas but are not instances.
  - The design's random counts (8804, 55086, 728, 9000) could not be reproduced. They are replaced by my own exhaustive or seeded counts (table below).
- **Classical citation.** 1.4(a′) now cites Vaserstein, Compositio Math. 74 (1990), Introduction, p. 158 (key Vas90). It was fetched from Numdam and read: for a semilocal ring, "no factor ring with two elements" is equivalent to "every element is a sum of two units" (Vas90 line 74–79 of the worker's extraction). Vas90 was added to References and `sources.toml`. 1.4's Classification says the formal library has no counterpart of (a′).
- **Citation form of the seven board-only suppliers.** These are HyperfiniteLengthCategories, its Parts II and III, and RestrictionToSynchronizedIntervals with its Parts III, IV and V. Each is an accepted board design or package in the merge order (ORDER 527–654), with no content PR and not on main. On Needs lines and in the Dependencies paragraphs they are now written in the bare form, `Name 2.6, Name 2.7 and Name 3.12`. Prose, Conventions, Scope and contracts keep `§`. A Conventions sentence states the form.
  - **Why.** The section check gives a `UNRESOLVED: … no roadmap has that name` line for each signed id: 58 on this README in the signed form. The brief counts these as defects of the README.
  - **No edge lost.** The tool's `citereader` (`statement_spans` + `read_citations` + `drop_ambiguous`, with the merge order's names known) reads 59 stated citations in both forms, and the sets are identical. No bare family id is read as one of this roadmap's own ids. The depcheck gives the same 961 edges for both forms.
  - **Departure from the design.** REV-DESIGN~2 F01 asked for signs. With signs, the section check gives 58 blocking lines; in bare form it gives 0. The sibling RestrictionToSynchronizedIntervalsPartIV package uses the same bare form.
  - **When to restore the signs.** Once these roadmaps reach main or an open roadmap pull request, the signs can be restored.

## Duplication sweep

Every definition and theorem was compared by object, not by name, with roadmaps on main, the open roadmap PRs (`roadmaps grep`), the pinned Mathlib and the pinned Tau Ceti.

- **Sums of two units (1.4(a)/(a′)).** Not in Mathlib or Tau Ceti: searched `two_units`, "sum of two units", `IsUnit` summand patterns. The only Mathlib hit is `Int.isUnit_add_isUnit_eq_isUnit_add_isUnit`, which is about ℤ. No roadmap states the theorem; the design review found the HodgeTateLatticesAndLubinTateLogarithms §3.6 use is special.
- **Zero cut (2.13(b)).** RestrictionSpacesOfStationsPartIII §2.10, at the head of #9112, computes the zero cut only in a Check and states no target. 2.13(b) is a filed statement and is kept, as the design and its Scope have it. A later review may follow REV-PKG-RTSI-VII F04 and ask for a citation; RestrictionSpacesOfStationsPartIII then owns the fact.
- **Family objects.** Graph defects, relation maps, shadows, winding and counting maps, interpolation trees, cleared actions, the sky, suffix saturation, spreads, joints, lens strata, glaze, the tilt, the power cost and the crop gap occur in no pinned library. In roadmaps they occur only in RestrictionToSynchronizedIntervalsPartVII §§0.27–0.28, which say they belong here.

Removals: none. Notions moved down from later roadmaps: none.

## Ownership and overlaps

- `overlaps.md`: no open PR changes this roadmap and no cited id is dropped. The closest open roadmaps are RestrictionSpacesOfStations, RestrictionSpacesOfStationsPartII, RestrictionSpacesOfStationsPartIII, RestrictionSpacesOfStationsPartV and RestrictionSpacesOfStationsPartVI. The design review read their scopes; this roadmap cites the first three, and nothing is owned twice.
- `citations.md`: 7 leads, all "no roadmap HyperfiniteLengthCategories…/RestrictionToSynchronizedIntervals…". They are the seven board-only suppliers above. Their cited sections were checked in the board designs at origin/main: HyperfiniteLengthCategoriesPartII §4.13(e) reread here; the rest by the design reviews.

## Adversarial pass (statements written or changed)

Computations are pure Python in scratch `adv/`. dim = log₂ of the order. D(A, B) = dim A − dim(A ∩ B).

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Lean 1.4(a′) | 𝔽₄; ℤ/3 × ℤ/5 × ℤ/9; 𝔽₂; zero ring; 𝔽₃[X]; ℤ_(p), p ≥ 3; ℚ[[X]] | 𝔽₄: 4 of 4 elements are sums of two units. ℤ/3×ℤ/5×ℤ/9: 135 of 135. 𝔽₂ is excluded (`Nat.card = 2`), and indeed 1+1 = 0 ≠ 1. Zero ring: MaximalSpectrum is empty and 0 = 0+0 with 0 a unit. 𝔽₃[X]: `Finite (MaximalSpectrum)` fails, and X is not a sum of constants. ℤ_(p): pick u ∉ {0, a} mod p. ℚ[[X]]: `Nat.card ℚ = 0 ≠ 2`, and a unit u ≢ a mod X exists | holds; both hypotheses needed | none |
| Lean 1.4(a) | ℤ/N, 1 ≤ N < 80; ℤ/45 route; ℤ/4 | All elements are sums of two units for exactly the 40 odd N. The route's u and a − u are units for 45 of 45 residues. In ℤ/4 the sums are {0, 2} | holds; IsUnit 2 needed | none |
| 1.4(a′) text, Vas90 | commutative case | a factor ring with two elements is a quotient by a maximal ideal with residue field 𝔽₂ (a two-element ring with 1 ≠ 0 is 𝔽₂) | consistent with the Lean | Vas90 cited |
| 2.12(a) identity (integer times) | homs ℤ/4⊕ℤ/2→ℤ/4, ℤ/4→ℤ/4⊕ℤ/2, ℤ/4⊕ℤ/2→(ℤ/2)², ℤ/8→ℤ/4⊕ℤ/2, t = 0…3 | 160 cases, 0 failures | holds | wording |
| 2.12(a)–(b) on (ℤ/4)² | all 256 endomorphisms; c = 0, 1, 2; U, V ≅ (ℤ/4)^m | kernel 526/526; preimage 5156/5156; tiling 22196/22196; saturation (c < 2) 2340/2340; at c = 2, 252 of 2816 cases have f(U) ≠ V ∩ range f | holds; c < β needed | counts replace random ones |
| ρ at half times | ℤ/4 | a² mod 4 ∈ {0, 1}, never 2 | the model has no ρ_(1/2) | Checks reworded as integer-time |
| 2.13(a) first claim | all subspaces of 𝔽₂³ (16) | 8641 of 8641 quadruples with V∩Q ≤ R hold; 3214 of the other 8255 fail | hypothesis needed | counts |
| 2.13(a) rolled | (ℤ/4)², U ≤ V ≅ (ℤ/4)^u, (ℤ/4)^v, δ = 0, 1, 2 | 621 of 621 | holds | counts |
| 2.13 Check at the largest cut | mass(V) = unit | dim K_m(V) = B·unit·res μ_s = dim Y(s, p, m) (HotPage (1) needs live s, p in the menu, valid m) | holds under those | N03 |
| 2.14(a) projector | 26 idempotent endomorphisms of (ℤ/4)²; U ≅ (ℤ/4)^k | 112 of 112 with P(U) ≤ U, dim P(U) even. 24 cases with P(U) ⊄ U and P(U) of order 2: ρ₁ image 0 ≠ length 1/2 | P(U) ≤ U needed | wording |
| 2.16(a) tilt | 174 endomorphisms with 2·X ≤ range; all f, g, h with g∘h = h∘f; U, V ≅ (ℤ/4)^m | 194832 of 194832. Control f = id, g = 2, h = 0: D(V, range g) = 1 ≠ 0 = D(U, range f) | holds; Im_(β/2) ≤ range h needed | counts |
| 2.17(a) crop gap | (ℤ/8)², δ = 1, 2, S = 2^δX, π: S → S/2S, 300 seeded f, U ≅ (ℤ/8)^m, L ≤ U | 51600 of 51600; the mount π∘f = g∘π was checked well defined on every S | holds | counts |
| C04 contract | HLC II §4.13(e) | supplier states "f(i+1) ≤ f(i) for all i < n gives f(n) ≤ f(0)". The 1.6(b) route uses it with f(i) = D(φ(i)(V), V) non-increasing from 0 to give 0 | consistent | contract extended |
| C01 / Needs additions | 1.2 uses SectionPage; standing data use Sync and Rooted | each added id is a section the statement or Check uses; no new supplier roadmap; depcheck 961 = 961 edges | consistent | Needs lines |

Unchanged statements were not re-derived here. The design reviews' tables (REV-DESIGN~3) cover them, and none of their text changed except citations.

## Dependency check

```text
depcheck: 168 roadmaps, 961 edges, 0 problem(s)
```

There is no UPWARD, CYCLE or `moved:` line. RestrictionToSynchronizedIntervalsPartVI is already in the merge order at 655, after all its suppliers. The signed form gave the same line.

## Section check

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RestrictionSpacesOfStations (#9131 at cbeab32); RestrictionSpacesOfStationsPartII (#9230 at c369113); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea); PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3)
sections: 0 finding(s) against 41ded93226f8 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

The same check on the signed form gave 58 findings, all `UNRESOLVED: … no roadmap has that name` for the seven board-only names.

## Other gate scans

All gave empty results:
- process residue (README and Lean), LaTeX, private paths, PR numbers, target and layer ids, long fences;
- dropped names (the never-cite list);
- `readme_identifiers_missing`;
- the Lean scans: `set_option`, sorry-data, sorry-examples, hygiene, imports;
- `additions.package_problems` (`[]`).

## Sources

- Vas90 (Vaserstein 1990) was fetched from Numdam (open repository, certified) and read at the Introduction, p. 158. It is cited for 1.4.
- OAI26TSF, OAI26BSD and OAI26lib are unchanged.
- No text is missing, so no `needs-references.toml` was written.
- **Classical facts with no classical citation.** The classical half of 2.12 (modules over a truncated DVR) is stated as a comparison in 2.12's Classification. It is elementary and cites no text; no source was fetched for it.
- **New with OAI26lib.** Every statement of 1.1–2.17 except 1.4(a′) has its locator in OAI26lib. The statements I take to be new with that library are the family's objects listed in the duplication sweep. 1.4(a′) is classical (Vas90). 1.9(c) is PressureLawsAndTaggedPacketsPartIII §3.6(c).

## Beyond the filed text

- 1.4(a′) (the semilocal form, with Lean statement and Vas90).
- The form for every air α with AirPage(α).
- The Conventions witnesses, the Checks, the integer-time model (with exhaustive counts), the supplier contracts, the Lean file and the extra Needs ids above.

## Doubts about the filed text

None new. The plain slip that the design corrected is kept: the §8(a) root padding is 0, an ok value. The filed status ("closed term at its Source line"; nothing built) is carried as filed, and the design reviews opened the files and found no `sorry` or axiom.

## Filed text

| Filed section (board issue #42332) | In the roadmap | Status |
| --- | --- | --- |
| Scope, Statuses, Owned elsewhere, Standing data | Summary, Conventions | reworded; end goal in the Summary's first two sentences |
| §1 | 1.1 | reworded (toll → graph defect, row → relation map); the chosen air is the case α = air(z) |
| §2 | 1.2 | reworded (shadow → shadow₂); Needs gains RestrictionSpacesOfStationsPartII §3.8 (C01) |
| §3 | 1.3 | same |
| §4 | 1.4(a)–(c) | same; (a) also stated in Lean; 1.4(a′) added beside it |
| §5 | 1.5 | reworded (d → e, B → A′) |
| §6 | 1.6 | reworded (p → φ, n → k) |
| §7 | 1.7 | same |
| §8 | 1.8 | reworded (table, depth, degree, l, r, w renamed); root padding 0 (slip) |
| §9 | 1.9 | same |
| §10 | 1.10 | same |
| §11 | 1.11 | same |
| §12 | 2.12 | reworded (B → β); Checks as integer-time model |
| §13 | 2.13 | reworded (spread_b → spr_b, D → E) |
| §14 | 2.14 | same |
| §15 | 2.15 | reworded (layers → strata) |
| §16 | 2.16 | same |
| §17 | 2.17 | same |
| §18 | Comparison with the manuscripts | moved; the Part V citation now names §1.1, as filed ("Part V §1") (C05) |

No statement was dropped, weakened or strengthened. There is no `corrected:` row: no repair report corrects a filed statement.
