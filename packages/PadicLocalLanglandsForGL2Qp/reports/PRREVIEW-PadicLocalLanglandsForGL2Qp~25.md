# Review of PadicLocalLanglandsForGL2Qp (pull request #7831 at cf6e843)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `3f88161`. The one change to this folder is the *Needs:* line of §0.5, naming Mathlib `AlgebraicGeometry.AlgebraicCycle` and `Module.length` and Tau Ceti `TauCeti.AlgebraicGeometry.Chow.cyclesOfDimension`; all three exist at the pins and are the inputs §0.5 uses, the section check finds nothing held, and the fingerprint change of §0.5 is rightly recorded `editorial`. There is no finding. Two small corrections remain, both about untouched text and for a separate pull request, neither blocking; the previous review's remark on the description is repaired. Nothing is left for a human to decide.

## C01 — Untouched text: README §0.5, first paragraph (line 166): the grading it asks to extend to noetherian affine `A` is already in Tau Ceti

The paragraph says the dimension grading of SchemeAndStackFoundations §5.1 "is restricted there to schemes locally of finite type over a field" and asks to extend it to arbitrary noetherian affine `A` using `dim(A/𝔭)=d`. A reader takes the extension to be outstanding work, but the pin has it: `TauCeti.AlgebraicGeometry.Chow.cyclesOfDimension X k` is defined for every scheme `X`, and `TauCeti.AlgebraicGeometry.Chow.mem_pointsOfDimension_spec_iff` says, for every commutative ring `R`, that a prime `𝔭` is a point of dimension `d` of `Spec R` exactly when `ringKrullDim(R/𝔭)=d` (both in `TauCeti/AlgebraicGeometry/Chow/Basic.lean`). SchemeAndStackFoundations §5.1 on main itself says the graded cycles are Tau Ceti's "for any locally Noetherian scheme"; only its operations are limited.

The fix, in a separate pull request: keep the statement and name these two declarations on an `*In Tau Ceti:*` line in §0.5. The ambient-dimension convention under localization, which the Check with `k[[t]] ⊂ k((t))` tests, stays §0.5's own work, since the Tau Ceti grading is intrinsic.

## C02 — Untouched text: README, Scope and ownership (line 2378) still cites "LocalFieldsRamification, Layers 0–3" for inertia and tame ramification

The completed LocalFieldsRamification has Layers 0–2, and its table of former layer numbers covers former Layers 0–4, so "Layers 0–3" names neither numbering exactly. The *Needs:* line of §0.3 (line 133) gives the same input as Tau Ceti declarations (`TauCeti.inertiaTameCharacter`, `TauCeti.wildInertiaSubgroup` and others), so the README describes one input in two ways. The fix, in a separate pull request: in that sentence name what line 133 names, or drop "Layers 0–3". Carried from the two previous reviews; the text is unchanged.

## Previous findings

- The previous report (at `29d17d8`) had no finding. Its C01, that the description's line for this folder left out module length, is repaired: the description now reads "§0.5 needs only Mathlib's algebraic cycles and module length and Tau Ceti's cycles of dimension `d`." Its C02 and C03 lie in untouched text this change does not affect and are written again as C01 and C02.
- This folder is unchanged between `29d17d8` and this head; the commits since changed other folders and the fingerprint record.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §0.5 *Needs:* Tau Ceti `cyclesOfDimension` on `Spec A` as `Z_d(A)` | `A=k[[x,y]]/(xy)`, `d=1,0,−1` | `(x),(y)`: quotient `k[[y]]`, `k[[x]]`, dimension 1; `m`: 0; `d=−1`: `⊥` (`cyclesOfDimension_eq_bot_of_neg`) | gives the Check's one-cycle `[(x)]+[(y)]` | none |
| §0.5 coefficient `Module.length` | DVR `O`, `M=O/ϖⁿ`; `M=kᵐ` over a field; `M=0` | `n` at `m` (dimension 0); `(0)` has dimension 1, outside `Z_0`; `m`; `0` | agrees with the first and third Checks | none |
| finiteness of the `ℕ∞` coefficient | `𝔭` of dimension `d`, `dim Supp M≤d` | `𝔭` minimal in `Supp M`, so `M_𝔭` has finite length over `A_𝔭` | finite, as §0.5 needs | none |
| localization Check against the intrinsic Tau Ceti grading | `A=k[[t]]`, `B=k((t))` | `(0)` in `Spec B`: intrinsic dimension 0; in `Spec A`: `ringKrullDim(A/(0))=1` | ambient convention remains §0.5's own work | none |
| `exists_hilbertSamuel_polynomial` (statement §0.5 cites, unchanged) | `A=k[[x,y]]`, `M=A/(y)`, `I=(x)`; `M=0` | `M/I^(n+1)M=k[x]/x^(n+1)`, length `n+1`, `P=X+1`; `M=0`: `P=0` | hypotheses hold; `P` unique | none |
| fingerprint of 0.5, recorded `editorial` | text at `3f88161` and at head | diff +2/−0: the *Needs:* line and a blank line; statement unchanged | `editorial` correct | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.5 | Mathlib `AlgebraicGeometry.AlgebraicCycle` | yes, `Mathlib/AlgebraicGeometry/AlgebraicCycle/Basic.lean` | yes: locally finite coefficient functions on a scheme | the native carrier §0.5 reuses |
| 0.5 | Mathlib `Module.length` | yes, `Mathlib/RingTheory/Length.lean` | yes: `ℕ∞`-valued length | coefficient of the module cycle |
| 0.5 | Tau Ceti `TauCeti.AlgebraicGeometry.Chow.cyclesOfDimension` | yes, `TauCeti/AlgebraicGeometry/Chow/Basic.lean` | yes: a subgroup of `AlgebraicCycle X ℤ` for every scheme | see C01 |

The changed section cites no other roadmap on its *Needs:* line.

- Source locators checked: 0. The changed line cites no source, and no target of the seeded sample lies in changed or affected text.
- Library declarations opened at the pin: 5 (`AlgebraicGeometry.AlgebraicCycle`, `Module.length`, `TauCeti.AlgebraicGeometry.Chow.cyclesOfDimension`, `…mem_pointsOfDimension_spec_iff`, `…cyclesOfDimension_eq_bot_of_neg`).
- Cross-roadmap: SchemeAndStackFoundations §5.1 on main (carrier for any locally Noetherian scheme); nine roadmap folders on main cite PadicLocalLanglandsForGL2Qp §0.5, whose statement is unchanged. The citation-search lead `finiteLength_of_finitelyGenerated_admissible` is declared in `Suggested.lean`.
- README at the merge base against this head: 7 layers, none removed, retitled or added; no heading or Lean declaration removed or added.
- Automatic checks: all passed in the worker's run. My runs: `depcheck: 153 roadmaps, 793 edges, 0 problem(s)`; `sections: 0 finding(s) against 3f881611a266`; no change outside the folders the pull request owns and its record file.
- Elaboration of `Suggested.lean`: two `sorry` warnings (lines 108 and 147) and nothing else. `metadata.toml` has `topic = "math.NT"` and `core = true`.
- Pull request text: the sentence for this folder agrees with line 170; "thirteen sections are editorial; 9A.5 is strengthened" matches the fingerprint check (13 editorial, 1 strengthened); the description says it revises existing sections and removes none, as this folder's diff shows.
- Filed text: none found.

Downstream use: §5.10's cycle identity uses the cycle and Hilbert–Samuel inputs of §0.5, 4 clauses: cycle carrier → Mathlib `AlgebraicGeometry.AlgebraicCycle`; dimension grading → Tau Ceti `cyclesOfDimension`; coefficient → Mathlib `Module.length`; polynomial and specialization → §0.5's own targets (`exists_hilbertSamuel_polynomial`).

Overlap check: read CompletedCohomologyAndLocalGlobalCompatibility, PadicLocalLanglandsForGL2QpPartII, LocalGaloisDeformationRings, ModpRepresentationsOfGL2OverLocalFields and FiniteFlatGroupsAndIntegralPadicHodgeTheory; the one object the change touches (affine module cycles and Hilbert–Samuel multiplicity) is owned by §0.5 here, the first cites it, and the others do not state it. The other open pull request that changes this folder merges cleanly with this head.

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
