# Review of ComplexComparisonPartII (pull request #8696 at 9e0aa05)
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 43 lines changed since `1d61539`. The one blocking finding of the previous review is repaired: `Suggested.lean` now states Grauert's direct image theorem of §C1.10 on the pinned analytic-space and module-sheaf carriers, at the README's generality, with four real-bodied helpers, and the file elaborates with `sorry` as its only warning. There is one small correction (the module docstring still calls `ComplexAnalyticSpace` a missing carrier and does not list the new statement) and no format note; nothing is left for a human to decide beyond the final approval.

## Deferred findings

- D01 — stands
- D02 — stands

## C01 — The module docstring of Suggested.lean still says the pins have no complex analytic spaces, and does not list the Grauert statement

A reader of the docstring is told that the file states only the Montel, Schwartz, Poincaré-lemma, sheaf–singular and `L²` theorems, and that for Layer C-1 "`HolomorphicStructureSheaf`, `ComplexAnalyticSpace`, … are themselves the missing carriers" (the first bullet of the list of targets "absent from the pins", line 46 onward), with the pins having only "the reduced holomorphic structure sheaf of a complex manifold". The file now contradicts both: it imports `TauCeti.Geometry.ComplexAnalyticSpace.Basic` (line 6) and states `grauertDirectImage` (line 414) on `TauCeti.ComplexAnalyticSpace`, whose local models are the nonreduced spaces `(V(J), O_U/J)` for finitely generated ideals `J`. The C0 bullet likewise says the coherent modules "on those analytic spaces" are missing, while the new statement expresses coherence by `SheafOfModules.IsFinitePresentation` over `analyticRing X`.

The smallest change: add C1.10 to the paragraph listing the statements on the pinned carriers (Grauert's theorem, with its four helpers), and in the C-1 bullet say that the pinned Tau Ceti has `TauCeti.ComplexAnalyticSpace` and that what is missing is the analytification functors and the remaining C-1 constructions; in the C0 bullet, that finite-presentation module sheaves over it exist and the missing objects are the coherent operations and analytification of modules.

## Previous findings

- R01 — repaired: `Suggested.lean` lines 386–419 add `analyticRing`, `analyticPushforward`, `analyticPushforward_additive`, `analyticHigherDirectImage` and `theorem grauertDirectImage`, with both `T2Space` hypotheses, compact inverse images, `[F.IsFinitePresentation]` and `(q : ℕ)`; §C1.10 names them.
- C01 — not repaired: deferred (D02)

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| `grauertDirectImage` (C1.10) | identity of the dual-number point; empty `X`; `P¹ → pt`, `F = O(−2)` | identity: `R⁰ = F`, `R^q = 0` for `q ≥ 1`; empty: zero module, presented by zero generators; `P¹`: `h⁰ = 0`, `h¹ = 1`, cokernel of `0 → O_pt` | conclusion holds in each | none |
| `grauertDirectImage`, hypotheses | `j : ℂ^× → ℂ`; doubled `P¹ → pt` | preimage of closed unit disc is punctured disc, not compact: `hf` fails; doubled `P¹` fails `T2Space X`; both have non-coherent images | counterexamples excluded by stated hypotheses | none |
| `grauertDirectImage`, README against Lean | elaborated type with universes shown | one level throughout: `ComplexAnalyticSpace.{u}`, `SheafOfModules.{u,u,u,u}`, `IsFinitePresentation.{u,u,u}` on hypothesis and conclusion; every `q : ℕ`; nilpotents admitted by the carrier | same generality as §C1.10 | none |
| `grauertDirectImage`, one-tactic probe | `infer_instance`; `simp [analyticHigherDirectImage]` | instance synthesis fails; `simp` leaves `((analyticPushforward f).rightDerived q).obj F` finitely presented | not padding | none |
| `analyticRing` | carrier `X.obj.left` of a full-subcategory object over `Spec ℂ` | elaborated type `Sheaf (Opens.grothendieckTopology X) RingCat`; body is `ringCatSheaf` of the structure sheaf, the form §C0.1 names | intended object | none |
| `analyticPushforward` | `f = id`; `z ↦ w = z²` | identity: ring map `O → id_*O` is the identity, functor identity on sections; square map: `f_*O` sections `g(w) + z h(w)`, `O_Y` acts through `f.c`, rank 2 | target module structure forced by type | none |
| `analyticPushforward_additive` | sum of two morphisms `a, b` | sections of `f_*(a + b)` over `W` are `(a + b)` over `f⁻¹W`, equal to `f_*a + f_*b`; proof `rfl` elaborates; Mathlib has no such sheaf-level instance | needed for `rightDerived`, not a duplicate | none |
| `analyticHigherDirectImage` | `q = 0`; `Y` a point | `q = 0`: `f_*` left exact, `R⁰ ≅ f_*`; point: `R^q` is `H^q(X, F)`; same form as SchemeAndStackFoundations §2.1 (`pf.rightDerived i`) | agrees with the README's `R^q f_*` | none |
| §C1.10, added paragraph | each of its five names against the Lean file | all five declared at lines 387, 392, 399, 405, 414; each clause (structure sheaf in `RingCat`, pushforward along structure-sheaf map, degree-`q` right derived functor) matches the body | true | none |

The rows for the untouched statements stand as in the previous review, of `1d61539`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| C1.10 | SchemeAndStackFoundations §2.1 | yes, main | yes | defines `Sheaf.higherDirectImage pf i` as `pf.rightDerived i` and gives `higherDirectImage_iso_sheafify`, the sheafification of `V ↦ H^i(u(V), F)` |

- Sources: one locator re-read for the changed passage: Shen–Yu Theorem 0.1 (`shen-yu-grauert` lines 65–72), complex analytic spaces, proper holomorphic map, coherent module, every `p ≥ 0`. The seeded sample falls in untouched text and was not resampled.
- Library declarations opened: 6. Mathlib `SheafOfModules.IsFinitePresentation` (Algebra/Category/ModuleCat/Sheaf/Quasicoherent.lean), `SheafOfModules.pushforward` (Algebra/Category/ModuleCat/Sheaf/PushforwardContinuous.lean); Tau Ceti `IsComplexAnalyticSpace`, `ComplexAnalyticSpace` (Geometry/ComplexAnalyticSpace/Basic.lean), `SheafOfModules.ringCatSheaf` (Algebra/Category/ModuleCat/Sheaf/Defs.lean), `PresheafOfModules.additive_pushforward` (Algebra/Category/ModuleCat/Presheaf/Pushforward.lean, presheaf level only).
- Automatic checks: all passed at this head, including the targeted build and the supplier-gap check. Dependency check, run again: `depcheck: 159 roadmaps, 834 edges, 0 problem(s)`. Section check, run again: `sections: 0 finding(s) against 15e52f010100 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` on `Suggested.lean` succeeded with eleven `declaration uses sorry` warnings and nothing else. `#check @grauertDirectImage` with universes shown was compared with §C1.10; no binder lost.
- Record: the change since `1d61539` is 43 insertions and no deletion; no layer or section added, removed or renumbered; no fingerprint transition. Nothing changed outside the two roadmap folders of the pull request. `metadata.toml` has `core = true`.
- Pull request text: the description states the Grauert Lean statement, its real-bodied helpers and the retained hypotheses; no sentence contradicts this head.
- Overlaps: #9035 adds a §C-1.6 too (D02); #3027 and #6810 as in the previous review; no cited id dropped.
- Filed text: none found.

Overlap check: read SingularHermitianMetricsAndL2Methods, ComplexKahlerGeometry, RealAnalyticGeometry; nothing shared by the changed passages. C1.10 owns the analytic coherence theorem above SchemeAndStackFoundations §2.1's generic derived direct image, as in the previous review.

Source independence: changed passages only; two passages (the added README paragraph and the docstring of `grauertDirectImage`) compared with one source, Shen–Yu's introduction, none shared. No layer was added, removed or reordered, so the arrangement was not compared again.

Research link: The README connects GAGA, de Rham–Betti and Artin comparison to LefschetzPencilsAndVanishingCycles and MotivesAndAlgebraicCycles. The additions provide vector-field Lie algebras used in Kusakabe's Oka theorem, and resolution and Grauert coherence used for geometric genera of surface singularities; Kus24 Theorem 1.2, PP16 §3.4, Definition 3.31, and SY25 Theorem 0.1.

Scope: mainstream mathematics — Grauert's theorem (Publ. Math. IHÉS 5, 1960; Springer Grundlehren 265, 1984) and Hironaka's resolution (Ann. of Math. 79, 1964), venues from Shen–Yu's and Popescu-Pampu's bibliographies; Popescu-Pampu, Winter Braids Lect. Notes 3 (2016), from its cover; no cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- Grauert–Remmert, Chapter 10: settled as uncertified; its text was not read. Shen–Yu Theorem 0.1 was read directly.

## Source issues

- none

## For the human reviewers

- none
