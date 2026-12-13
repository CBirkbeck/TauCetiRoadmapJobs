# Review of QuasiHopfAlgebrasAndTwists (pull request #5372 at 4b40180)

**Verdict:** accepted

**Summary.** An incremental re-review of the 65 lines changed since `82d99be`: the previous review had no finding, and its small corrections C01–C05 and format note N02 are repaired without a new problem. The new statements were checked at the pins: `FDRep.char_orthonormal` has the hypotheses 4.3 gives it and is row orthogonality only, the same-universe restriction of `groupCohomology.natCard_nsmul_eq_zero` is as 4.4 says (direct use on a higher-universe group fails, use on `Fin n` elaborates), and PivotalSpherical §§8.2–8.3 state what 4.3 now cites. Accepted with no finding and one format note; the questions left to the human reviewers are those of the previous review.

## N01 — "actual" and "retain" still describe the editing rather than the mathematics

"native" and "adapter" are gone from the README, but "actual" still occurs 23 times ("the actual twist", "this actual centre category", "actual cochain change") and "retain" several times ("Row orthogonality is retained", 4.3); the title of the module docstring of `Suggested.lean` still reads "explicit native tensor carriers". In most places the word can simply be dropped.

## Previous findings

The previous report (of `82d99be`) had no finding; its other remarks, for the record:

- C01 — repaired: the description now opens "Revises the roadmap on main without removing a layer or declaration: rewrites the one-sided-rigidity argument in 1.2, adds … 4.3 and … 4.4", and names the two new suppliers.
- C02 — repaired: the summary says "Section 4.3 constructs the modular S/T pair … §4.4 proves finiteness of pairs (G,[α])"; the docstring says "Both require the double and its simple modules constructed later".
- C03 — repaired: 4.3 reads "Consume `FDRep.char_orthonormal` from `Mathlib/RepresentationTheory/Character.lean` … It supplies row orthogonality, not the projective column relation. This section proves the phase-preserving projective column formula".
- C04 — repaired: the needs line of 4.3 cites "PivotalSpherical §§8.1–8.3", and the supplier paragraph says "Sections 8.2–8.3 supply the canonical pivotal components and their spherical traces".
- C05 — repaired: "The congruence/Galois conclusion of §4.3 assumes [DLN] Theorem II itself; finite-order matrices and finite image do not establish that theorem."
- C06 — unchanged, nothing was asked: 2.2, 2.3 and the supplier contracts cite NonsymmetricTannakaReconstruction §4.2, an open pull request the description lists as a dependency (under the human reviewers below).
- N01 — partly repaired: "native" and "adapter" replaced; "actual" and "retain" remain (N01 above).
- N02 — repaired: "For a finite G in any universe, first transport its group structure and cochains along an equivalence G≃Fin n … The declaration has k and G in the same universe; ℤ and Fin n meet that condition."

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 4.3 consumption of `FDRep.char_orthonormal` | declaration at the pin; `C₃`, `χ(g)=ζ₃` | binders `[IsAlgClosed k] [Fintype G] [Invertible (Nat.card G : k)]`, simples `V W`; `(1/3)(1+1+1)=1`, `(1/3)(1+ζ+ζ²)=0`; `χ(g⁻¹)=ζ⁻¹=conj ζ` | hypotheses and "row only" as README says |
| 4.4 transport to `Fin n` before `natCard_nsmul_eq_zero` | elaborated type; `ℤ` with a group on `Fin n`; `ℤ` with `G : Type (u+1)`; `n=1` | type `{k G : Type u} {A : Rep.{u,u,u} k G}`; `Fin n` case elaborates; higher universe: type mismatch `Rep.{_,0,u+1}`; `n=1`: `1•x=0`, `H³=0` | as README says |
| 4.3 canonical spherical structure from PivotalSpherical §§8.2–8.3 | `χ=1`; `C₂` sign character | `j_g=ω(g,g⁻¹,g)`; left and right dimension of `δ_g`: `χ(g)⁻¹=1`, `χ(g)=1`; sign character: `−1`, `−1`, `χ²=1` spherical | supplier states what is used |
| Layer 4 dependency sentence on [DLN] Theorem II | finite image versus congruence kernel | Theorem II(i) gives level `n=ord t`; a finite-index subgroup of `SL₂(ℤ)` need not contain any `Γ(n)` | sentence true |
| Summary and docstring sentences on 4.3, 4.4 | against 4.3, 4.4 | 4.4: finiteness for `r_α≤R`, `R≥1`, up to group isomorphism and `U(1)`-cohomology; carriers `D^ω(G)` and its simples absent from the pins | agree |

The rows for the untouched statements stand as in the previous review, of `82d99be`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | FiniteTensorAndExactModuleCategories §0.1 | on main | yes: finite algebra models and projective covers; used here only after extension to the algebraic closure, descent proved in 1.2 itself | citation unchanged in a changed section |
| 4.2 | HopfBraidingAndDoubles §§1.2, 3.1–3.2 | on main | yes: R-matrix recovered from the braiding, the coordinate double and `Rep_fd(D(H)) ≃ Z(Rep_fd(H))`, compared at `ω=1` | unchanged citation |
| 4.3 | InductionRestriction §§7.2–7.4 | on main | yes: projective representations, twisted group algebra, extension of a factor set | unchanged citation |
| 4.3 | PivotalSpherical §§8.1–8.3 | on main | yes: `VecTwisted`, canonical components `j_g=ω(g,g⁻¹,g)`, both dimensions of `δ_g` equal 1 | §§8.2–8.3 new in this change |
| 4.3 | BraidedFusionAndModularData §§2.3, 3.1 | on main | yes: modular centre, Gauss sums | unchanged citation |
| 4.3 | HopfBraidingAndDoubles §§1.1, 2.2 | on main | yes: R-matrix API, ribbon dictionary | unchanged citation |
| 4.4 | CohomologyOfGroups §6.1 | on main | yes: normalized cochains | unchanged citation |
| 4.4 | HopfBraidingAndDoubles §§3.1–3.2 | on main | yes: the ordinary double, compared at `α=1` | unchanged citation |

- Source locators checked against the text: none new (the change adds or alters no source locator; the seeded sample falls in no changed locator).
- Library declarations opened at the pin: `FDRep.char_orthonormal` and `Representation.char_orthonormal` (`Mathlib/RepresentationTheory/Character.lean`); `groupCohomology.natCard_nsmul_eq_zero` (`TauCeti/RepresentationTheory/Homological/GroupCohomology/Corestriction.lean`), with a three-statement elaboration probe.
- Cross-roadmap citations resolved: the 8 rows above, all on main.
- Record: no layer, heading or item removed against the merge base; `Suggested.lean` changes its module docstring only (6 declarations, elaborated types unchanged, none lost a binder); nothing changed outside the folder.
- Automatic checks: all passed (a note on `import Mathlib`, not a remark). Dependency check: `depcheck: 36 roadmaps, 149 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates, `sorry` the only warning (lines 77 and 86).
- Pull request text: title and description read against this head and the change against `main`; no sentence contradicted, no change left unstated.

Overlap check: read HopfBraidingAndDoubles (main and its open revision), TensorFibreFunctorsAndReconstruction, GenericQuantumGroupTensorCategories; nothing shared on main. The open revision of HopfBraidingAndDoubles states the class-equation bound for the untwisted double; 4.4 here owns the twisted family, of which that is the case `α=1` (left to the human reviewers). Another open pull request touches this folder's metadata and merges cleanly with this one.

Source independence: changed passages only; 6 changed passages (the summary sentence, 1.2, the character paragraph of 4.3, the transport paragraph of 4.4, the Layer 4 dependency paragraph, the docstring) compared with 2 sources ([CGR] §5.2, [DLN] Theorem II), none shared; largest share [EGNO], 19 of 66 citations; arrangement not compared (no layer added, removed or reordered). [Kassel] could not be read.

Research link: Drinfeld's quasi-Hopf algebras and gauge twists as in Etingof–Gelaki–Nikshych–Ostrik (2015) and Kassel (1995); the twisted double of Dijkgraaf–Pasquier–Roche (1990), its modular data in Coste–Gannon–Ruelle (2000), and the congruence property of Dong–Lin–Ng (2015); consumed by TensorFibreFunctorsAndReconstruction. Rests on the README's sources and the five texts read.

## Not verifiable

- [Kassel] Chapter XV locators (untouched text): the book is behind the publisher's paywall; no legal copy found.
- [DLN] printed pp. 2124 and 2128 (untouched text): only the arXiv version was read, whose pages are numbered from 1.
- The description's statement that the hosted build passed: not opened; the local elaboration passes.

## Source issues

- none

## For the human reviewers

- Not tested: [Kassel] Chapter XV (15 of 66 citations, the source lines of 2.1, 2.2, 3.2 and 4.2) could not be read; its numbers, pages and wording were not compared.
- Scope: 4.3 states its congruence and Galois conclusion conditional on [DLN] Theorem II, which no roadmap on `main` plans (`README.md` lines 486–492). Whether a roadmap should own that theorem is a planning decision.
- Scope: 4.4 and an open revision of HopfBraidingAndDoubles both prove the class-equation bound, here for all `α` with `Q=⌊(R+1)/2⌋`, there for `α=1`. Which keeps it after both merge is yours to decide.
- Scope: `README.md` 2.2, 2.3 name NonsymmetricTannakaReconstruction, an open pull request listed in the description as a dependency. Whether this revision waits for it is a merge-order decision.
- Scope: 4.4 describes a bounded family with a rank filter and disclaims a runtime claim (`README.md` lines 557–578). Whether this is mathematical background or a computational procedure is yours to judge.
