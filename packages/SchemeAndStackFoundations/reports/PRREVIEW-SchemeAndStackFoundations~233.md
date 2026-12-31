# Review of SchemeAndStackFoundations (pull request #9165 at 9d8259e)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 94 changed lines since `9fa96fc`. The change is the one new section §0.36 (idempotents of tensor products over a field and geometric connectedness) with its three Lean signatures; its three statements, its route, its four Checks, its Stacks locators and its library citations were checked and hold, and the file elaborates. Accepted with no finding; two small corrections (a section number that another open pull request also takes, and one stale number in the description), no format note, and nothing left for a human to decide.

## C01 — Another open pull request gives a different section the id 0.36

The citations of this section break for whichever pull request merges second. In `TauCetiRoadmap/SchemeAndStackFoundations/README.md` this pull request's §0.36 is "Idempotents of tensor products over a field and geometric connectedness" (line 2843); at the head of #4629 the same file has "0.36 G-rings under strict henselization" (its line 2844). The second to merge renumbers its addition and its citations, here those of `TauCetiRoadmap/ResolutionInPositiveCharacteristicPartVI/README.md` (for example lines 239, 296, 306 and 2008). No edit is needed now.

## C02 — The description still calls the new section §0.32 in one sentence

A reader looking for the three signatures under §0.32 finds a different section there. The description says "SchemeAndStackFoundations also gains the three signatures of its new §0.32 in `Suggested.lean`", while the head has them under `/-! ### §0.36 … -/` and §0.32 is "Flat monomorphisms induce isomorphisms of local rings"; a later paragraph of the same description already says §0.36. The sentence would be right as "the three signatures of its new §0.36".

## Previous findings

- The previous review (of `00fcf61`) had no finding. Its small correction on the shared section number is not repaired and cannot be before a merge: the number is now 0.36 and is shared with one open pull request instead of five (C01 above).

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §0.36(a) `separable_elements_subalgebra` | `K[x]/(x²)`; `K^ℕ`; `S = 0` | minpoly of `a+bx` is `(X−a)²` for `b≠0`, so `S_s = K`; in `K^ℕ`, `S_s` = finitely-valued sequences, closed under `+`, `·`; in `0`, minpoly `1` is separable, `E = ⊤` | subalgebra in each | none |
| §0.36(b) `idempotent_mem_separable_tensor` | `S = K^ℕ`, any `T`; `S = T = ℚ(i)` | idempotents of `K^ℕ ⊗ T` are sequences of idempotents in a finitely generated subalgebra of `T`, finitely many values, so in `S_s ⊗ T`; for `ℚ(i)`, `S_s = S` | holds | none |
| §0.36(c) `geometrically_connected_of_separably_closed` | `K[x]/(x²)`; `𝔽_p(t)(t^(1/p))`; `S = 0`; `T = 0`; `T = K×K` | `(a+bx)² = a²+2abx` forces `b=0`, `a∈{0,1}` over every `Ω`; `S⊗S = S[X]/((X−t^(1/p))^p)` local; `S=0` excluded by `Nontrivial S`; `T=0`: `0 = 1⊗0`; `T=K×K`: four idempotents each side | both directions of the iff and connectedness hold | none |
| Check 1 of §0.36 (`ℚ(i) ⊗ ℚ(i)`) | `e = (1⊗1 − i⊗i)/2` | `(i⊗i)² = 1⊗1`, so `e² = (2 − 2 i⊗i)/4 = e`; in the basis `1⊗1, i⊗1, 1⊗i, i⊗i`, `e` has a nonzero `i⊗i` coordinate, `1⊗t` has none | true, and separates `S_s = K` from `S_s ≠ K` | none |
| Route of (c), finite Galois step | `S` with `S_s = K`, `L/K` Galois | Galois-stable span `A = B ⊗ L`, `B = A^G` étale in `S`, so `B = K`, `A = L`, idempotents of a field `{0,1}` | route sound | none |
| Route of (c), general `Ω` | `R ⊆ Ω` finitely generated domain | images of `D(e)`, `D(1−e)` open nonempty in irreducible `Spec R`, meet in a closed point `m`; `e` nontrivial in `S ⊗ R/m`, `R/m` finite over `K` | reduces to the finite case | none |
| Route of (b) | finitely generated `S′` | étale subalgebras inject into `∏ Frac(S′/p_i)`; dimension bounded by the sum of `dim` of algebraic closures; `S′ = ∏ S′_i`, `K_i` separably closed in `S′_i` | (c) applies factorwise | none |

- Source locators checked against the text: 3 (Stacks 10.48.2 (037S), 10.48.3 (037T), 10.48.6 (037W), read at the tag page of Section 10.48 (05DV)); all three say what the section cites them for, and the consumer's README gives the same locators.
- Library declarations opened at the pins: Mathlib `PrimeSpectrum.isOpenMap_comap_algebraMap_tensorProduct_of_field` (`Mathlib/RingTheory/Spectrum/Prime/Chevalley.lean`), `AlgebraicGeometry.GeometricallyConnected` (`Mathlib/AlgebraicGeometry/Geometrically/Connected.lean`: connected, hence nonempty, fibres over every field point), `IsSeparable` (`Mathlib/FieldTheory/Separable.lean`: separability of the minimal polynomial, false for a non-integral element), `IsJacobsonRing`, `Algebra.Etale`, `IsGalois`, `IsIdempotentElem`; Tau Ceti `TauCeti.finiteDimensional_algebraicClosure` (`TauCeti/FieldTheory/AlgebraicClosure.lean`, for an essentially finite-type field extension) and `IsIdempotentElem.exists_isIdempotentElem_eq_tmul_one` (`TauCeti/RingTheory/Idempotents/Connected/ScalarExtension.lean`, algebraically closed base only, so no duplicate).
- Cross-roadmap citations: the new section cites no other roadmap, so there is no table of supplier citations; the 9 citations of §0.36 in ResolutionInPositiveCharacteristicPartVI resolve to it, and its supplier-contract entry states (a)–(c) as the section does.
- Supplier addition: §0.36 stands at the end of Layer 0, after §0.35 and before `### Examples`, with the next free id; no old line changed (94 insertions, 0 deletions); no list line added; no record line, no gap wording, no hidden text in the added lines.
- Automatic checks: all passed at this head, none set aside. Repeated here: `depcheck: 160 roadmaps, 1151 edges, 0 problem(s)`; `sections: 0 finding(s) against 9fa96fc40f19 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/SchemeAndStackFoundations/Suggested.lean` gave 69 `sorry` warnings and no other diagnostic; the three elaborated types keep every binder of the README statements (`Nontrivial S` included). Padding was decided by reading: none of the three follows from a pinned declaration in one step.
- Record and scope of the diff: no layer or item removed, no fingerprint change, `core = true` present, no change outside the six folders named as the pull request's own; the seeded sample falls in no changed passage.
- Filed text: none found.

Overlap check: read PurityForFlatCohomology, EtaleCohomologyFoundations, VirtualFundamentalClassPartII; nothing shared. GroupSchemesOverABase §4.7 (largest étale subalgebra of a finite-type scheme) is the neighbouring statement: finite type and schemes there, arbitrary algebras and idempotents of `S ⊗_K T` here; no object has two owners.

Source independence: changed passages only; 6 passages (three statements, the comparison Check, two docstrings) compared with 1 source, none shared; largest share stacks-project, 3 of 3 locators of the change; contents not compared, since no layer is added, removed or reordered.

Research link: the README supplies scheme and stack foundations for arithmetic roadmaps, de Jong's alterations (1996) among its headlines. The added §0.36 is the algebra of Stacks, Section 10.48 (geometrically connected algebras), and supplies ResolutionInPositiveCharacteristicPartVI §2.2. Rests on the README, the consumer's README and the Stacks section read.

Scope: mainstream mathematics — headlines include de Jong's alterations, Publ. Math. IHÉS 83 (1996) (venue from the README's Numdam link, as the previous review recorded); the added §0.36 is commutative algebra stated in Stacks, Algebra, Definition 10.48.3 and Lemmas 10.48.2, 10.48.6, read at stacks.math.columbia.edu; nothing rests on the author's own work.

## Filed text

Filed text: none found.

## Not verifiable

- none for the change; the untouched remainder of the roadmap was not reviewed again.

## Source issues

- none

## For the human reviewers

- none
