# Review of SecondMomentsOfPoincareSeries (pull request #3533 at 803f4cc)
Folder: `TauCetiRoadmap/ShortGRH/SecondMomentsOfPoincareSeries/`
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 14 lines changed since `619b15a`, which repair the three small corrections of the previous review (the standard reading of 4.3 (b), the locators in 2.2, the conjugates in the proof route of 4.3 (b)); each repair is correct and introduces no new problem. No finding. There is one small correction, on the pull request's description, which names no change to this roadmap, and one format note carried over on untouched text. The scope question about `[ShortProof]` stays with the human reviewers.

## C01 — The description's "What changes" names no change to this roadmap, whose 4.2 and 4.3 gain suppliers and whose 4.3 (b) and 5.4 (a) gain proof routes

A reader of the description cannot tell that this folder changes beyond wording. The part of the description up to "Dependencies and the target list" does not name SecondMomentsOfPoincareSeries, while against main the folder changes by 168 lines: 4.3 gains a *Proof route* for (b) with two new entries on its *Needs* line (HolomorphicDiscreteSeriesOfUnitaryGroups §2.3 and Tau Ceti `IsDedekindDomain.FiniteAdeleRing.denseRange_algebraMap`, a library declaration the roadmap did not use on main); the *Needs* line of 4.2 gains AdelicUnitaryGroupsAndAlgebraicModularForms §1.1; 5.4 gains a *Proof route* for (a) from HermitianFormsAndLattices §6.4 (b); and a paragraph *In standard terms* of 4.3 names AdelicAlgebraicGroups §4.2, a roadmap this one did not name on main.

A sentence that would be right, under "What changes": "In SecondMomentsOfPoincareSeries, 4.3 (b) and 5.4 (a) have *Proof routes*: the density of `𝖴(E)` in `𝖴(𝔸_f)` from the Heisenberg factorisation of HolomorphicDiscreteSeriesOfUnitaryGroups §2.3 and Tau Ceti `IsDedekindDomain.FiniteAdeleRing.denseRange_algebraMap`, and the bound for the masses of frames from HermitianFormsAndLattices §6.4 (b); the *Needs* of 4.2 names AdelicUnitaryGroupsAndAlgebraicModularForms §1.1; a paragraph *In standard terms* of 4.3 names AdelicAlgebraicGroups §4.2 and creates no dependency." If the part of the description after "Dependencies and the target list" already says this, nothing is needed.

## N01 — Untouched text: four origin lines cite Petersson (1930) without a section or page

Carried over, not repaired, in text the change does not touch: the origins of 4.9 (line 1172), 4.10 (line 1205), 5.1 (line 1397) and 6.4 (line 1848).

## Previous findings

- The previous review, of `619b15a`, had no finding (no R-numbered remark). Its small corrections and format note:
- C01 (4.3, "restriction of scalars from `E`") — repaired: "for `𝖴` as a unipotent group over `E⁺`, whose points over `E⁺` and over the finite adeles of `E⁺` are the elements of `𝖴` with entries in `E` and in `𝔸_f`" (line 1027).
- C02 (2.2, two facts without locator) — repaired: "`r` is odd (OneSidedPrimeSumBoundsAndAdmissibleData §3.3 (b)) and `E/E⁺` is unramified at every finite place (5.4, proof route)" (lines 339–340).
- C03 (4.3 (b) route, "polynomials in the coordinates") — repaired: "polynomials in the coordinates of the `v_a`, their conjugates and the `β_a`, with coefficients in the image of `E`" (lines 1002–1003).
- N01 (Petersson (1930) without a locator) — not repaired: kept above as a format note on untouched text.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| 2.2, standard reading: on the data `r` is odd | OneSidedPrimeSumBoundsAndAdmissibleData §3.3 (b) at this head | (b) reads "`m` and `k` are even, `r` and `t` odd; `r + 1 = k + m`": even + even − 1 is odd, consistent | holds; locator resolves | none |
| 2.2, standard reading: `E/E⁺` unramified at finite places, cited to 5.4 route | route of 5.4, lines 1518–1519 | route: `ℚ(ζ)` unramified over its real subfield (order of `ζ` not a prime power or twice one), `E = E⁺(ζ)`; base change keeps unramified | holds; pointer resolves; forward, no *Needs* edge | none |
| 4.3 (b) route: entries polynomial in coordinates, conjugates, `β_a` | Heisenberg element of HolomorphicDiscreteSeries §2.3; `ϱ = 0`, `ϱ = 1` | `ν(v, β)w = w + w(e*)v + ((β − τh(v,v))w(e*) − h(v,w))e`: `h` conjugate-linear in `v`, so conjugates enter; conjugation continuous on `𝔸_f`, fixes image of `E`; `ϱ = 0`: `𝖴 = 1` | holds | none |
| 4.3 (b) route: `t − t̄` dense in skew elements | `τ = 1/2`, skew `β` | `τβ − conj(τβ) = (τ + τ̄)β = β`; `E` dense in `𝔸_f` by the Tau Ceti declaration, so `t → τβ` gives `t − t̄ → β` | holds | none |
| 4.3, standard reading: `𝖴` a unipotent group over `E⁺` | `ϱ = 1`; AdelicAlgebraicGroups §4.2 on main | `dim_{E⁺}𝖴 = ϱ(2ϱ + 2k + 1) = 2k + 3`, odd, so not a restriction from `E`; `𝔸_{E,f} = E ⊗_{E⁺} 𝔸_{E⁺,f}`, so points agree; §4.2: every unipotent `N/F`, `N(F)` dense in `N(𝔸_F^S)`, `S = ∞` | holds | none |

The rows for the untouched statements stand as in the previous review, of `619b15a`.

- Source locators checked against the text: none; the changed passages add no published locator. Of the seeded sample, no target lies in a changed passage (2.2, 4.3 are not sampled; 5.4 is sampled and untouched, cited by the new pointer of 2.2, checked above).
- Library declarations opened at the pins: 1. Tau Ceti `IsDedekindDomain.FiniteAdeleRing.denseRange_algebraMap` (`TauCeti/RingTheory/DedekindDomain/FiniteAdeleRing/Basic.lean`): `DenseRange (algebraMap K (FiniteAdeleRing R K))`; listed in the Tau Ceti contract for 4.3 (b).
- Cross-roadmap citations resolved: 3. OneSidedPrimeSumBoundsAndAdmissibleData §3.3 (b) and HolomorphicDiscreteSeriesOfUnitaryGroups §2.3 at this head; AdelicAlgebraicGroups §4.2 ("Strong approximation for unipotent groups") on main.
- The roadmap as a record: against the merge base no heading is removed, added or retitled; six layers at both; the change since `619b15a` touches no heading, no lettered statement and no *Needs* line.
- Supplier order: `depcheck: 51 roadmaps, 250 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: the worker's run passed every check. `lake env lean` on `Suggested.lean` exits 0 with no message; the file is unchanged and declares no theorem, so the one-tactic probe and the `#check @name` comparison had nothing to act on. The pull request changes no file outside `TauCetiRoadmap/ShortGRH/`.
- Overlap check: read RemainingAndMainTermsOfSecondMoments, HolomorphicDiscreteSeriesOfUnitaryGroups (on main, revised by this pull request), BesselPoincareSeriesAndGramBounds (open); the changed passages share nothing: the Heisenberg factorisation of `𝖴` is owned by HolomorphicDiscreteSeriesOfUnitaryGroups §2.3, unipotent strong approximation by AdelicAlgebraicGroups §4.2, both cited.
- Pull request text: title and the description up to "Dependencies and the target list" read against the folder's change. "No section … removed, renumbered or reordered" and "No Lean declaration is removed or restated" hold for this folder (headings identical, `Suggested.lean` identical to main). No sentence is contradicted; one omission, C01. The description after that heading was not available and is outside this check.

Source independence: changed passages only; 3 changed passages compared (2.2 standard reading, the route of 4.3 (b), the standard reading of 4.3) with 0 source texts: they cite roadmap sections and a library declaration only, and none reproduces a source's wording. Largest share of the locators: `[ShortProof]`, nearly all, not read. Arrangement not compared: no layer is added, removed or reordered.

Research link: Layer 6 places the route in standard theory: Hecke algebras, Bessel models (Gan–Gross–Prasad), cuspidal multiplicities of inner forms (Arthur–Clozel 1989; Labesse 1999), Poincaré series (Petersson 1930; Godement 1958). The change adds the mass formula for hermitian lattices and unipotent strong approximation. Rests on the README's Summary, origin lines and References.

## Not verifiable

- `[ShortProof]` (the repository `lsernau/grh-lean` on GitHub, README References): not among the places sources may be read from here; the changed passages cite none of its locators.
- Petersson (1930), Math. Ann. 103 (origins of 4.9, 4.10, 5.1, 6.4; untouched text): no legal copy was read.
- The pull request's description after "Dependencies and the target list": not available to this review.

## Source issues

- none

## For the human reviewers

- Scope: the route's principal source is `[ShortProof]`, the formal-proof repository `lsernau/grh-lean` (README, References), not a refereed publication; the README's Summary (line 3) says the argument proves the Riemann hypothesis for Dirichlet L-functions.
- Licence: the licence of `lsernau/grh-lean` was not read.
- Not tested: `[ShortProof]`, the source with the largest share of the locators, was not read; neither its wording nor its file arrangement was compared with the roadmap.
