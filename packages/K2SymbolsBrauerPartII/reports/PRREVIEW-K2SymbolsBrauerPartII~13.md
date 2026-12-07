# Review of K2SymbolsBrauerPartII (pull request #4172 at 1218a13)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `f141f54`. The one change adds GeneralAlgebraicKTheory §7.9 to the *Needs:* line of §5.4. It is correct and necessary: this pull request moves the comparison of the K-theory pairings with the derived smash out of GeneralAlgebraicKTheory §1.8 and into the new §7.9, and §5.4 uses that comparison when it reduces an integral K₁ product modulo m. There is no finding. There are two small corrections: the GeneralAlgebraicKTheory supplier contract does not yet list §7.9, and one remark on untouched text names supplier declarations that KTheoryFiniteLocalFields does not have. There are no format notes and nothing for a human to decide.

## C01 — The GeneralAlgebraicKTheory supplier contract does not list §7.9, which §5.4 now consumes

The contract is where a reader looks up what each supplier must provide. As it stands, it omits the comparison of K-theory pairings with the derived smash. Before this pull request that comparison was part of §1.8. In `Exact supplier contracts`, under `From GeneralAlgebraicKTheory` (line 932), the contract says "Consume §§1.7–1.8's stable derived cofibers, homotopy exact sequence and suspension sign; Layer 5's connective K-spectrum; §§7.4–7.5's external and internal products …". The scope paragraph (line 872) lists the same sections. At this head, GeneralAlgebraicKTheory §1.8 ends "No K-theory pairing is an input", and §7.9 carries the K-theory comparison together with the three K-theory Checks that used to be in §1.8.

A one-clause fix would do it: after "§§7.4–7.5's external and internal products, naturality, associativity and graded commutativity", add "and §7.9's comparison of these K-theory pairings with the derived smash". If you like, add §7.9 to the list on line 872 as well.

## C02 — Untouched text: §5.4 (line 791) and the KTheoryFiniteLocalFields supplier contract (line 916) name declarations that the supplier does not have

These lines name `coeff`, `coeffGroup`, `reduce`, `bockstein`, `coeff_exact`, `earlyChern`, `bott`, `localizationBockstein`, `merkurjevSuslin` and `normResidueMap` as KTheoryFiniteLocalFields declarations. A reader who searches for them finds nothing, so these do not read as proposed names; they read as existing API. I checked: `coeff_exact`, `merkurjevSuslin` and `coeffGroup` occur in no roadmap on `main` or at any open head except this README. `earlyChern` occurs only in this README and three other consumer roadmaps, never in KTheoryFiniteLocalFields. KTheoryFiniteLocalFields' README and `Suggested.lean` on `main` declare none of the ten names. In the pinned Tau Ceti, the only match is a `coeffGroup` in the model-theory files, which is unrelated.

This text predates the pull request, and the change does not affect it. It belongs in a separate pull request. The fix would be to describe the objects in prose ("§1.1's coefficient spectrum, its reduction and Bockstein maps and their exact sequence"), or to name what KTheoryFiniteLocalFields actually declares.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| §5.4: `0 → K₂(F)/m → K₂(F;Z/m) → K₁(F)[m] → 0` and im red_m = ker ∂_m, any m≥1 | F=ℝ, m=2 | K₂(ℝ)/2 = C₂ from {−1,−1}; K₁(ℝ)[2] = μ₂ = C₂; middle term has order 4 | consistent with §5.4's first Check (nonzero right-hand term) |
| same | F=𝔽₅, m=6 | K₂(𝔽₅)=0; μ₆(𝔽₅) = gcd(6,4) = 2 elements, ±1; mod-2 part C₂, mod-3 part μ₃(𝔽₅)=1 since 3∤4 | matches §5.4's third Check |
| same | m=1; F=𝔽₃, m=2 | m=1: all three terms are 0. 𝔽₃: 0 → C₂ → C₂ | m=1 Check holds; agrees with KTheoryFiniteLocalFields §1.1's Check K₂(𝔽₃;ℤ/2)=ℤ/2 |
| §5.4's locator Soulé §2.2.3.1, pp.45–46 (soule lines 1400–1446) | the hypothesis on q; printed page | Source: any positive q, cone of q on S¹, long exact sequence, reduction r_q, product K(A)∧K(A′)→K(A⊗A′). Running heads read 45 and 46 | supports the statement without invertibility of m, as §5.4 says |
| Changed *Needs:* line: GeneralAlgebraicKTheory §§1.7–1.8, 7.9, Layer 5 | §1.8 at `f141f54` against §1.8 and §7.9 at head | Base §1.8: the K-theory pairing comparison and 3 K-theory Checks. Head §1.8: general level pairings, "No K-theory pairing is an input". Head §7.9: the K-theory comparison and the same 3 Checks | together the cited sections cover what was cited before |
| GeneralAlgebraicKTheory §7.9 Checks, now cited | ranks 2 and 3; Laurent boundary | 2·3 = 6 in K₀(k)=ℤ. [t⁻¹] = −[t] in K₁, so ∂{t⁻¹}·[R] = −[R], against +[R] for t | correct |
| Supply direction of §7.9 | merge order; §7.9's *Needs:* | GeneralAlgebraicKTheory is at line 20, this roadmap at line 210. §7.9 needs §1.8, §§7.2–7.4, §7.6 and §9.17, all of which exist at head; none cites this roadmap | downward, no cycle |
| C01: contract against *Needs:* | sections named | Contract (line 932): §§1.7–1.8, Layer 5, §§3.12–3.14, §§7.4–7.5. *Needs:* (line 804): §§1.7–1.8, 7.9, Layer 5, §§3.12–3.14 | §7.9 is missing from the contract |
| C02: ten KTheoryFiniteLocalFields names | that roadmap's README and `Suggested.lean` on main; all open heads; pinned Tau Ceti | 0 declarations of any of the ten. `coeff_exact` and `merkurjevSuslin` occur only in this README. `coeffGroup` appears in Tau Ceti only in model theory | the names are unresolved |
| Headline theorems (`symbolAlgebra_isCentralSimple`, `symbolAlgebra_split`, `symbolAlgebra_matrix_corner`, `conicSymbol_real_eq_neg_one_iff`, `conicSymbol_eq_hilbertSymbol`) | the diff against `Suggested.lean` | 0 changed lines; elaboration gives 5 `sorry` warnings at lines 54, 65, 83, 117, 124 | unaffected by the change |

- Previous review: its one finding, R01, concerned the description of the pull request that added this roadmap and was marked repaired there. Nothing from it carries to this head.
- Record: the folder at `f141f54` and at head has the same 5 layers and 28 numbered sections, and no heading is removed or retitled. The two README files differ only in the changed line.
- Sources: 1 locator opened (Soulé §2.2.3.1, pp.45–46). The other seeded targets lie in unchanged passages that the change does not affect.
- Cross-roadmap citations resolved: GeneralAlgebraicKTheory §§1.7, 1.8, 3.12–3.14, 7.2–7.4, 7.6, 7.9, 9.17 and Layer 5 at head; KTheoryFiniteLocalFields §§1.1, 1.8; AlgebraicKTheory §2.3; KTheoryLowDegrees §8.1 on main.
- Other open pull requests that change this roadmap (GRH goal, LMFDB goal, generated lists, id resolution, goal layers) carry the identical line 804 and the same GeneralAlgebraicKTheory §§1.8 and 7.9, so there is no conflict.
- Dependency check: `depcheck: 51 roadmaps, 256 edges, 0 problem(s)`. No UPWARD, CYCLE or moved line.
- Automatic checks: every scanner count is 0 except one false positive (below). The worker's run, including the targeted build, passed.
- Elaboration: `lake env lean` on `TauCetiRoadmap/K2SymbolsBrauerPartII/Suggested.lean` exits 0, and the only warnings are the five `sorry`s. Nothing changes outside the pull request's own roadmap folders.

Overlap check: I read K2SymbolsBrauer, ArithmeticKTheory and KTheoryFiniteLocalFields on main, and KTheoryFiniteLocalFields at its open heads. None of them owns the K-theory pairing comparison, which GeneralAlgebraicKTheory owns (§1.8 for the general comparison, §7.9 for the K-theory case). Finite-coefficient exactness is KTheoryFiniteLocalFields §1.1's, and §5.4 says it owns none. Nothing is shared.

Downstream use: not required for a review of a change. The change alters no statement.

Source independence: changed passages only. I compared 2 passages with 1 source (the changed *Needs:* line, a list of section ids; §5.4's statement against Soulé §2.2.3.1, which is in French with no clause-by-clause match) and found nothing shared. The largest share is weibel, 21 of 50 locators as counted in the review of this text on `main`. No layer was added, removed or reordered, so the table of contents was not compared.

Research link: Layer 5 states Tate's 1976 comparison of K₂ of global fields with H²(F, Z_ℓ(2)) and Soulé's 1978 étale Chern classes, which are inputs to the Lichtenbaum and Birch–Tate circle of questions. This rests on the README's summary and references, and on soule §2.2.

## Not verifiable

- none

Automatic checks set aside as false positives: my run of the check for changes outside the folder flags the 41 files of this pull request's other roadmap folders. Those folders are the pull request's own, and nothing else changes outside them.

## Source issues

- none

## For the human reviewers

- none
