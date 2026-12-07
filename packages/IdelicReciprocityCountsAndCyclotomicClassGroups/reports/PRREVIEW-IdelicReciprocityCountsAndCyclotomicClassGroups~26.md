# Review of IdelicReciprocityCountsAndCyclotomicClassGroups (pull request #4656 at a7a9df2)
Folder: `TauCetiRoadmap/ShortGRH/IdelicReciprocityCountsAndCyclotomicClassGroups/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `ffd6ddd`. The one changed citation (the crystalline predicate, formerly PadicPeriodRings §4.3, now §§7.1–7.4) was read against PadicPeriodRings at this head and at the merge base, and against the sibling roadmap that shares the import: the new range contains the predicate and nothing stated becomes false, so the folder is accepted. There are two small corrections (the range is wider than the section that defines the predicate; the description does not name the other open revision of this README) and one format note on untouched text, none blocking. One point of scope is left for the human reviewers.

## C01 — The crystalline predicate is defined in PadicPeriodRings §7.3 alone, so "§§7.1–7.4" names three sections the import does not use

A reader following the Layer 5 introduction (line 971, "the crystalline predicate imported from PadicPeriodRings §§7.1–7.4") is sent to four sections, of which §7.1 is fixed fields, §7.2 regularity and injectivity, and §7.4 the fundamental exact sequence; an implementer would take Layer 5 to wait on the fundamental exact sequence, which nothing in Layer 5 uses. At this head `IsCrystalline V` is defined in PadicPeriodRings §7.3 ("Crystallinity, comparison-map criteria and coefficient independence"), from the invariant module and comparison map of §6.1. The range is the mechanical image of the former §4.3, which this pull request splits into §§7.1–7.4. The sibling CrystallineRepresentationsAndKisinModules, in the same pull request, already cites it exactly ("import PadicPeriodRings §7.3's predicate" in its §3.1, and "the crystalline comparison map of PadicPeriodRings §7.3" in its §7.2 (g)).

Smallest change: "with the crystalline predicate imported from PadicPeriodRings §7.3" (adding "(its comparison map is that of §6.1)" if the map is to be located as well).

## C02 — The description's list of overlapping open pull requests omits the one that rewrites this README

The description names #4172, #4355, #4396, #4628, #4629 and #3027 as overlapping and asks that this renumbering land first. It does not name #3533 (the ShortGRH family revision), which changes `TauCetiRoadmap/ShortGRH/IdelicReciprocityCountsAndCyclotomicClassGroups/README.md` and five other ShortGRH files this pull request also changes; at its head the same sentence still reads "PadicPeriodRings §4.3", so whichever merges second must redo this line. Add #3533 to that sentence of the description, with the same order (this renumbering first, then #3533 rebased and its citation changed to the new section).

## N01 — Untouched text: `## Results taken from other roadmaps` lists neither PadicPeriodRings nor CrystallineRepresentationsAndKisinModules

The Layer 5 introduction imports the crystalline predicate from PadicPeriodRings and the `B_max` criterion and `MaxAdmissibleAlong` from CrystallineRepresentationsAndKisinModules §§3.1, 7.2 (g), but the closing list of results taken from other roadmaps has no entry for either. For a separate pull request: one bullet there for each, with the sections and "Used in 5.1, 5.2".

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Layer 5 intro: the crystalline predicate is that of PadicPeriodRings §§7.1–7.4 (changed line) | Location of the definition at head and at merge base | Merge base: `IsCrystalline` in §4.3. Head: §7.3 only; §§7.1, 7.2, 7.4 are fixed fields, regularity, fundamental sequence. Old §4.3 = new §§7.1–7.4. | True, range wider than needed | C01 |
| Cited predicate: `α_cris,V : B_cris⊗_{K₀}D_cris(V) → B_cris⊗V` is an isomorphism (PadicPeriodRings §7.3) | `V = 0`; `V = ℚ_p`; `V = ℚ_p(1)`; `V = ℚ_p(η)`, η ramified of finite order, `K = ℚ_p` | `0→0` iso. `D = B_cris^{G_K} = K₀`, α = identity. `D = K₀·t⁻¹⊗e`, α iso as `t` is a unit. `D = 0` (fixed periods lie in `ℚ_p`, forcing η = 1), α: `0 → B_cris` not onto. | Predicate separates crystalline from non-crystalline | none |
| Layer 5 intro: the predicate "needs neither finite `ℚ_p`-dimension nor a chosen coefficient field" (untouched, depends on the cited section) | `V = ℚ̄_p` trivial, infinite-dimensional over `ℚ_p` | `D_cris = K₀⊗_{ℚ_p}ℚ̄_p`; α is tensor associativity, an isomorphism; no dimension count or coefficient field entered. Agrees with §7.3's own example. | True at head | none |
| Layer 5 intro: `B_max` criterion "proved equivalent by CrystallineRepresentationsAndKisinModules §7.2(g)" (untouched, sibling changed by this pull request) | Read item (g) at head | (g) states: comparison map of PadicPeriodRings §7.3 is an isomorphism iff `MaxAdmissible`; no finite dimension, continuity or coefficient model assumed. | Citation resolves and supports the sentence | none |
| Record of the roadmap on `main` | README at merge base against head | 11 layers at both; 0 headings removed, added or retitled; 1 line changed, in the Layer 5 introduction. | Record kept | none |

- Source locators checked against the text: 0. The changed line carries no source locator, and none of the fifteen sampled targets (2.1, 2.2, 4.1, 4.2, 4.6, 7.3, 7.6, 8.1, 9.1, 10.1, 10.3, 10.5, 10.6, 11.1, 11.3) lies in the changed passage or depends on it; the README flags no locator as unverified.
- Library declarations opened at the pin: 0 needed; `Suggested.lean` declares nothing and is unchanged.
- Cross-roadmap citations resolved at this head: 9. PadicPeriodRings §§6.1, 7.1–7.4; CrystallineRepresentationsAndKisinModules §3.1 (`MaxAdmissibleAlong`, the imported predicate), §7.2 (g); PadicHodgeRegulators §§1.5, 1.6; MordellLawrenceVenkatesh §1.8; ArithmeticGaloisRepresentations §§2.1, 2.1a, 2.2, 5.1 (the last four roadmaps are changed by this pull request with no heading added or removed).
- Dependency check: `depcheck: 52 roadmaps, 232 edges, 0 problem(s)`; no UPWARD or CYCLE line. PadicPeriodRings and CrystallineRepresentationsAndKisinModules are on `main`.
- Automatic checks at this head: all passed. Elaboration of `Suggested.lean` with `lake env lean`: no error and no warning (the file states no declaration; its docstring names the five headlines as not statable, unchanged from `main`). The `#check @name` comparison has nothing to compare: 0 declarations.
- Headline theorems and padding: unchanged from `main` (0 Lean declarations added, removed or restated); the one-tactic probe has no target.
- Changes outside the folder: all lie in the roadmap folders the pull request lists as its own; nothing outside `TauCetiRoadmap/`.
- Overlap facts: no id this README cites is dropped by an open pull request; this pull request drops no id of this roadmap; #3533 changes the same README (C02).

Overlap check: read GaloisRepresentationsOfUnitaryEigenforms, CongruencesOfTwistedThetaLifts, SelmerBoundsForAnticyclotomicTwists; nothing shared by the changed passage (the crystalline predicate is owned by PadicPeriodRings §7.3 and imported here and in CrystallineRepresentationsAndKisinModules; this roadmap states no predicate of its own).

Source independence: changed passages only: 1 passage compared with 0 sources (the changed line is a cross-roadmap citation with no source locator) and with its supplier's text at PadicPeriodRings §7.3, no wording shared beyond the section number; the arrangement was not compared, since the diff adds, removes and reorders no layer.

Research link: The README states the arithmetic used by a formalised route to the Riemann hypothesis for Dirichlet `L`-functions (`[ShortProof]`), and relates its cocycle counts to the Greenberg–Wiles formula, Grunwald–Wang (Wang 2014), Stickelberger-type annihilation (Coates–Sinnott 1974) and Rubin 1991; rests on the README's summary and references.

## Not verifiable

- Nothing in the changed or affected passages needed a text that could not be read.

## Source issues

- none

## For the human reviewers

- **Scope.** The README's principal source, `[ShortProof]`, is a public Lean repository (folder `grh` of lsernau/grh-lean at a fixed commit), not a refereed publication; the README's References section names it first. The roadmap is already on `main`; this change does not alter that.
