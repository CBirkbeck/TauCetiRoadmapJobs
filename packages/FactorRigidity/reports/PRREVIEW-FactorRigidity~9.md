# Review of FactorRigidity (pull request #6682 at 83f1db7)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 84 changed lines since `1d377aa`. The changed statements and locators were read against Anantharaman–Popa, Gaboriau and Popa at their locators, the Subfactors and Downstream-consumer citations against `main`, and the restated Lean theorem and the description against the head: there is no finding, and the any-rank Haagerup statement is true. Accepted with five small corrections (one on untouched text) and one format note, none blocking; the one to act on first is that `main` has carried every FactorRigidity hunk of this pull request since #6303 merged, so the description's account of the split is out of date and the folder's change against today's `main` is empty. Nothing is left for a human to decide.

## C01 — The description says this pull request merges before #6303, but #6303 has merged and `main` already has every FactorRigidity hunk

A reader of the description expects this pull request to change FactorRigidity on `main`; it no longer does. The description says "so this can merge first; #6303 then keeps only the hunks that serve its new sections", and "Left there: … the FactorRigidity hunks that defer standard probability spaces to the new ClassicalErgodicTheory §0.9". #6303 merged on 2026-12-16 (`bca30b581` on `main`). `main`'s FactorRigidity now differs from this head only by those ClassicalErgodicTheory §0.9 lines (14 insertions against 22 deletions in the README; `Suggested.lean` identical), and a trial merge of `main` into this head gives a FactorRigidity folder identical to `main`'s. The same trial merge conflicts in `TauCetiRoadmap/ReductiveGroups/README.md`, so the branch has to take `main` in any case.

The text that would be right: "#6303 has merged; after merging `main` this pull request changes nothing in FactorRigidity", with the FactorRigidity bullet dropped or marked as already on `main`.

## C02 — The Haagerup item of 4.1 is proved in the pinned Tau Ceti for countable rank, together with the lemma its new step needs; 4.1 names neither

A reader of the revised item (4.1, lines 415–419) cannot tell that all but a few lines of it is in the library, and `hasHaagerupProperty_freeGroup` in `Suggested.lean` asks again, against a local copy of the definition, for a corollary of pinned theorems.

At the pin, `TauCeti.hasHaagerupProperty_freeGroup (ι) [Countable ι]` (module `TauCeti.GroupTheory.HaagerupProperty.FreeGroup`) is the item as it stood at the merge base, for `TauCeti.HasHaagerupProperty`, which is 4.1's definition with positive definiteness written as positive semidefiniteness of the kernel `(g, h) ↦ φ(g⁻¹h)`. `TauCeti.HasHaagerupProperty.of_forall_finset_subset` (module `TauCeti.GroupTheory.HaagerupProperty.DirectedUnion`) is the step the revision adds: a group has the property when every finite subset lies in a subgroup that has it. Applied to the images of `FreeGroup S`, `S` a finite set of letters, under Mathlib's `FreeGroup.map` (injective by `FreeGroup.map_injective`), it gives every rank.

The smallest repair is an *In Tau Ceti:* line in 4.1 naming the two declarations. For `Suggested.lean` either state the any-rank theorem for `TauCeti.HasHaagerupProperty`, importing those two modules, or leave the theorem to the README as the roadmap does for what the library proves; the local `HasHaagerupProperty` and `IsPositiveDefinite` are then not needed.

## C03 — In 8.1, condition (b) of Popa's (1.4.3) asks that the span of `M·α₁(M)` be weakly dense, which is more than generation

The new sentence (lines 713–715) lists among the waived conditions "that `M` and `α_1(M)` generate `M̃`". Popa, Strong rigidity I, (1.4.3)(b), asks that the weakly closed linear span of `Nα₁(N)` be `Ñ`. The two differ on this roadmap's own deformation of 10.2: there `N` and `α₁(N)` generate `N*N`, but a product of a word in the `u_i` with a word in the `v_iu_i` equals `v₁²` only if the second word is `(v₁u₁)²` (kill the `u_i`), and `v₁u₁v₁u₁` is not a word in the `u_i` times `v₁²`; so `v₁²` is orthogonal to the span. Popa's ICM survey, §6.4, makes the same point for free products. Would "among them that the span of `Mα₁(M)` is weakly dense in `M̃`" do?

## C04 — In 3.4, Corollary 15.1.4 is cited for an equivalence that Definition 15.1.1 itself states

The sentence the change revises (lines 355–357) cites Corollary 15.1.4 for the equivalence of the inequality form with failure of weak containment of the trivial representation. In Anantharaman–Popa that equivalence is Definition 15.1.1 itself, which lists (i)–(iii) as the evident reformulations of not weakly containing `ι_G` (pp. 257–258). Corollary 15.1.4 (p. 259) is another criterion: for some symmetric finite `F`, the spectrum of `h = |F|⁻¹ Σ_(g∈F) π(g)` lies in `[−1, 1−δ]`. Cite Definition 15.1.1 for the equivalence, or state the spectral criterion if Corollary 15.1.4 is meant.

## C05 — Untouched text: 3.1, 3.2, the Tau Ceti contract row and `Suggested.lean` do not record that the pinned Tau Ceti proves both relative property (T) theorems

As a record the README is behind the pin: its Tau Ceti row (line 1025) lists only `IsUnitary`, and `Suggested.lean` (lines 83 and 91) states with `sorry` two theorems the pin proves. In `TauCeti.GroupTheory.PropertyT.SpecialLinear`, `TauCeti.relativePropertyT_inl_slTwo` is Kazhdan–Margulis and `Subgroup.relativePropertyT_inl_of_not_amenable` is Burger's theorem for `G ≤ SL₂(ℤ)`, both for `Subgroup.RelativePropertyT` (`TauCeti.GroupTheory.PropertyT.Basic`) and `TauCeti.slTwoAction`; the same file has `TauCeti.not_hasHaagerupProperty_semidirectProduct_slTwo`, the last Check of 4.1. The repair is *In Tau Ceti:* lines in 3.1, 3.2 and 4.1 and a Tau Ceti row naming these modules; the two proved theorems then leave `Suggested.lean`, the README keeping their statements.

## N01 — Untouched text: 1.1 has no Check of its normalisation

One that would pin it: on `L²(M)` with `ξ = 1̂`, `R_ξ` is the identity and `φ_ξ = id_M`.

## Previous findings

The previous review read this same head and had no finding. Its remarks are carried here after being checked again: its C01–C04 are C02–C05, its N01 is N01. C01 here is new: #6303 merged after the description was written.

## Verified sound

**Supplier citations of the changed passages:**

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | Subfactors Layer 1 (§§1.1–1.2) | `main`: 1.1 Correspondences; 1.2 Bounded vectors and Connes fusion | yes: intertwiners, direct sums; right bounded vectors and `R_ξ` | Subfactors lists FactorRigidity as consumer of Layers 1–2 |
| 2.1 | Subfactors Layer 2 (§§2.1–2.2) | `main`: 2.1 The basic construction; 2.2 Finite bases and the Pimsner–Popa inequality | yes: `e_N x e_N = E_N(x)e_N`, `⟨M,e_N⟩ = JN′J` | comparison only |
| 2.1 | VonNeumannAlgebras Layers 11, 6 | `main`: §11.8, specialised to a finite tracial algebra; Layer 6 tracial standard form | yes | |
| 2.2 | VonNeumannAlgebras Layers 12–13 | `main`: Layer 13 hypertraces on `B(L²M)` | yes for Layer 13 | Layer 12 broader than needed |
| 2.2 | AmenableGroups Layers 1–3 | `main`: §2.3 means and contents on a discrete set | yes | |
| 3.4 | VonNeumannAlgebras Layers 8, 12 | `main`: `V8.BernoulliArbitraryDiscrete`; Layer 12 ultraproducts, central sequences | yes | |
| 3.4 | OperatorAlgebraDynamics §D2 | `main`: D2, the converse P₂ criterion from almost invariant unit vectors | yes | |
| 3.4 | AmenableGroups Layer 5 | `main`: §5.1 Følner sets, §5.4 Følner's theorem | yes | |
| 7.1 | VonNeumannAlgebras Layer 11 | `main`: §11.15 hyperfinite measured relations; names FactorRigidity §7.1 | yes | |
| 8.1 | VonNeumannAlgebras Layer 2 | `main`: self-adjoint logarithm of a unitary, spectrum in `[−π,π]` | yes | |
| Dependencies of Layers 1, 2, 5; Scope; contract row | Subfactors Layers 1–2 | `main` | yes | no `§S1`/`§S2` remains |
| Downstream consumers | ExpanderGraphs 3.1, 3.2 | `main`, its *Needs:* lines | yes | consumer |
| Downstream consumers | SecondOrderRandomFields §4.1; SpecialFunctionsGroupModels §4.1 | `main`, their *Needs:* and Dependencies | yes | Schoenberg; coefficients |
| Downstream consumers | AmenableTracesOnCStarAlgebras §2.2 | `main`, its "From TauCetiRoadmap.FactorRigidity" | yes | |

**Adversarial table:**

| Statement | Instances | Values on each side | Result |
|---|---|---|---|
| 4.1 and Lean: `FreeGroup ι` Haagerup, every `ι` | `ι = ∅`; `F = ∅` | trivial group, `φ = 1`; `S = ∅`, `φ = δ₁`, positive definite as zero extension from `{1}` | holds |
| same | `ι` uncountable, `F = {ab⁻¹a}`, `ε = 0.1` | `S = {a,b}`, `φ_t = e^(−3t)` at the element, `> 0.9` for `t < 0.035`; zero off `F_S`, balls of `F₂` finite | holds; `[Countable ι]` not needed |
| route control: unweighted length on `F_∞` | `exp(−t\|·\|)` | infinitely many `g` with `\|g\| = 1`, value `e^(−t)` | not `c₀`; finite `S` is needed |
| Lean docstring, A-P Examples 16.1.2 | A-P p. 273 | source: `F_k`, finite `k ≥ 2`, proper word length | "for finite rank" agrees |
| 2.2: relative amenability of `L(Λ) ⊆ L(Γ)` iff invariant mean on `ℓ∞(Γ/Λ)` | `Λ = Γ`; `Λ = 1 ≤ ℤ`; `Λ = 1 ≤ F₂` | mean on a point / yes; `ℤ` amenable / yes; none / `L(F₂)` not amenable | sides agree; A-P §13.4.3 p. 233, Ex. 13.12 (iii), Thm 13.4.4 (v) |
| 3.4: gap on the complement of invariant vectors | trivial rep on `ℂ` | complement `0`, inequality vacuous; Def. 15.1.1 itself fails (`c‖ξ‖ ≤ 0`) | Remark 15.1.2 is the right locator |
| 3.4: full ⇔ gap ⇔ not Γ ⇔ trivial central sequences | Thms 15.3.2, 15.2.4, 15.2.3 | full⇔gap; Γ⇔no gap; Γ⇔`M′∩M^ω ≠ ℂ` | three theorems give the chain |
| 3.4: Corollary 15.1.4 (C04) | A-P pp. 257–259 | Def. 15.1.1: (i)–(iii) ⇔ `ι_G ⊀ π`; Cor.: `Sp(h) ⊂ [−1, 1−δ]` | different statements |
| 7.1: hyperfinite cost (Gaboriau III.3) | free `ℤ`-action; classes of size `n`; trivial relation | `1 − 0 = 1`; `1 − 1/n`; `1 − 1 = 0` | equals `1 − Σ μ(X_i)/i` |
| 7.1: compression (Gaboriau II.6 (2)) | `C = 2`, `Y` of measure `1/2` | `1·(2−1) = ½(C′−1)`, `C′ = 3`; formula `(C−1)/t = 2` | agrees |
| 8.1: definition asks none of (1.4.3)(a)–(c) | trivial deformation, `x = u`, `y₁ = u*`, `y₂ = 1` | (c): `τ(u*u) = 1` against `τ(u)τ(u*) = 0` | README asks less, as it says |
| 8.1: wording of (b) (C03) | 10.2, `α₁(u_i) = v_iu_i` | generation holds; `⟨xα₁(y), v₁²⟩ = 0` for all `x, y ∈ N` | span not dense |
| pin against `Suggested.lean` (C02, C05) | Tau Ceti `f98bd9c` | Kazhdan–Margulis, Burger, countable-rank Haagerup proved there | restated here with `sorry` |
| description against `main` (C01) | `main` at `db81514`, trial merge | merged FactorRigidity folder equals `main`'s; 0 lines differ | description out of date |

- Source locators checked against the text: 12, all in changed passages (A-P §13.4.3, Exercise 13.12, Theorem 13.4.4, Definition 15.1.1, Remark 15.1.2, Corollary 15.1.4, Theorems 15.3.2, 15.2.4, 15.2.3, Examples 16.1.2; Gaboriau Propositions III.3 p. 58 and II.6 (2) p. 54; Popa Strong rigidity I (1.4.3); ICM §§6.2–6.4). Of the seeded sample, 2.1 (A-P §9.4), 3.4 and 8.1 fall in changed or affected text and were read; the other twelve lie in untouched text.
- Library declarations opened at the pin: Mathlib `FreeGroup.map_injective` (`Mathlib/GroupTheory/FreeGroup/Basic.lean`); Tau Ceti `TauCeti.HasHaagerupProperty`, `TauCeti.hasHaagerupProperty_freeGroup`, `TauCeti.HasHaagerupProperty.of_forall_finset_subset`, `Subgroup.RelativePropertyT`, `TauCeti.relativePropertyT_inl_slTwo`, `Subgroup.relativePropertyT_inl_of_not_amenable`, `TauCeti.slTwoAction`, `TauCeti.not_hasHaagerupProperty_semidirectProduct_slTwo`.
- Cross-roadmap citations resolved: 14 rows above; no cited id is dropped by an open pull request; the core-roadmaps pull request merges cleanly with this one.
- Duplication audit: merge base and head have the same 10 layers, headings and ids; no item removed; the completed Haagerup item is generalised to any rank.
- Overlap check: read Subfactors, VonNeumannAlgebras, AmenableTracesOnCStarAlgebras; correspondences and the factor basic construction owned by Subfactors, group algebras, crossed products and measured relations by VonNeumannAlgebras (both cited here), relative amenability by FactorRigidity (cited by AmenableTracesOnCStarAlgebras).
- Dependency check: `depcheck: 38 roadmaps, 138 edges, 0 problem(s)`, no UPWARD, CYCLE or `moved:` line; nothing changes outside the pull request's four roadmap folders.
- Elaboration: three `declaration uses 'sorry'` warnings (lines 83, 91, 115) and nothing else; `hasHaagerupProperty_freeGroup` elaborates to `∀ (ι : Type u_1), HasHaagerupProperty (FreeGroup ι)`, as 4.1 says; `simp`, `rfl`, `infer_instance` and `exact?` each leave it open.
- Pull request text: title and FactorRigidity bullet agree with the head against the merge base (six locators: three Anantharaman–Popa, two Gaboriau, one Popa); the account of #6303 is C01.

Source independence: changed passages only. 9 changed passages (summary sentence, 1.1 citation, 2.2 bullet, two 3.4 sentences, 4.1 route, two 7.1 bullets, 8.1 sentence, `Suggested.lean` docstring) compared with 4 sources (anantharaman-popa-ii1, gaboriau, popa-strong-rigidity-i, popa-icm2006), none shared beyond formulas and the forced phrase "invariant mean on ℓ∞(Γ/Λ)"; largest share anantharaman-popa-ii1, about 47 of 64 locators (33 named citations and the bare theorem numbers that continue them, against 7 for Gaboriau and 10 for Popa); contents not compared, since no layer was added, removed or reordered.

Research link: Layers 7 and 9 are Popa's trivial fundamental group of `L(ℤ²⋊F_n)` and his Bernoulli strong rigidity theorem (Popa, Strong rigidity I and II, 2006), built on Gaboriau's cost (2000); Layer 10 is the deformation proof of solidity of `L(F_n)` in Anantharaman–Popa, Chapter 19. Rests on the README's references and the texts read.

## Not verifiable

- none

## Source issues

- **Misprint** in anantharaman-popa-ii1 at Examples 16.1.2, p. 273: the source says condition (b) of conditional negative definiteness makes the double sum `Σ cᵢcⱼψ(gᵢ⁻¹gⱼ)` equal to 0 whenever `Σ cᵢ = 0`; it should be at most 0; affects nothing.
- **Misprint** in gaboriau at Proposition III.3, p. 58: the source says the sum defining `d(R)` runs over `n ∈ ℕ*` while its terms are `(1/i)·μ(X_i)`; it should be indexed by `i ∈ ℕ*`; affects nothing.

## For the human reviewers

- none
