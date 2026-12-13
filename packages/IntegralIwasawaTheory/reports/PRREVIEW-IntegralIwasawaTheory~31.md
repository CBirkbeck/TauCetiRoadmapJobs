# Review of IntegralIwasawaTheory (pull request #5277 at 3d2f4bb)

**Verdict:** accepted

**Summary.** An incremental re-review of the 12 lines changed since `e299e1e`, together with the pull request's title and description. The twelve lines are the text `main` now has for this folder, brought in by merging `main`: four `*Needs:*` lines cite DerivedModuleAlgebra and EtaleCohomologyFoundations by the ids their headings carry, and one sentence of §0.2a moves from its `*Needs:*` line into its proof route. Every cited id was resolved and states what is used, no statement changes, and the file elaborates with `sorry` as its only warning. Accepted, with no small correction and one format note carried from the previous review, not blocking; one source (Brumer 1967) could not be read, which the human reviewers should note.

## N01 — The last Check of §12.7 tests oddness only outside the stated range of n

The fourth Check of §12.7 (line 1991) takes p = 2 and n = 2, which the bound `2≤n≤p−1` already excludes (the range is empty at p = 2). Oddness is used in the second display of `rational_specialValueEuler`; a Check that would test it there: at p = 2, `#H⁰(ℚ,ℚ₂/ℤ₂(n))=2^{2+v₂(n)}` for even n (8 at n = 2, as `w₂(ℚ)=24`), not `2^{1+v₂(n)}`.

## Previous findings

The previous review, of `e299e1e`, had no finding and no small correction; its format note is accounted for here.

- N01 — not repaired: the fourth Check of §12.7 still reads "p must be odd. By `dyadic_specialValueEuler` of §12.3, `H²_et(ℤ[1/2],ℤ₂(2))` has order 2"; written again as N01 above.

## Verified sound

The diff changes no statement; the rows are for the statements whose `*Needs:*` lines or proof route it changes.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §0.2a classification of closed subgroups and quotients of `ι → ℤ_[p]` (sentence on the infinite-rank argument moved into the route) | ι empty; ι finite; ι = ℕ | rank 0: trivial group, dual 0; finite ι: elementary divisors suffice; ι = ℕ: dual `⊕_ℕ ℚ_p/ℤ_p`, p-torsion dimension ℵ₀ = #ι, so the dual argument is needed only here | the moved sentence is true where it now stands; the `*Needs:*` line lists inputs only | none |
| §2.0 `arithmeticCompactSupport` (`*Needs:*` now cites DerivedModuleAlgebra §§0.I.1, 0.2, 1.1, 1.1.1 with Tau Ceti's towers) | zero coefficients; the tower `ℤ/pⁿ` | zero tower: `Rlim = 0`; `ℤ/pⁿ` with surjective transitions: `lim¹ = 0`, `Rlim = ℤ_p` in degree 0, as §1.1 states for Mittag-Leffler towers | DerivedModuleAlgebra has no §1.T.1 heading; §1.1 is where derived limits of towers are stated | none |
| §9.0 ordinary Eisenstein family and §9.5 (`*Needs:*` now list EtaleCohomologyFoundations §§F.0.1–F.4.6 by heading id) | each of the 24 ids listed, and §0.11 | 24 of 24 ids are headings of that README (F.0.1–F.0.4, F.0.A1, F.0.A0, F.0.A2, F.1, F.2.1–F.2.7, F.3.0, F.3, F.4.0–F.4.6); §0.11 is "Algebraic smooth trace and curve duality" | all resolve; the list is the old range "F.0–F.4" spelled out | none |
| §10.0 `arithmeticLocalMappingFiber` (`*Needs:*` as §2.0, with §§1.E.0–1.E.1) | zero family; one place | zero maps: fiber is the source shifted sum, cone 0 on zero coefficients; §§1.E.0, 1.E.1 are "Finite models and the effectivity interfaces" and "Effectivity of compatible perfect systems" | cited sections state what the line uses | none |

The rows of the previous reviews for untouched statements stand as in the previous review, of `e299e1e`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.2a | LocallyCompactAbelianGroups §§1.1, 1.4–1.7, 3.2 | yes, on main | yes: dual group, dual of a subgroup, compact/discrete, exactness, products and directed unions, torsion and divisibility | citation unchanged; one sentence left the line |
| §0.2a | ProfiniteProPGroups (completed) | yes, on main | yes: the finitely generated pro-p classification | unchanged |
| §2.0 | ClassFieldTheory Layer 5, Layers 10–13 | yes, on main (Layers 0–14) | yes: local duality and the global layers | unchanged |
| §2.0 | ProfiniteCohomology Layers 0–12 | yes, on main (Layers 0–13) | yes | unchanged |
| §2.0 | DerivedModuleAlgebra §§0.I.1, 0.2, 1.1, 1.1.1 | yes, on main | yes: K-injective and K-flat replacements, derived tensor, derived limits of towers, unbounded derived Hom | the id 1.T.1, which no heading carries, is gone; §1.1 names the Tau Ceti towers |
| §9.0 | ModularCurvesPartII §§13.4, 5.17, 9.1–9.2, 17.2 | yes, on main | yes: Hecke adjoints, level problems, degeneracy maps, diamond operators, Eichler–Shimura | unchanged |
| §9.0 | ModularForms Layers 0–8; ModularCurves | yes, on main | yes | unchanged |
| §9.0 | EtaleCohomologyFoundations §§F.0.1–F.0.4, F.0.A1, F.0.A0, F.0.A2, F.1, F.2.1–F.2.7, F.3.0, F.3, F.4.0–F.4.6, 0.11 | yes, on main, every id a heading | yes: compact-support cohomology (F.2.5), adic systems and finiteness (F.4.0–F.4.6), trace and curve duality (0.11) | changed: ids spelled out |
| §9.0 | PadicMeasuresIwasawaAlgebras §§1, 4 | yes, on main (Layers 1 and 4) | yes: completed group rings, Weierstrass theory | unchanged |
| §9.5 | EtaleCohomologyFoundations §§F.0.1–F.0.4, F.0.A1, F.0.A0, F.0.A2, F.1, F.2.1–F.2.7, F.3.0, F.3, F.4.0–F.4.6 | yes, on main | yes: cohomological carriers | changed: ids spelled out |
| §10.0 | ProfiniteCohomology Layers 5–12 | yes, on main | yes | unchanged |
| §10.0 | DerivedModuleAlgebra §§0.I.1, 0.2, 1.1, 1.1.1, 1.E.0–1.E.1 | yes, on main | yes: derived limits, finite models, effectivity of perfect systems | changed: 1.T.1 gone, towers named |
| §10.0 | PadicMeasuresIwasawaAlgebras §§1, 5 | yes, on main (Layers 1 and 5) | yes: completed coefficients, determinants | unchanged |

- Source locators checked against the text: 0; the diff adds or changes no source citation, and no target of the seeded sample falls in a changed passage.
- Library declarations opened at the pin: 2. `TauCeti.ModuleTower` (`TauCeti/Algebra/Category/ModuleCat/Tower/Basic.lean`, an abbreviation for `ℕᵒᵖ ⥤ ModuleCat R`) and `TauCeti.ComplexTower` (`TauCeti/Algebra/Category/ModuleCat/Tower/Milnor/Basic.lean`); both exist at the pinned Tau Ceti.
- Cross-roadmap citations resolved: 13 rows above, all on main; the twelve changed lines are identical to `main`'s text for this folder, so the folder's change against `main` is what the previous review read (86 insertions, 9 deletions; headings added §4.6 and §12.7, none removed or retitled; 13 layers kept).
- Elaboration: `Suggested.lean` elaborates with 16 warnings, all `declaration uses sorry`; no `set_option`; the file is unchanged since `e299e1e`.
- Automatic checks: all passed at this head; the bare `import Mathlib` is noted there as form only.
- Dependency check: `depcheck: 35 roadmaps, 150 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Changes outside the folder: the pull request changes 28 files against its merge base (24 README files, 4 Lean files), all in the 24 folders it owns.
- Description against this head: the row "IntegralIwasawaTheory | §4.6, §12.7", the Layer 4 Dependencies sentence and the four Layer 0 proofs agree with the folder. The description counts five Lean files and says `EllipticCurveModularityTotallyReal/Suggested.lean` no longer states `realCyclotomic_isCMField`; at `3d2f4bb` that file is unchanged, but the pull request's branch has since gained a commit that makes exactly this change, so the sentence is right for the branch as it now stands and no correction is asked.

Overlap check: read EulerSystemsCyclotomicMainConjecture, CyclotomicClassGroupsAndStickelberger and SelmerIwasawaCohomology; nothing shared (as in the previous review; the change adds no object). The three open pull requests that also change this folder merge cleanly with this one; no id cited here is dropped or defined only by an open revision.

Source independence: changed passages only; 5 changed passages compared (four `*Needs:*` lines and one moved sentence of §0.2a), none cites or words a source, none shared; no layer is added, removed or reordered, so no arrangement was compared.

Research link: §4.6 is Brumer's 1967 theorem, used through Billot 1986 in the inert anticyclotomic CM main conjecture (InertAnticyclotomicCMMainConjecture §4.3). §12.7 is the odd part of the cohomological Lichtenbaum formula for ℚ (Kolster 2009, Corollary 3.4), used for Feng–Galatius–Venkatesh, Theorem 8.1 (ArithmeticKTheoryPartII §8.6). Rests on the README's consumer lines, Sharifi p. 35 and Kolster p. 15.

## Not verifiable

- Brumer, Mathematika 14 (1967), 121–124: paywalled, no legal copy in the sources cache. What §4.6 takes from it was confirmed in the previous review in Sharifi, Theorem 1.5.21 and its proof, which §4.6 cites beside it.
- The part of the description after the point where its quotation is cut was read only for the sentences on the Lean files.

## Source issues

- none

## For the human reviewers

- **Not tested.** Brumer 1967, cited in README §4.6 (line 789), could not be read (paywalled). The statement and the wording of §4.6 were compared with Sharifi, Theorem 1.5.21 and proof (pp. 35–36), cited beside it.
- **Licence.** Kolster 2009, read to check §12.7, is hosted on the Maine–Québec conference site (`maine-quebec.mat.ulaval.ca`), not on the author's own page; the README's reference list (line 2090) labels the link "Author notes".
