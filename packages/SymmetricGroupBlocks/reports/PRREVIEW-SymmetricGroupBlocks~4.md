# Review of SymmetricGroupBlocks (pull request #3512 at af19cf7)

**Verdict:** accepted

**Summary.** Accepted: no finding. This is an incremental re-review of the 59 lines changed since `c52b91b`, which answer the remarks of the previous review: the citations of the unwritten branching roadmap and the fork links are gone, the dominance convention now stands under the Tau Ceti contracts with its file, the cellular composition-factor bound is a target of §1.5, the Vershik–Okounkov locators are given and listed, and the module docstring says why four headlines are unstated. Each was checked against the pins, the suppliers on main and the source. There are one small correction and two format notes, none blocking; the unreadable texts and one licence question remain for the human reviewers.

## C01 — The sentence on where the cellular bound belongs overlooks the roadmap that already owns general cellular theory

§1.5 (lines 322–324) says of the composition-factor bound that it "is general cellular-algebra theory and should move to a cellular-algebras supplier if one is written". Two things mislead. A supplier for general cellular algebras exists on main: TemperleyLieb §5.1 ("Cellular algebras (reusable infrastructure)") builds the cell modules, forms and simples on `TauCeti.CellularBasis`, and TypeAHeckeAlgebras §1.4 consumes it; it does not state Graham–Lehrer's Proposition 3.6, which is why the bound is rightly a target here. And "should move … if one is written" leaves the owner undecided, where the contract paragraph (lines 665–667) is definite: no supplier states it, so §1.5 proves it.

Replace the sentence by one that agrees with the contract, for example: "It is stated for every cellular algebra over a field, on the cell modules of TemperleyLieb §5.1, which does not state it."

## N01 — The docstring's reason does not cover the Cartan identity

The new sentence of the module docstring of `Suggested.lean` gives as missing carriers the Brauer projection, `IsDefectGroup` and the Murphy basis. The first headline listed, `C = Dᵀ D`, needs none of these; what it lacks at the pin is the Cartan matrix of GrothendieckEulerForms (the pinned Tau Ceti has `IsProjectiveCover` but no Cartan matrix of a finite-dimensional algebra). Add it to the parenthesis.

## N02 — Most Lean names are still absent from the README

Apart from `exists_linearEquiv_dual_transpose`, `decompositionNumber`, `IsCoreBlock`, `IsRegularization` and `Nat.Partition.Dominates`, the theorems of `Suggested.lean` are matched to their prose only through the section numbers in their docstrings.

## Previous findings

- none: the previous report (of `c52b91b`) had no finding. Its small corrections and format notes:
- C01 (previous) — repaired: "A planned roadmap on branching and block equivalences would take the labelled modules, additive elements `X_j` and block projectors from here"; the Layer 0 citation and both fork links are gone; the ModularSchurWeyl link resolves on main.
- C02 (previous) — repaired: "In `Nat.Partition.Dominates μ λ`, declared in `TauCeti/Combinatorics/Enumerative/Partition/Dominance.lean`", now under "From SchurWeyl and the symmetric-group library"; the Mathlib-branch link is gone.
- C03 (previous) — repaired: "Prove, for a cellular algebra over a field, the composition-factor bound (Graham–Lehrer, Proposition 3.6)"; the sentence added after it is C01 above.
- N01 (previous) — repaired: Proposition 5.3, Theorem 5.8 and Proposition 6.1 are cited at the claim and the paper is in the References.
- N02 (previous) — repaired: "in the form over every commutative ring stated there for the additive elements".
- N03 (previous) — partly repaired: "They are not stated here, because their carriers (…) are not declarations of the pinned Tau Ceti" (N01 above).
- N04 (previous) — not repaired (N02 above).

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §1.5: cellular bound `[C_λ : L_μ] ≠ 0 → μ ⊴ λ`, now a target | `𝔖₂`, `p = 2`; `𝔖₃`, `p = 3` | `p=2`: only simple `L_(1,1)`, in `C_(2)` and `C_(1,1)`; `(1,1) ⊴ (2)`. `p=3`: `C_(3)=L_(2,1)`, `C_(2,1)` has `L_(2,1)`, `L_(1,1,1)`; both dominated | holds in each case | C01 |
| §1.5: content = column − row; tableaux ↔ content vectors (Prop. 5.3) | `(2,1)`, tableaux `12/3`, `13/2` | content vectors `(0,1,−1)` and `(0,−1,1)`, distinct; source: content is x-coordinate minus y-coordinate (okounkovvershik2005 line 842) | agrees | none |
| §1.5: joint spectrum of `X₁,…,X_n` is the set of tableaux (Thm 5.8); seminormal form (Prop. 6.1) | `n = 2` | `X₂ = (12)`: eigenvalues `1` on `(2)`, `−1` on `(1,1)`; two content vectors `(0,1)`, `(0,−1)`, two tableaux | agrees | none |
| Contract: `Nat.Partition.Dominates μ λ` has partial sums of `μ` at least those of `λ` | `μ=(2)`, `λ=(1,1)` | first partial sums `2 ≥ 1`, second `2 ≥ 2`: `Dominates (2) (1,1)` holds; README writes `(1,1) ⊴ (2)` | agrees with Conventions | none |
| Docstring: Brauer projection, `IsDefectGroup`, Murphy basis absent at the pin | search of the pinned Tau Ceti | no `IsDefectGroup`, no Brauer projection, no Murphy or cellular basis of the group algebra; no Cartan matrix either | true; incomplete for `C = Dᵀ D` | N01 |
| `brauerProjection_ne_zero_iff` (named in the changed docstring) | `n=2`, `p=2`, `κ=∅`, `Q=1` and `Q=𝔖₂` | `e=1`; coefficient at `1` nonzero on both centralizers; `Q` fixes `2` resp. `0 ≥ |κ| = 0` letters | both sides true | none |

The rows for the untouched statements stand as in the previous review, of `c52b91b`.

- Source locators checked against the text: 3 (okounkovvershik2005 Proposition 5.3 at line 854, Theorem 5.8 at line 923, Proposition 6.1 at line 989; content convention at line 842).
- Library declarations opened at the pin: `Nat.Partition.Dominates` (`TauCeti/Combinatorics/Enumerative/Partition/Dominance.lean`; no `Dominates` for partitions in the pinned Mathlib), `TauCeti.IsProjectiveCover` (`TauCeti/Algebra/Module/ProjectiveCover/Basic.lean`); searched and not found: `IsDefectGroup`, a Brauer projection, a Murphy basis, a Cartan matrix of an algebra.
- Cross-roadmap citations resolved: ModularSchurWeyl (on main, and it cites this roadmap's §§1.1–1.5 as its supplier, one direction only), TypeAHeckeAlgebras §§1.2, 1.4, 1.6 and TemperleyLieb §5.1 on main; neither states Graham–Lehrer Proposition 3.6.
- Dependency check: `depcheck: 48 roadmaps, 178 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates at the pins with 16 `sorry` warnings and nothing else. Only its module docstring changed, so the signature comparison and the one-tactic probe of the earlier reviews stand.
- Automatic checks: all passed on this head. No change outside the roadmap folder. The pull request's title and description agree with the head; the change touches nothing they state.

Overlap check: read ModularSchurWeyl, SchurWeyl, IntegralWeylModulesOfGeneralLinearGroups, TypeAHeckeAlgebras, TemperleyLieb; general cellular algebras are TemperleyLieb §5.1's and are cited through TypeAHeckeAlgebras, the composition-factor bound is stated by neither and is this roadmap's §1.5; ModularSchurWeyl consumes §§1.1–1.5 and owns nothing stated here. No open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only: 2 passages compared with 1 source (okounkovvershik2005 lines 838–864 and 921–993), none shared beyond standard names; largest share jameskerber1981, 7 of about 37 locators; contents not compared again (no layer added, removed or reordered), and that text could not be read.

Research link: §2.3's fixed-letter Brauer formula is the Puig–Marichal theorem that Chuang–Rouquier (2008) use in proving Broué's abelian defect group conjecture for symmetric groups; the two labellings are those of Kleshchev–Nakano (2001) and Kleshchev–Mathas–Ram (2012). Rests on chuangrouquier2008 lines 1574–1593, kmr2012 lines 105–107 and the README's Conventions.

## Not verifiable

- Graham–Lehrer, Proposition 3.6 (grahamlehrer1996, paywalled): the bound now stated as a target was checked on `𝔖₂` at `p = 2` and `𝔖₃` at `p = 3`, not against the text.
- Mathas, Example 2.15, the locator the supplier gives for the triangular action over every commutative ring: not in the sources cache.
- Kleshchev's modular branching rule, named in §1.5 without a reference: no text read.
- As in the previous reviews: james1978, james1976, jameskerber1981, murphy1983, Kleshchev–Nakano 2001, Hemmer–Nakano 2004 and Puig 1987 could not be read.

## Source issues

- none

## For the human reviewers

- **Not tested.** jameskerber1981 has the largest share of locators (7 of about 37) and james1978 underlies all of Layer 1; neither text nor table of contents was readable, so wording and arrangement were not compared against them.
- **Licence.** `TauCetiRoadmap/SymmetricGroupBlocks/README.md`, section "Existing formalizations", names three external formalisations (categorification-lean, SymmetricGroupRep, ZeroFree) and says to coordinate before integrating code; their licences and any relation to `Suggested.lean` were not examined.
