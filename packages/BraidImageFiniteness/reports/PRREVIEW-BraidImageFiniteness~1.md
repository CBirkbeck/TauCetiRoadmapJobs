# Review of BraidImageFiniteness (pull request #6687 at 1d82da1)

**Verdict:** needs changes

**Summary.** Needs changes, for one reason: the folder has no `Suggested.lean`, although three of the roadmap's results (the monomial-group bound, the finite-root cocycle representative and the p-group filtration lemma) can be stated against the pinned libraries today. The mathematics of the six sections was recomputed and stands, including the replacement of the dimension-independent bound printed in [ERW] Theorem 4.2 by the rank-dependent one and the elementary-abelian filtration argument for pure braids; every source locator was read and agrees. There are five small corrections and two format notes, none blocking, and one point for the human reviewers.

## R01 (P2) — The folder has no `Suggested.lean`, while three of its results are statable at the pins

A roadmap's `Suggested.lean` is its acceptance test: without it nothing fixes, in Lean, what the finished roadmap must prove, and the consumer that already cites §§0.1–0.2, 1.1 and 2.1 (WeaklyGroupTheoreticalBraidImages) has no signature to build against. The folder holds only `README.md` and `metadata.toml`, and the description says so ("This PR changes README and metadata only").

I wrote three statements in a scratch file with only Mathlib imports (`Mathlib.FieldTheory.IsAlgClosed.Basic`, `Mathlib.LinearAlgebra.GeneralLinearGroup.Basic`, `Mathlib.GroupTheory.PGroup`, `Mathlib.RingTheory.RootsOfUnity.Basic`, `Mathlib.SetTheory.Cardinal.Finite`), and all three elaborate with `sorry` as the only warning: (a) §0.2, for a finite type `I`, a field `k` and `s ≥ 1`, the linear automorphisms of `I → k` sending each `Pi.single i 1` to `Pi.single (π i) (z i)` with `z i ^ s = 1` number at most `s ^ card I * (card I)!`; (b) §1.1, for a finite group `G`, an algebraically closed field `k` and a normalized `ω : G → G → G → kˣ` satisfying the 3-cocycle identity, there is a normalized `γ : G → G → kˣ` with `(ω · δγ) ^ Nat.card G = 1` pointwise; (c) §2.2, a subgroup of `MulAut H` that stabilises a finite normal filtration of a finite group `H` with elementary abelian p-factors and acts trivially on the factors is a p-group (`IsPGroup p`).

The smallest repair: add `TauCetiRoadmap/BraidImageFiniteness/Suggested.lean` in the usual form, stating those three (with the one predicate (a) needs), and say in its module docstring that the three headline theorems (finite image for every finite-dimensional `D^ω(G)`-module, property F for braided group-theoretical fusion categories, finite p-group pure images) are not statable at the pins because the pinned Tau Ceti has neither the twisted double `D^ω(G)` nor the tensor-power representation `ρ_{X,n}` of §0.1; `TauCeti.BraidGroup`, `TauCeti.BraidGroup.lift`, `TauCeti.BraidGroup.permHom` and `TauCeti.BraidGroup.pureSubgroup` exist, but a definition of `ρ_{X,n}` carries the proof of the Artin relations and is a README target, not a simple definition.

## C01 — §1.1 restates, over a general field, an argument QuasiHopfAlgebrasAndTwists §4.4 already makes for U(1), and says only that §4.4 is "not needed"

QuasiHopfAlgebrasAndTwists §4.4 (first paragraph) already chooses a normalized `d` with `αⁿ = δd`, a normalized `γ` with `γⁿ = d⁻¹`, proves `α·δγ` normalized and `μ_n`-valued, and asks for the transport of the double's module data under that cochain change, for U(1)-valued cocycles over ℂ. The supplier-contract sentence here ("Section 4.4's modular-rank enumeration is not needed for §1.1's degree-3 finite-root argument", line 332) leaves a reader thinking the two are unrelated. One clause in §1.1 or in the contract would settle it: §1.1 is the same construction for `k×` with `k` algebraically closed of any characteristic, adds `μ_m = μ_r`, and adds the comparison of tensor-power braid actions; at `k = ℂ` and U(1)-valued `ω` it is §4.4's.

## C02 — §0.1 constructs `ρ_{X,n}` without saying that DiagrammaticCoherence §3.1's evaluation gives the same map

DiagrammaticCoherence §3.1 constructs the free braided category with its evaluation and identifies the one-colour coupon-free endomorphisms with `TauCeti.BraidGroup n`, with `f ≫ g ↔ [f] * [g]`; evaluated at `X` this is `ρ_{X,n}` precomposed with word reversal, exactly the comparison the Conventions describe in general terms (lines 33–38). Neither §0.1 nor its `*Needs:*` names that section, so the roadmap would hold two constructions of one map with no stated comparison. Naming DiagrammaticCoherence §3.1 at the convention sentence, as the diagram evaluation meant there (used by the comparison only, not by the construction), is enough.

## C03 — "Copy-coordinate" and "degree-coordinate" in §2.2 are undefined, and "copy" means something else two paragraphs later

Line 259 gives "the copy-coordinate generators" weight 1 and "the degree-coordinate generators" weight 2; neither term is defined, and lines 267–268 then use "copy indices" for the summand index of the free module `H^a`, as §1.2 does. From [ERW] (proof of Theorem 4.5, `deg(g_i) = 1`, `deg(x_i) = 2`) the weight-1 generators are the group-element coordinates `g_i` of the basis vectors `δ_x g` and the weight-2 ones the function (grading) coordinates `x_i`. Say so where the terms first appear, or call them the group and grading coordinates.

## C04 — "Independence of the choice of Morita witness at the property-F level" in §2.1 holds by definition

Property F of `C` is defined in the Conventions from `C` and its braiding alone, so it cannot depend on the witness; as a target the sentence (lines 219–220) asks an implementer for nothing. If what is meant is that two witnesses give braided embeddings `C → Rep_fd(D^ω(G))`, `C → Rep_fd(D^{ω′}(G′))` whose induced maps on braid images are both isomorphisms onto their images, state that; otherwise mark the sentence as a sanity remark.

## C05 — EGNO is cited in the scope section but is not in the References

"The braid-image discussion of EGNO §8.27.8" (line 298) points to a work the reference list does not contain. The section exists (it is the subsection on finiteness of braid group images in the book of Etingof, Gelaki, Nikshych and Ostrik); add the entry.

## N01 — Pull-request numbers and time-bound words in the Mathlib contract

Lines 312–317 name three open Mathlib pull requests by number and call them "active" and "open"; the sentence dates as soon as any of them merges or closes. Describe the API by its mathematics, or drop the sentence: the roadmap neither waits for Mathlib nor needs these to be stated.

## N02 — Two library names lack their namespace

`pureSubgroup n` and `permHom n` (lines 29–30) are `TauCeti.BraidGroup.pureSubgroup` and `TauCeti.BraidGroup.permHom`.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 0.1 quotient/subobject image map | `f : X ↠ Y`, `ρ_X(b) = ρ_X(b′)` | `ρ_Y(b) f^{⊗n} = f^{⊗n} ρ_X(b) = ρ_Y(b′) f^{⊗n}`, `f^{⊗n}` epi ⇒ `ρ_Y(b) = ρ_Y(b′)` | well defined, surjective | none |
| 0.1 Checks | `(k²)^{⊗3}` flip; 1-dim object with `c = q` | flip image `S₃` (order 6), pure image 1; `σ₁² ↦ q²` with permutation id | true | none |
| 0.1 pure ⇒ full on sums | `X = ⊕ S`, `n` | `X^{⊗n}` = sum of ordered-tuple blocks, `P_n` block-diagonal, `[B_n : P_n] = n!` | finite | none |
| 0.2 order of `Mon_s(I,k)` | `I = ∅`; `s = 1, |I| = 3`; `s = p` in char `p` | 1 = `s⁰·0!`; 6 = `1³·3!`; `|μ_p| = 1` so order `|I|!` < `p^{|I|}·|I|!` | bound holds, equality iff `|μ_s| = s` | none |
| 1.1 finite-root representative | general; `G = 1`; `G` a p-group in char `p` | `(ω·δγ)^m = δd·δ(γ^m) = δd·δd⁻¹ = 1`; trivial; `r = 1`, `μ_1 = 1` | true; normalization kept by choosing `γ = 1` where `d = 1` | none |
| 1.2 monomial dimension | `G = 1, V = k², n = 3`; `a = 1` | [ERW] bound: `m = |G|^{2n} = 1`, `G(1,1,1)` trivial, image `S₃`; README: `M = (2·1)³ = 8`, `|Mon_1| = 8!` ≥ 6; `a = 1` gives `|G|^{2n}` | README bound holds, printed one fails | none |
| 1.2 regular module is monomial | basis `δ_x a ⊗ δ_y b` | `R = Σ δ_g ⊗ g` gives phase `θ` times one basis vector; `Φ` diagonal on the tensor basis | phases are products of values of `ω` ⊂ `μ_r` | none |
| 2.1 group-theoretical corollary | `C = Rep(G)` symmetric; `C → Z(C)` | `X ↦ (X, c_{−,X})` braided, full by naturality of `c`; image of §1.2 object finite | property F for every object | C04 |
| 2.2 filtration lemma | p′-automorphism stabilising the series | coprime action trivial on each factor ⇒ trivial; so stabiliser is a p-group | true (scratch statement elaborates) | none |
| 2.2 weights | [ERW] substitution `g_i ↦ g_i x_i g_i⁻¹ g_{i+1}`, `x_i ↔ x_{i+1}`; abelian `G` | `g_i ≡ g_{i+1}` mod weight 2, `x` permuted; `σ₁²: g₁ ↦ x₂ g₁` (shear), identity on graded | pure braids trivial on graded; `F_k ⊂ λ_{⌈k/2⌉}` terminates in `F/K` | C03 |
| 2.2 Checks | `G = 1`; `(k²)^{⊗3}` | pure image 1; full image `S₃`, order 6 = 2·3 | true | none |
| Conventions: word reversal | Mathlib `Aut` product is functional composition; diagram word `s₁s₂` | diagram: `s₁ ≫ s₂ = s₂ ∘ s₁ = ρ(s₂ s₁)` | reversal fixes generators and signs, as stated | C02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | CohomologyOfGroups §6.1 | yes, on main | yes | normalized cochains quasi-isomorphic to all cochains |
| 1.1 | QuasiHopfAlgebrasAndTwists §§2.1, 3.2, 4.1–4.2 | yes, on main | yes | twists, braided twisting, diagonal twist for cohomologous cocycles, centre equivalence; see C01 for §4.4 |
| 1.2 | QuasiHopfAlgebrasAndTwists §§0.2, 3.1–3.2, 4.2 | yes, on main | yes | module tensor product with exact faithful forgetful functor, `τ∘R` braiding, `D^ω(G)` with `α = ω⁻¹` |
| 2.1 | ConcreteFusionCategories §4.1 | yes, on main | yes | `C(G,ω,H,ψ)` and its Morita witness |
| 2.1 | TensorMoritaAndCentres §§3.1–3.2 | yes, on main | yes | centre and its braided transport along a witness |
| 2.1 | BraidedFusionAndModularData §0.2 | yes, on main | yes | functor from `C ⊠ C^rev`; the one-factor embedding and its fullness are built in §2.1 |
| 2.1, 2.2 | QuasiHopfAlgebrasAndTwists §4.2 | yes, on main | yes | `Rep_fd(D^ω(G)) ≃ Z(Vec_G^ω)` |
| Scope | DiagrammaticCoherence §3.1 | yes, on main | yes | braid category with `TauCeti.BraidGroup n` endomorphisms |

- Downstream use: finite image of `B_n` on `T_n(V)` for finite-dimensional `D^ω(G)`-modules, 5 clauses: `k` algebraically closed → Conventions; `D^ω(G)` → QuasiHopfAlgebrasAndTwists §4.2; `ρ_{V,n}` and its image → §0.1; reduction to `μ_r` → §1.1; monomial bound → §0.2, §1.2.
- Downstream use: property F for braided group-theoretical fusion categories, 4 clauses: Morita witness → ConcreteFusionCategories §4.1; centre transport → TensorMoritaAndCentres §3.2; centre of `Vec_G^ω` → QuasiHopfAlgebrasAndTwists §4.2; transport of images → §0.1.
- Downstream use: pure images are finite p-groups, 3 clauses: phases → §1.1; filtration lemma and substitution → §2.2; quotient and mixed lists → §0.1. In Lean: three statements elaborate (R01); the headlines lack the carrier `D^ω(G)` at the pin.
- Source locators read against the text: 12 ([ERW] §2, Lemma 2.1, definition of `G(r,1,m)`, Lemma 4.3, Theorem 4.2, Corollary 4.4, Theorem 4.5, Lemma 4.6; [NR] Definition 2.1, Conjecture 2.3, Lemma 2.4, Proposition 2.6), plus [GN] Theorem 7.2, [LR] Theorem 1.1, [ABCP-T] Theorem 1.1, the section headings of [W] and EGNO §8.27.8.
- Library declarations opened at the pin: `TauCeti.BraidGroup`, `TauCeti.BraidGroup.lift`, `TauCeti.BraidGroup.permHom`, `TauCeti.BraidGroup.pureSubgroup` (`TauCeti/GroupTheory/SpecificGroups/Braid/Basic.lean`); `groupCohomology.natCard_nsmul_eq_zero` (`TauCeti/RepresentationTheory/Homological/GroupCohomology/Corestriction.lean`, `k` and `G` in one universe). No twisted double or quasi-bialgebra declaration found in the pinned Tau Ceti.
- Cross-roadmap citations resolved: 8 rows above, all on main.
- Dependency check: `depcheck: 38 roadmaps, 135 edges, 0 problem(s)`; no UPWARD or CYCLE line. All seven roadmaps named are on main.
- Automatic checks: one failed (the folder lacks `Suggested.lean`), real, raised as R01. No build to run without the file; the scratch statements elaborated with `lake env lean`.
- Overlap check: read WeaklyGroupTheoreticalBraidImages, FiniteGroupDoubleSubcategories, ConcreteFusionCategories, QuasiHopfAlgebrasAndTwists, DiagrammaticCoherence; the first is a consumer of §§0.1–0.2, 1.1, 2.1 and owns only the weakly group-theoretical extension; the twisted double and the U(1) finite-root gauge are owned by QuasiHopfAlgebrasAndTwists §§4.2, 4.4 (C01); the braid category and its evaluation by DiagrammaticCoherence §3.1 (C02); tensor-power braid images and property F have no other owner.
- Description read against the head: title and prose agree with the change (new roadmap, README and metadata only, six sections); the counterexample it gives to the printed bound was recomputed.
- Source independence: 9 passages compared with 2 sources ([ERW], [NR]), none shared; largest share [ERW], 8 of 12 locators; contents compared with [ERW]: independent (its §3 is left to a supplier, the monomial and cocycle sections are the roadmap's own, and the order 0.1 → 1.2 → 2.1, 2.2 is forced by the Needs lines).
- Research link: The headlines are Etingof–Rowell–Witherspoon (2008) Theorems 4.2, 4.5 and Corollary 4.4, the known case of the Naidu–Rowell (2009) property F conjecture; Green–Nikshych (2019) extend it to weakly group-theoretical categories. Rests on the sources read and the README's scope section.

## Not verifiable

- The published version of [ERW] (Pacific J. Math. 234 (2008), 33–41): only arXiv v1 was read, so whether the printed bound of Theorem 4.2 and the two misprints below survive in print is not known.
- The three Mathlib pull requests named in the Mathlib contract (lines 314–316): not opened.
- [W] §§1.3–1.4, 3.1: the sections exist under those numbers; the README makes no statement that rests on them, so their content was not compared.

## Source issues

- **Error** in ERW at Theorem 4.2 (arXiv v1, p. 4): the source says the image of `B_n` on `V^{⊗n}` is a quotient of a subgroup of `G(r,1,m)` with `m = |G|^{2n}` for every finite-dimensional module `V`; it should be `m = (a|G|²)^n` for a quotient of the free module of rank `a` (for `G = 1`, `V = k²`, `n = 3` the image is `S₃` while `G(1,1,1)` is trivial); affects a stated result.
- **Misprint** in ERW at §3, the formula for `θ_x(g,h)` (arXiv v1, p. 3): the source says the second factor is `ω` evaluated at `(h, h, h⁻¹g⁻¹xgh)`; it should be at `(g, h, (gh)⁻¹xgh)`; affects nothing.
- **Misprint** in ERW at §3, the coproduct formula (arXiv v1, p. 3): the source says the second tensor factor of each summand is `δ_x g`; it should be `δ_z g`, where `yz = x`; affects nothing.
- **Gap** in ERW at the proof of Theorem 4.2 (arXiv v1, p. 4): the source says Lemma 2.1(ii) reduces a finite-rank free module to the regular module; it should say this reduction gives finiteness only, not the stated monomial bound; affects a stated result.

## For the human reviewers

- The README replaces the bound printed in [ERW] Theorem 4.2 on the strength of arXiv v1; the journal version (Pacific J. Math. 234) was not readable here. The counterexample `G = 1`, `V = k²`, `n = 3` was recomputed and is correct.
