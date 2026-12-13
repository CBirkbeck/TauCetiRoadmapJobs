# Review of ComplexComparisonPartII (pull request #3027 at 9b33c79)

**Verdict:** accepted

**Summary.** An incremental re-review of the 4 lines changed since `382c87f`: the `*Needs:*` lines of `LogSmooth` (C5.5) and `RegularSingular` (C5.6) now write their citation of the logarithmic differentials as "CrystallineCohomology §CR.5.1", the id that section's heading carries. Accepted: the id is a heading of CrystallineCohomology on `main`, its paragraph “Logarithmic differentials” states what both sections use, no statement changed, and the file elaborates. There is no finding and no small correction; two format notes of the previous review remain, neither blocking. Nothing is left for a human to decide.

## N01 — "Given the continuity of evaluation, both are Hilbert-space theory" (C7.9, line 5541)

Separability does not come from the continuity of evaluation: it is inherited from the ambient `L²(B, e^{−φ}dλ)`. The sentence could read "separability is inherited from `L²`; the kernel identity is Parseval for the evaluation functional".

## N02 — C3.2d.5 names one ModularCurves section in two ways

The `*Needs:*` line of C3.2d.5 (line 1823) cites "ModularCurves §0.2", while the proof paragraph above it (line 1821), the scope entry (line 6223) and the supplier contracts (lines 6580 and 6741) still write "§0B". Both resolve, since ModularCurves maps Layer 0B to Layer 0.2; the four older places would read more easily as "§0.2".

## Previous findings

The previous report had no finding and no small correction; its two format notes are accounted for.

- N01 (C7.9, "both are Hilbert-space theory") — not repaired: the sentence stands at line 5541; written again as N01.
- N02 (ModularCurves §0.2 against §0B) — not repaired: lines 1821, 6223, 6580 and 6741 still write "§0B" beside "§0.2" at line 1823; written again as N02.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| C5.5 `LogSmooth`, against CrystallineCohomology §CR.5.1 and CR.5:log-algebra.2–.3 | `Spec ℂ[x,y,t]/(xy − t)` over the `t`-line, chart `ℕ → ℕ²`, `1 ↦ (1,1)`; trivial log structures; the identity | `ℤ → ℤ²`: kernel 0, cokernel `ℤ` torsion-free; map to `Spec ℤ[ℕ²] ×` base an isomorphism; `Ω¹_log` = `⟨dlog x, dlog y⟩/(dlog x + dlog y)`, free of rank 1 = relative dimension; fibre `xy = 0` singular | log smooth and not smooth, as the Check says; §CR.5.1's presentation `(Ω¹ ⊕ B ⊗ P^gp)` modulo `dα(p) − α(p)⊗p` and `Q^gp` gives the same module |
| C5.6 `RegularSingular`, against CrystallineCohomology CR.1.3 and §CR.5.1 | rank 1 on `G_m`: `∇ = d − a·dz/z`; `∇ = d + dz` | first: trivial lattice has a simple pole at `0` and at `∞` (`dz/z = −dw/w`); second: at `∞`, `dz = −dw/w²`, pole order 2, irregularity 1 in rank 1, no lattice with a logarithmic pole | the definition admits the first and excludes the second |

The rows of the previous reviews stand for every other statement, as in the previous review, of `382c87f`: no statement, Check or Lean declaration changed.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| C5.5 (`LogSmooth`) | CrystallineCohomology CR.5:log-algebra.2–.3 | yes | yes | headings “Morphisms of log schemes” and “Log smoothness”; the paragraphs “Log fiber products” and “Log smooth morphisms” are in them; untouched |
| C5.5 (`LogSmooth`) | CrystallineCohomology §CR.5.1 | yes | yes | heading “Log differentials, residues and the Cartier isomorphism”; its paragraph “Logarithmic differentials” gives the universal module for a prelog ring map, with `d` and `dlog` |
| C5.6 (`RegularSingular`) | CrystallineCohomology CR.1.3 | yes | yes | heading “Differentials, connections and stratifications”; untouched |
| C5.6 (`RegularSingular`) | CrystallineCohomology §CR.5.1 | yes | yes | the same paragraph; the logarithmic pole of a lattice is read in its `dlog` |
| C5.5 (`PrelogStructure`) | SchemeAndStackFoundations §1.10 | yes | yes | heading “The small étale site of an algebraic space”; for a scheme it gives the étale site of schemes étale over it, on which the monoid sheaf lives; untouched |
| C5.5 (`DivisorialLog`) | ResolutionOfSingularitiesCharacteristicZero §6.2 | yes | yes | heading “SNC compactification”: a smooth quasi-projective variety in characteristic zero is dense open in a smooth projective one with reduced strict normal crossings complement; untouched |
| C5.6 (regular singularity by lattices; algebraic Riemann–Hilbert) | ResolutionOfSingularitiesCharacteristicZero §6.2 | yes | yes | the same statement, used over `ℂ` on smooth quasi-projective `U`; C5.6 covers a general `U` by quasi-projective opens; untouched |
| C5.6 (algebraic Riemann–Hilbert) | SchemeAndStackFoundations §1.1 | yes | yes | heading “Descent of quasi-coherent modules and of sheaves”: quasi-coherent modules and sheaves glue along covers, here the cover by quasi-projective opens; untouched |

- Changed passages: 2 `*Needs:*` lines (README lines 4146 and 4212). Both carry the wording of `main`, which the merge brought in; against `main` the folder's change is unchanged in size (1583 insertions, 39 deletions; 0 layers or headings removed).
- Cross-roadmap citations resolved: 8 rows above, found in CrystallineCohomology, ResolutionOfSingularitiesCharacteristicZero and SchemeAndStackFoundations as on `main` (this pull request changes none of the cited sections).
- Source locators: none in the changed lines; the seeded sample's targets do not fall in C5.5's `LogSmooth` paragraph or C5.6's definition, and their locators stand as read in the earlier full review.
- Library declarations opened: none needed; the changed lines name Mathlib `Algebra.FormallySmooth` as before.
- Elaboration: `lake env lean` on `Suggested.lean` gives ten `sorry` warnings and nothing else; the file is unchanged since `382c87f`.
- Dependency check: `depcheck: 35 roadmaps, 154 edges, 0 problem(s)`; no UPWARD or CYCLE line. Automatic checks: all passed.
- Files outside the pull request's roadmap folders: none changed against `main`; those changed since `382c87f` are `main`'s, brought in by the merge.
- Pull request text: read against this head; the two re-cited lines are `main`'s wording and need no sentence, and nothing the description says of this folder is contradicted.

Overlap check: read SingularHermitianMetricsAndL2Methods, ComplexKahlerGeometry and RealAnalyticGeometry in the earlier full review; the change touches no owned object, so nothing shared beyond what that review records (plurisubharmonic functions, multiplier ideals and the `L²` theorems owned here). No open pull request drops an id cited here, and the one other open pull request that changes this roadmap merges cleanly with this one.

Source independence: changed passages only; 2 passages compared (two `*Needs:*` lines, which cite roadmap sections and no source), none shared; largest share Demailly's two books (demailly-agbook and demailly-analytic-methods), as in the previous review; arrangement not compared again: no layer added, removed or reordered.

Research link: Layer C7 states the `L²` theory that current work on multiplier ideals and positivity uses: Hörmander 1965, Skoda 1972, Ohsawa–Takegoshi 1987 with Błocki's constant (2013), Nadel 1990, Demailly 1992, Siu 1974, Guan–Zhou 2015. Rests on the README's references and on *Analytic Methods*.

## Not verifiable

- Nothing in the changed passages. The sources the earlier reviews could not read (Błocki 2013, Fornæss–Narasimhan 1980, Hörmander's *Introduction*, Lazarsfeld I–II, Guan–Zhou 2015 in print, and those cited by locator only) remain as listed there.

## Source issues

- none

## For the human reviewers

- none
