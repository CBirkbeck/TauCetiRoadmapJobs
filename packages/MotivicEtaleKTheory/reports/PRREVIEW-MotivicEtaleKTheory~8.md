# Review of MotivicEtaleKTheory (pull request #7211 at 09a534c)
**Verdict:** accepted

**Summary.** The added Whitney extension and real-analytic flat-ideal sections repair the previously unowned inputs of the logarithmic resolution. No blocking finding remains, and the current title and description accurately account for this folder's changes. There is one small correction concerning fingerprint classifications and one retained format note concerning source locators. No question is left for human reviewers.

## C01 — Five changed Layer 3 units have no fingerprint classification

Completion tracking cannot distinguish the revised prerequisites from the previous contracts. `goals/fingerprint-changes/ArithmeticKTheory-84f203c4.toml` has no entry for MotivicEtaleKTheory Layer3 or §§3.1–3.4, whose fingerprints change through the Layer 3 Dependencies and §3.2's own text. Classify these transitions using `tauceti-roadmap fingerprints --pr 7211 --kinds FILE`. The PR description already acknowledges this omission.

## N01 — Retained source-extraction locators are not portable references

In `TauCetiRoadmap/MotivicEtaleKTheory/README.md`, §2.2 still appends “Levine94 line 1210” to Theorem 3.1, p.276; similarly throughout the unchanged text. Keep the published theorem and page locators and omit extraction-line references and their explanation in the References preface.

## Previous findings

The review of ef89d56 had no R-numbered findings.

- C01 — repaired: §§3.5–3.6 now state Whitney/relative Borel extension and regular situation with the flat-ideal sum; §3.2 and its Dependencies cite them instead of requesting unowned supplier results.
- N01 — partly repaired: the moved material now uses published locators alone; extraction-line locators remain elsewhere, as recorded in N01 above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §3.5 Whitney compatibility and Taylor jets | f(x)=x; false jet F₀(x)=x, Fₖ=0 for k>0 | True jet: order-1 remainder 0; false jet: remainder y−x, normalized absolute remainder 1 | Correct positive and negative controls | none |
| §3.5 Whitney extension | A=∅, A=U; A={0}, E=0 | Empty jet has no conditions; full jet extends by f; zero target has unique zero map | Degeneracies consistent | none |
| §3.5 nonuniqueness | A={0}⊂ℝ, zero jet | 0 and exp(−1/x²) have identical zero jets; values at 1 are 0 and e⁻¹ | No uniqueness asserted | none |
| §3.5 relative Borel normalization | Coefficients 1,1,2; coefficients n!; normal derivatives (m!)²sin y | Derivatives 1,1,4; (n!)²; m=2,y=π/2 gives 4; ratio of successive n! coefficients n+1→∞ | Factorials and divergent-series example correct | none |
| §3.6 restriction complex and regular situation | A=B={0}; prescribed jet h on intersection | ρ(h)=(h,h); π(h,h)=0; π(h,0)=h | Injection, surjection and middle exactness have correct directions | none |
| §3.6 real-analytic sets | Coordinate axes; ∅; U | Equations x=0, y=0; 1=0 gives ∅; 0=0 gives U | Definition includes the required boundary cases | none |
| §3.6 flat-ideal sum | A=∅,B=U; A=B=U; A=B={0} | C∞=C∞+0; 0=0+0; φ=φ+0 with φ(1)=e⁻¹ | Correct, including zero-order flatness | none |
| §3.6 flat-ideal decomposition | A={x=0}, B={y=0}, f=φ(x)+φ(y) | f(0,1)=e⁻¹; φ(x)∈I∞(A), φ(y)∈I∞(B); f∉I∞(A)∩I∞(B) | Sum, not intersection | none |
| §3.6 deduction from jet exactness | j_A(g)=j_A(f), j_B(g)=0 | j_A(f−g)=0; j_B(g)=0; (f−g)+g=f | Both inclusions in the ideal equality follow | none |
| §3.2 repaired local-resolution inputs | f(z,w)=exp(−1/|zw|²), (z,w)=(−2,1) | f log|z|²/(z w̄)=−e⁻¹ᐟ⁴log(4)/2; jets on axes are 0 | New prerequisites preserve the stated local estimates | none |

Untouched statement rows stand as in the previous review, of ef89d56.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.2 | ComplexComparisonPartII §§C5.1, C5.3, C5.5–C5.6 | yes, main | yes: de Rham, proper Hodge, logarithmic and regular-singular comparisons | trivial connection has residue 0 |
| §3.2 | EtaleCohomologyFoundations §§G.1–G.3 | yes, main | yes: compactification, Nagata and common refinements | separated finite-type complex schemes qualify |
| §3.2 | ResolutionOfSingularitiesCharacteristicZero §§5.1–5.6, 6.4 | yes, main | yes: resolution, boundary cleanup and SNC coordinates | characteristic zero |
| §3.2 | EnhancedDerivedSheaves §§0.1–0.4, E2.6 | yes, main | yes: enhanced categories, replacements, functors and descent | existing geometric use unchanged |
| Layer 3 Dependencies | DifferentialGeometry Layers 0–1, 5–9 | yes, main | yes: smooth calculus and forms | Whitney extension is now local §3.5 |
| §§3.5–3.6 ownership prose | DifferentialGeometry Layers 0–1 | yes, main | location of related calculus, not a claim that extension is supplied | new inputs are explicitly owned here |

- Sources: Burgos94 Theorems 3.1, 3.3–3.5, printed pp.72–74, and §3's real-manifold convention, pp.70–71, checked in the cached Numdam text; formula-extraction limitation below. The new statements repair a previous correction, without introducing personal mathematics or a new source.
- Pinned definitions opened: Mathlib/Analysis/Calculus/ContDiff/Defs.lean:1068 (`ContDiff`), ContDiff/FTaylorSeries.lean:805 (`iteratedFDeriv`), Analysis/Analytic/Basic.lean:119 (`AnalyticOnNhd`). Tau Ceti's weak Whitney topology on open map spaces does not assert extension from relatively closed subsets.
- Automatic checks: every worker check passed, including the targeted build and supplier-gap check. Independent dependency output: `depcheck: 68 roadmaps, 253 edges, 0 problem(s)`; section output: `sections: 0 finding(s) against 18206f1ca23f (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/MotivicEtaleKTheory/Suggested.lean` exits 0 without output. The file is unchanged and contains no declarations; signature and one-tactic probes therefore have no targets.
- PR text: its paragraph beginning “MotivicEtaleKTheory also states” names both additions and the changed prerequisites accurately; the folder is correctly described as a revision. No layer or Lean declaration is removed. All changed files belong to the expressly listed folders or the PR's fingerprint record; `core = true` remains present.
- Fingerprints: Layer3 and §§3.1–3.4 are unclassified; no editorial classification for this folder requires reversal. Seeded targets are unchanged except for §3.2's prerequisites affecting §3.4; no unchanged source sample was repeated.
- Filed text: none found.

Overlap check: read the scopes of Polylogarithms, SchemeKTheoryOperations and MotivesAndAlgebraicCycles on main, and DifferentialGeometry's relevant calculus material; the focused open/main object search found the Whitney extension and regular-situation targets only here. Scheme K-theory remains SchemeKTheoryOperations' supply, motives remain MotivesAndAlgebraicCycles' supply, and Polylogarithms consumes this roadmap's universal regulator. The new inputs introduce no second owner; the broader overlap audit stands from ef89d56.

Source independence: changed passages only; six prose passages compared with one source, Burgos94 §3, with no copied prose or reused source material found. BF retains the largest extraction-locator share, 74 of 219; that count is not a new verification of its unchanged locators. No layer was added, removed or reordered, so arrangement was not compared again.

Research link: Layers 2 and 6–7 build the comparison of higher Chow groups with rational K-theory (Levine 1994, Theorem 3.1) and Beilinson's regulator on higher Chow groups (Burgos Gil–Feliu 2009; Burgos Gil–Feliu–Takeda 2009), consumed by Polylogarithms and BorelRegulators. Rests on the README summary and those sources.

Scope: mainstream mathematics — the added repair inputs are smooth analysis used in the logarithmic Dolbeault comparison: Burgos94, Compositio Mathematica 92 (1994), Theorems 3.1 and 3.3–3.5; venue verified from the Numdam cover. They connect directly to native smooth calculus and are not the contributor's own results.

## Not verifiable

- Some displayed formulas in Burgos94 pp.72–74 are absent from the cached text extraction; the theorem prose and proof of equivalence are readable, but the original displayed notation was not visually checked.
- Bloch86 §7 and Beilinson85 §§1–2 remain uncertified, cited by locator only; Levine98 remains waived. These unchanged citations were not reopened.

## Source issues

- none

## For the human reviewers

- none
