# Review of PadicLocalLanglandsForGL2Qp (pull request #7831 at 29d17d8)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `3f88161`. The one change to this folder is a new *Needs:* line for §0.5, which names Mathlib `AlgebraicGeometry.AlgebraicCycle` and `Module.length` and Tau Ceti `TauCeti.AlgebraicGeometry.Chow.cyclesOfDimension`. All three exist at the pins and are the inputs §0.5 uses, the section check now finds nothing held, and calling the fingerprint change `editorial` is right. There is no finding. There are three small corrections, none blocking: one is about the description's line for this folder, and two are about untouched text for a separate pull request (one carried from the previous review). Nothing is left for a human to decide.

## C01 — The description's line for this folder leaves out module length

The description says "§0.5 needs only the cycles of Mathlib and Tau Ceti." The added line (README line 170) also names Mathlib's `Module.length`, the coefficient of every module cycle. Accurate wording would be: "§0.5 needs only Mathlib's algebraic cycles and module length and Tau Ceti's cycles of dimension `d`."

## C02 — Untouched text: README §0.5, first paragraph (line 166): the grading it asks to extend to noetherian affine `A` is already in Tau Ceti

The paragraph says that the dimension grading of SchemeAndStackFoundations §5.1 "is restricted there to schemes locally of finite type over a field" and asks to extend it to arbitrary noetherian affine `A` using `dim(A/𝔭)=d`. A reader would take this extension to be outstanding work, but the pin already has it. `TauCeti.AlgebraicGeometry.Chow.cyclesOfDimension X k` is defined for every scheme `X`, with no finiteness hypothesis, as the cycles supported at points whose closure has dimension `k`. For every commutative ring `R`, `TauCeti.AlgebraicGeometry.Chow.mem_pointsOfDimension_spec_iff` says a prime `𝔭` is a point of dimension `d` of `Spec R` exactly when `ringKrullDim(R/𝔭)=d` (both in `TauCeti/AlgebraicGeometry/Chow/Basic.lean`). SchemeAndStackFoundations §5.1 on main limits only its own *operations* to schemes locally of finite type over a field; the carrier itself is not limited.

The fix, in a separate pull request: keep the statement, and name these two declarations on an `*In Tau Ceti:*` line in §0.5. The ambient-dimension convention under localization, which the Check with `k[[t]] ⊂ k((t))` tests, stays §0.5's own work, because the Tau Ceti grading is intrinsic. The *Needs:* line this pull request adds already names the first declaration.

## C03 — Untouched text: README, Scope and ownership (line 2378) still cites "LocalFieldsRamification, Layers 0–3" for inertia and tame ramification

The completed LocalFieldsRamification now has Layers 0–2. Its table of former layer numbers puts inertia, wild inertia and the tame character of the absolute Galois group under former Layer 4, not Layers 0–3. The *Needs:* line of §0.3 (line 133) gives the same input as five Tau Ceti declarations (`TauCeti.inertiaTameCharacter`, `TauCeti.wildInertiaSubgroup` and three others), so the README describes one input in two ways. The fix, in a separate pull request: in that sentence, name what line 133 names, or drop "Layers 0–3". This is carried from the previous review, and the text is unchanged.

## Previous findings

- The previous report (of pull request #6636 at `b8ec068`) had no finding. Its one small correction, the "Layers 0–3" pointer at line 2378, has not been fixed. It lies in untouched text this change does not affect and is written again as C03.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §0.5 *Needs:* Tau Ceti `cyclesOfDimension` (on `Spec A`) as `Z_d(A)` | `A=k[[x,y]]/(xy)`, `d=1,0,−1` | `(x),(y)`: `ringKrullDim` of quotient 1, so dimension 1; `m`: 0; `d=−1`: `⊥` (`cyclesOfDimension_eq_bot_of_neg`) | gives the Check's one-cycle `[(x)]+[(y)]` | none |
| §0.5 coefficient `Module.length` | DVR `O`, `M=O/ϖⁿ`; `M=kᵐ` over field `k`; `M=0` | `n` at `m` (`ringKrullDim(O/m)=0`); `(0)` has dimension 1, outside `Z_0`; `m`; `0` | agrees with Checks 1 and 3 | none |
| finiteness of the `ℕ∞` coefficient | `𝔭` of dimension `d`, `dim Supp M≤d` | `𝔭` minimal in `Supp M`, so `M_𝔭` has finite length over `A_𝔭` | coefficient finite, as §0.5 needs | none |
| localization Check against the intrinsic Tau Ceti grading | `A=k[[t]]`, `B=k((t))` | `(0)` in `Spec B`: height 0, intrinsic dimension 0; in `Spec A`: `ringKrullDim(A/(0))=1` | ambient convention remains §0.5's work, as stated | none |
| `exists_hilbertSamuel_polynomial` (cited statement of §0.5, unchanged) | `A=k[[x,y]]`, `M=A/(y)`, `I=(x)`; `M=0` | `M/IM=k`; lengths `n+1`, `P=X+1`; `M=0`: `P=0` | hypotheses hold; `P` unique | none |
| fingerprint of 0.5, recorded `editorial` | text at `3f88161` and at head | diff +2/−0: only the *Needs:* line and a blank line; statement unchanged | `editorial` correct | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.5 | Mathlib `AlgebraicGeometry.AlgebraicCycle` | yes, `Mathlib/AlgebraicGeometry/AlgebraicCycle/Basic.lean` | yes: locally finite coefficient functions on a scheme | the native carrier §0.5 reuses |
| 0.5 | Mathlib `Module.length` | yes, `Mathlib/RingTheory/Length.lean` | yes: `ℕ∞`-valued length | coefficient of the module cycle |
| 0.5 | Tau Ceti `TauCeti.AlgebraicGeometry.Chow.cyclesOfDimension` | yes, `TauCeti/AlgebraicGeometry/Chow/Basic.lean` | yes: defined on every scheme | the carrier of SchemeAndStackFoundations §5.1; see C02 |

- Source locators checked: 0. The changed line cites no source, and no target of the seeded sample lies in changed or affected text.
- Library declarations opened at the pin: 5 (`AlgebraicGeometry.AlgebraicCycle`, `Module.length`, `TauCeti.AlgebraicGeometry.Chow.cyclesOfDimension`, `…mem_pointsOfDimension_spec_iff`, `…cyclesOfDimension_eq_bot_of_neg`).
- Cross-roadmap: SchemeAndStackFoundations §5.1 on main (the carrier for any locally Noetherian scheme; only its operations are restricted); DeformationAndDerivedPatchingAlgebra and CompletedCohomologyAndLocalGlobalCompatibility cite §0.5 as owner. The citation-search lead `SmoothTorsion.finiteLength_of_finitelyGenerated_admissible` is declared in `Suggested.lean`.
- README at the merge base against this head: 7 layers, none removed, retitled or added; no heading or Lean declaration removed or added.
- Automatic checks: all passed in the worker's run. Dependency check: `depcheck: 79 roadmaps, 287 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 3f881611a266`. Supplier-gap check: no gap. My own run of the gate reported only that six other folders are changed, and the brief names those as the pull request's own.
- Elaboration of `Suggested.lean`: two `sorry` warnings (lines 108 and 147) and nothing else. `metadata.toml` has `topic = "math.NT"` and `core = true`.
- Pull request text: the title and the merge-order block agree with this head (no other open pull request changes this folder). "Twelve sections are editorial; 9A.5 is strengthened" matches the fingerprint check (12 editorial, 1 strengthened). C01 is the one sentence that does not match.
- Filed text: none found.

Downstream use: §5.10's cycle identity uses "the cycle and Hilbert–Samuel APIs of §0.5" (line 1830), 4 clauses: cycle carrier → Mathlib `AlgebraicGeometry.AlgebraicCycle`; dimension grading → Tau Ceti `cyclesOfDimension`; coefficient → Mathlib `Module.length`; polynomial and specialization → §0.5's own targets (`exists_hilbertSamuel_polynomial`).

Overlap check: read CompletedCohomologyAndLocalGlobalCompatibility, LocalGaloisDeformationRings, PadicLocalLanglandsForGL2QpPartII, FiniteFlatGroupsAndIntegralPadicHodgeTheory and PadicHodgeTheory. The one object the change touches (affine module cycles and Hilbert–Samuel multiplicity) is owned by §0.5 here; CompletedCohomologyAndLocalGlobalCompatibility and DeformationAndDerivedPatchingAlgebra cite it, and the others do not state it.

Source independence: changed passages only; 0 passages compared with 0 sources (the changed line is a list of library names and cites no source), none shared; the arrangement was not compared, since the diff adds, removes and reorders no layer.

Research link: the roadmap plans the p-adic local Langlands correspondence for `GL₂(ℚ_p)` (Colmez 2010; Paškūnas 2013; Colmez–Dospinescu–Paškūnas 2014) and its use for the Breuil–Mézard conjecture (Paškūnas 2015; Kisin 2009). §0.5 supplies the cycle and multiplicity inputs. This rests on the README's statement of purpose and its references.

Scope: mainstream mathematics — the change adds no section, target or source. The headline targets are stated in Paškūnas, Publ. Math. IHÉS 118 (2013), 1–191, and Paškūnas, Duke Math. J. 164 (2015), both checked on Crossref by DOI; Colmez, Astérisque 330 (2010), as the README gives it.

## Not verifiable

- The description's count of held sections ("Nine sections … eight now state what their own text uses") is an output of the goal tooling over all seven folders and cannot be read from this folder's change.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- none
