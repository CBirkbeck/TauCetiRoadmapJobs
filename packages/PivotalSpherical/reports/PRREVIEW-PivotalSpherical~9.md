# Review of PivotalSpherical (pull request #4733 at 9faea79)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 274 changed lines since `47d46b1`. The rewritten 6.5–6.9, the two new Tau Ceti supplier bullets and the new supplier subsection were read against EGNO, ENO04 and ENO at their locators, against the pinned libraries and against the roadmaps they cite; the mathematics of the new statements is sound and every item of the README on `main` is kept under its id. One finding blocks: 6.9 now takes PresentationsOfMonoidalCategories as a supplier although that roadmap is built on this one, and the stated theorem does not need the transport that brings it in. There are six small corrections and two format notes, none blocking, and nothing is left for a human to decide.

## R01 (P2) — 6.9 now takes PresentationsOfMonoidalCategories as a supplier, although that roadmap is built on this one, and the nonvanishing theorem does not need it

With this change each of the two roadmaps is a supplier of the other, so neither can be completed before the other and the README contradicts itself: its Scope section still calls PresentationsOfMonoidalCategories "a consumer of Layers 2, 3 and 8", while the new subsection "From presentations of monoidal categories" and the *Needs:* line of 6.9 consume its §§0.2, 1.1–1.3, 2.2–2.4 and 5.1–5.3. On `main`, `TauCetiRoadmap/PresentationsOfMonoidalCategories/README.md` says it "builds on" this roadmap, its 2.1 reads "*Needs:* 1.1; PivotalSpherical 3.3", its 3.4 needs PivotalSpherical 8.1, and it has a section "From PivotalSpherical, as targets"; its 2.2–2.4, which 6.9 now cites, need its 2.1. The chain 3.3 → Presentations 2.1–2.4 → 6.9 is acyclic section by section, but the two roadmaps cite each other.

The transport is not needed for anything 6.9 states. `TauCeti.SplitK0.ringHom_apply_dual` (`TauCeti/CategoryTheory/Semisimple/Character.lean`) is stated for a category over any algebraically closed `k` and any ring homomorphism from its Grothendieck ring to `ℝ` or `ℂ`, and `TauCeti.globalDim_ne_zero` (`TauCeti/CategoryTheory/Monoidal/Pivotal/Character.lean`) for a pivotal fusion category over any algebraically closed field of characteristic zero, not only over `ℂ`. Applied to `Pivotalization C` over `k` itself: its dimension character `d` takes values that are eigenvalues of integer matrices, so `σ ∘ d` is a ring homomorphism to `ℂ` and `σ(|X|²) = σ(d(X)) · conj σ(d(X)) ≥ 0`, positive by 6.1; the forgetful comparison and the factor two of 6.8 give every claim of 6.9 for `C`. No category is base-changed and no finitely generated subfield appears. This is the route the README on `main` named.

The smallest change: in 6.9, replace the paragraphs "The complex-field argument" and "Algebraicity and characteristic-zero transport" by this argument over `k`, and remove the PresentationsOfMonoidalCategories items from its *Needs:* line and the subsection "From presentations of monoidal categories". If the descent of a fusion category to a finitely generated subfield is wanted as a result in its own right, it belongs in a roadmap that consumes both (OcneanuRigidity 8.6, "Fields of definition", already states fields of definition through the model). The "Dependencies" line of Layer 6 (line 508) should then list what 6.9 still uses.

## C01 — The two new Tau Ceti supplier bullets, and one name in 6.9, cite declarations that the pinned Tau Ceti does not contain

The supplier section opens "Each item is implemented at the pin", and 6.8 says "Reuse the existing two-lift result", so a reader working at the pin looks for these files and finds nothing. At the pinned commit `2fd255d` there is no `TauCeti/CategoryTheory/Linear/DeligneProduct/` directory, no `TauCeti/CategoryTheory/Monoidal/Pivotal/Pivotalization.lean`, and no declaration `isFiniteSemisimpleCategory_of_normGlobalDim_ne_zero` (cited in the Consumer paragraph of 6.9, line 461). All three exist on Tau Ceti's main branch, with the names the bullets give, in files added after the pin; the module docstring of `Suggested.lean` still, correctly for this pin, lists the Deligne product and the pivotalization as carriers that do not exist.

Either say that these are in Tau Ceti after the pinned commit (and keep the opening sentence for the items that are at the pin), or hold the two bullets until the pin moves. Items 6.4 and 6.8 keep their statements either way.

## C02 — Three names announced as "Lean headline" are declared nowhere

The new text of 6.5 and 6.6 ends "Lean headline: `canonicalAlgebra`", "Lean headline: `hopfBimoduleComparison`" and "Lean headline: `canonicalAlgebraUnimodular`" (lines 269, 298, 314). `Suggested.lean` declares none of them, and its docstring says that 6.4–6.8 are not stated because their carriers are constructions. A reader who searches for the three names finds nothing. Say that they are proposed names, in prose, or drop the three sentences.

## C03 — The 6.5 example still writes `⊙` for the action, which the new 6.5 reserves for kernel composition

The rewritten 6.5 fixes `⋅` for the action of `C ⊠ Cᴹᵒᵖ` on `C` and `⊙` for the kernel-composition product, and insists that they be kept apart. The untouched example (line 489) reads "`(g ⊠ h) ⊙ 𝟙 = gh`", which in the new notation is a product in `C ⊠ Cᴹᵒᵖ` and not an object of `C`. It should read `(g ⊠ h) ⋅ 𝟙 = gh`.

## C04 — "Finite-field descent" names the wrong thing

The *Needs:* line of 6.9 (line 470) and the new supplier subsection (line 848) speak of "finite-field descent". The text of 6.9 descends to "a finitely generated subfield `K ⊆ k`" of a field of characteristic zero; no finite field occurs. Write "descent to a finitely generated subfield". (If R01 is repaired by removing the transport, the phrase goes with it.)

## C05 — The description does not say that the change adds a supplier roadmap and a heading

The description says that characteristic-zero transport "names the existing F-symbol extraction, reconstruction and base-change contracts" and that the "existing general pivotalization and split Deligne-product APIs are recorded as suppliers". A reader must be told that the README gains a supplier it did not have, PresentationsOfMonoidalCategories §§0.2, 1.1–1.3, 2.2–2.4 and 5.1–5.3, under a new heading "From presentations of monoidal categories", and that the pivotalization and Deligne-product files are in Tau Ceti after the pinned commit, not at it (C01). The description also repeats "finite-field descent" (C04).

## C06 — Four open pull requests change the same line of 6.7, and no order is stated

Pull requests #4355, #4396, #4628 and #4629 each replace the line "*Needs:* 6.1, 6.6; Layer 0." of 6.7 by "*Needs:* 6.1, 6.6; Tau Ceti's duals and double duals.", and the last line of Layer 8's Dependencies. This pull request rewrites the same *Needs:* line of 6.7 ("Layer 0 for dual cancellation"), so the heads conflict. Say in the description which merges first; whichever is second is rebased, and the new 6.7 line then names Tau Ceti's duals and double duals as those pull requests do.

## N01 — Library names in the new bullets lack their namespaces

`simpleClassesEquiv` is `TauCeti.DeligneProduct.simpleClassesEquiv`; `Pivotalization.squaredNorm_hom`, `Pivotalization.squaredNorm_iso` and `Pivotalization.exists_two_lifts_of_bijective` are under `TauCeti.`; `isFiniteSemisimpleCategory_of_normGlobalDim_ne_zero` is under `CategoryTheory.Center.`.

## N02 — The References list does not carry the locators the new text cites

EGNO Theorem 7.10.1, Corollary 7.21.8, Remark 7.21.11 and Theorem 7.21.12, and ENO04 Remark 2.2, Proposition 2.3, diagram (8) (which is in Remark 2.4) and Remark 7.5 are cited in 6.5–6.9 and absent from `## References`; the printed pages that the `main` text gave for EGNO and ENO in 6.5–6.9 were dropped.

## Verified sound

| Statement | Instances | One side | Other side | Result | Change |
|---|---|---|---|---|---|
| 6.5 representing isomorphism `Hom_B(X ⊠ Y, A) ≃ Hom_C(X ⊗ Y, 𝟙)`, `A = ⨁ S ⊠ ᘁS` | `Vec(C₃)`, `X = g`, `Y = h`; general, via Mathlib `tensorRightHomEquiv`, `tensorLeftHomEquiv` | `dim Hom(g ⊠ h, ⨁ x ⊠ x⁻¹) = [h = g⁻¹]`; general `⨁ Hom(X,S) ⊗ Hom(Y, ᘁS)` | `dim Hom(gh, 𝟙) = [gh = 1]`; general `Hom(X, Yᘁ) = ⨁ Hom(X,S) ⊗ Hom(S, Yᘁ)` | Equal; left dual `ᘁS` is the right one (EGNO (7.32), `egno` line 7530) | None |
| 6.5 kernel functor `Z ↦ Hom(ᘁZ, Y) ⊗ X` and unit `A` of `⊙` | `Vec(C₂)`: `A = e⊠e ⊕ g⊠g`; `Fₗ(g) = g⊠e ⊕ e⊠g` | `A`: `Z ↦ ⨁ Hom(S, Z) ⊗ S = Z`; `Fₗ(g)`: `e ↦ g`, `g ↦ e` | Identity functor; `g ⊗ −`: `e ↦ g`, `g ↦ e` | `A` is the unit; `Fₗ(V)` is `V ⊗ −` (ENO04 Remark 2.2, Proposition 2.3(a), `eno04` lines 132–165) | None |
| 6.5 reconstruction hypotheses | EGNO Theorem 7.10.1 (i), (ii) | README: internal Hom from `𝟙` right exact; every `Z` a quotient of `T ⋅ 𝟙` | Source: `Hom(M, −)` right exact; a surjection `X ⊗ M → N` (`egno` lines 7559–7569) | Same two hypotheses; `(Z ⊠ 𝟙) ⋅ 𝟙 ≅ Z` gives (ii) | None |
| 6.6 torsor of right-module isomorphisms `A ≅ Aᘁ` under `kˣ` | `C = Vec`; `Vec(C₂)` | `Vec`: `A = 𝟙 ⊠ 𝟙`, module automorphisms `kˣ`. `Vec(C₂)`: `End_H(A) = End_C(𝟙) = k` | `Vec(C₂)`: automorphisms of the underlying object `e⊠e ⊕ g⊠g` are `(kˣ)²` | Torsor under `kˣ` for modules; objects alone give `(kˣ)²`, as the text warns (EGNO (7.66), `egno` lines 8887–8889) | None |
| 6.7 trace characterization | `L = 𝟙` in `Vec`, `a = c`; `Vec(C₃)`, pivotal character `ζ₃`, `a = ζ₃` on `δ_g`; rescaling `a ↦ c a` | `c · e_𝟙`; `ζ₃ · e_g`; left side scales by `c` | `c⁻¹ · c² = c`; `ζ₃⁻¹ · ζ₃² = ζ₃`; right side scales by `c⁻¹ c² = c` | `e = 1` in both; `j ≫ jᘁᘁ = ζ₃² ≠ 1` is excluded; homogeneous in `a` | None |
| 6.7 spherical case `radfordIso.hom = j ≫ jᘁᘁ` | `a = j_L`, `L` simple | `Tr(j_L) · e_L` | `Tr((j_L⁻¹)ᘁ) · j ≫ jᘁᘁ`; the two traces are the two dimensions, equal and nonzero | Follows; fails for `ζ₃` (dimensions `ζ₃`, `ζ₃⁻¹`) | None |
| 6.8 two lifts and `normGlobalDim (Pivotalization C) = 2 · normGlobalDim C` | `Vec` over `ℂ`; `Vec(C₂)`; characteristic `2` | Lifts `(𝟙, ±1)`, squared norms `1 + 1 = 2`; `Vec(C₂)`: four classes, `4` | `2 · 1`; `2 · 2` | Equal (EGNO Remark 7.21.11, `egno` line 9029); in characteristic `2`, `f = −f`, one lift: hypothesis needed | None |
| 6.8 sphericity from 6.7 | `(S, f)` with `f ≫ fᘁᘁ = e_S` | `Tr(f) · e_S` | `Tr((f⁻¹)ᘁ) · e_S` | `Tr(f) = Tr((f⁻¹)ᘁ)`: left and right dimension agree (ENO04 Corollary 7.6, `eno04` line 505) | None |
| 6.9 nonvanishing and `σ(normGlobalDim C) ≥ 1` | Fibonacci and its conjugate Yang–Lee over `ℂ`; `Vec(C₂)` in characteristic `2` | `1 + φ² ≈ 3.618`; `1 + φ⁻² ≈ 1.382`; pivotalization `2 · 1.382 = 2.764` | Bound `1`; characteristic `2`: `1 + 1 = 0` | Both conjugates `≥ 1`, each squared norm positive; characteristic zero needed (ENO Theorem 2.3, `eno` line 182; EGNO 7.21.12, `egno` line 9030) | None |
| 6.9 route over `k` without transport (R01) | `Pivotalization C` over algebraically closed `k`, characteristic `0` | `σ(d(X) d(Xᘁ)) = σ d(X) · conj σ d(X)` by `ringHom_apply_dual` | `≥ 0`, and `≠ 0` by 6.1 | Pinned statements have `k` general (`Semisimple/Character.lean`, `Pivotal/Character.lean`); no base change used | R01 |
| 6.9 transport as written (sources) | ENO Remark 2.4; EGNO proof of 7.21.12 | README: descend to finitely generated `K ⊆ k`, embed in `ℂ` | Sources: `C` defined over a finitely generated subfield embeddable in `ℂ` (`eno` lines 185–187, `egno` lines 9035–9037) | The route is the sources' and is true; it is not needed (R01) | R01 |

- Previous review (of pull request #2311 at `13e0bd5`): it had no finding, so there was none to check for repair.
- Record against the README at `47d46b1`: 9 layers, none removed or retitled; in 6.5–6.9 every item of the old text (action, canonical algebra and its representability, module equivalence, `ρ_V`, unimodularity, Radford isomorphism with its three bullets, pivotalization with two lifts and sphericity, the `σ` statement and `normGlobalDim_ne_zero`) is present at the head.
- Source locators checked against the text: 21 (EGNO: Remark 6.5.9, Definition 7.9.12, Example 7.9.14, Theorem 7.10.1, Proposition 7.18.5, Theorem 7.18.7, (7.66), Theorem 7.19.1, Corollary 7.19.3, Remark 7.19.4, Theorems 7.21.7 and 7.21.12, Corollary 7.21.8, Definition 7.21.9, Corollary 7.21.10, Remark 7.21.11; ENO04: Remark 2.2, Proposition 2.3 with (8), §3, Theorems 3.3 and 7.3, Remark 7.5, Corollary 7.6; ENO: Theorem 2.3, Remark 3.1, Theorem 2.15). Of the seeded sample, 6.8 and 6.9 are changed and 6.2, 6.3, 6.4, 11.3, 11.4 are affected: checked. 2.1, 3.2, 5.1, 7.1, 8.1, 8.2, 9.1, 11.2 lie in untouched, unaffected text and were not checked again.
- Library declarations opened at the pin: `TauCeti.SplitK0.ringHom_apply_dual` and `ringHom_apply_simpleBasis_dual` (`TauCeti/CategoryTheory/Semisimple/Character.lean`), `TauCeti.globalDim_ne_zero` (`TauCeti/CategoryTheory/Monoidal/Pivotal/Character.lean`); the directories `TauCeti/CategoryTheory/Monoidal/Pivotal/` and `TauCeti/CategoryTheory/Linear/` listed at `2fd255d` (no `Pivotalization.lean`, no `DeligneProduct/`); the same two paths read on Tau Ceti's main branch, where the cited names exist.
- Cross-roadmap citations resolved: PresentationsOfMonoidalCategories §§0.2, 1.1–1.3, 2.2–2.4, 5.1–5.3 all exist on `main` and say what the new subsection attributes to them; its 2.1, 3.4 and supplier section cite PivotalSpherical 3.3 and 8.1 (R01). OcneanuRigidity cites PivotalSpherical 6.1, 6.2, 6.9, 11.1, 11.2; all keep their ids.
- Dependency check: `depcheck: 45 roadmaps, 193 edges, 0 problem(s)`; no UPWARD or CYCLE line. Neither roadmap of R01 is in the merge order (both are on `main`), so the check does not order them.
- Automatic checks: all passed on the worker's run. Elaboration of `TauCetiRoadmap/PivotalSpherical/Suggested.lean`: 19 `sorry` warnings, nothing else. The file is identical to the one on `main` (the change touches only the README), so the signature comparison and the one-tactic probe of the earlier reviews stand and were not rerun.
- Pull-request text read against the head: no sentence contradicted on what changed in the folder ("Only `TauCetiRoadmap/PivotalSpherical/README.md` changes" holds); omissions in C05; no file changed outside the folder. The downstream-use check belongs to a full review and was not run.

Overlap check: read PresentationsOfMonoidalCategories (scope, supplier contracts, Layers 0–2 and 5), OcneanuRigidity (its citations of both roadmaps, 8.6 and 9.1), CategoricalOperatorAlgebras (searched for the Deligne product, Radford isomorphism and pivotalization: none); F-symbols, extraction, reconstruction and base change are owned by PresentationsOfMonoidalCategories and are cited, not restated; fields of definition of fusion categories are owned by OcneanuRigidity 8.6, and 6.9's descent to a finitely generated subfield is a different, elementary statement (R01); the canonical algebra, Hopf bimodules, Radford isomorphism and pivotalization are owned here and stated nowhere else, on `main` or at an open head.

Source independence: changed passages only; 8 passages compared with 3 sources (egno, eno04, eno), none shared: the new text is written as instructions in the roadmap's own notation; largest share egno, 18 of 44 bracketed citations; contents not compared again, since no layer was added, removed or reordered.

Research link: Layer 6 is the proof of Etingof–Nikshych–Ostrik (2005, Theorem 2.3) that the global dimension of a fusion category is nonzero in characteristic zero, through their Radford-type theorem (2004, Theorem 3.3) and the pivotalization; OcneanuRigidity uses it to remove separability. README summary and `eno`, `eno04`.

## Not verifiable

- `freyd-yetter`: settled as uncertified; no changed passage cites it.

## Source issues

- **Misprint** in eno04 at Theorem 7.3, printed page 11: the source says the product of the two traces equals the squared norm of `L_i`, with an index, for a simple object called `L`; it should be the squared norm of `L`; affects nothing; corrected in print at egno Theorem 7.21.7.

## For the human reviewers

- none
