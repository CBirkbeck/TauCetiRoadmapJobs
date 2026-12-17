# Review of FiniteGroupCentralAlgebras (pull request #6691 at cc46845)

**Verdict:** needs changes

**Summary.** Changes are needed, though not to the mathematics: every identity, Check and worked value I recomputed is correct, including the three places where the README deliberately departs from formulas printed in its main source. The four findings are that the folder has no `Suggested.lean`, that two supplier sections are cited for more than they state (CohomologyOfGroups §6.1 for `kˣ`-valued cocycles and conjugation; TensorGroupActionsAndEquivariantization §0.3, which is ℂ-linear, for local modules over a general k), and that §0.1 plans again the graded-action model and the orthogonality of simple characters that QuasiHopfAlgebrasAndTwists §§4.2–4.3 already own. There are two small corrections and one format note, and two points for the human reviewers.

## R01 (P2) — The folder has no `Suggested.lean`, so the roadmap has no acceptance test and nothing says which headlines are statable

The folder holds `README.md` and `metadata.toml` only, so the targeted build of `TauCetiRoadmap.FiniteGroupCentralAlgebras.Suggested` has no module to build, and an implementer has no formal statement to aim at.

Part of the roadmap is statable at the pins. The commuting-pair character `χ_V(x,y) = Tr(y | V_x)` of a graded space with a compatible action elaborates against Mathlib alone (`Submodule`, `Representation`, `LinearMap.trace`; I elaborated such a definition), so the inner-product identity of §0.1 and the induced-character formula of §2.1, with the induced object given as the function space of §0.2, can be written now. For the classification, the pins have `CategoryTheory.Center` with its braiding (`Mathlib/CategoryTheory/Monoidal/Center.lean`), `IsCommMonObj` (`Mathlib/CategoryTheory/Monoidal/CommMon_.lean`), `CategoryTheory.TwistedGradedObject` (`TauCeti/CategoryTheory/GradedObject/Twisted/Basic.lean`) and `groupCohomology.IsMulCocycle₂` (`Mathlib/RepresentationTheory/Homological/GroupCohomology/LowDegree.lean`). I found no category of local modules at either pin, so the trivializing criterion of §1.2 is probably not statable yet.

The smallest change: add `Suggested.lean` stating the headlines that are statable (at least the inner-product identity and the induced-character formula; the parameter theorem of §1.1 if the centre of the graded category is usable as it stands), and name in its module docstring each headline that is not, with the missing carrier.

## R02 (P2) — CohomologyOfGroups §6.1 does not state the cocycle and conjugation facts it is cited for

§§1.1, 1.2, 2.1 and 2.2 cite it, and the supplier contract says "§6.1 supplies normalized unit-valued cochains, cocycles, coboundaries, coefficient comparisons and the actions of subgroup conjugation on cohomology". An implementer who opens §6.1 finds none of the last four.

On main, §6.1 ("Normalized cochains and the extension filtration") defines the normalized cochains `C̄ⁿ(G, M)` of a linear representation `M : Rep k G` and the two Hochschild–Serre filtrations, and proves the normalization quasi-isomorphism. It has no multiplicative coefficients `kˣ`, no coboundary or gauge statement for 2-cocycles, and no conjugation: conjugation `c_g : Hⁿ(H, M) → Hⁿ(gHg⁻¹, M)` is §1.1 of that roadmap, again for `Rep k G`.

The smallest change: for `γ : F × F → kˣ` cite Mathlib's `groupCohomology.IsMulCocycle₂` and `groupCohomology.IsMulCoboundary₂` (in `Mathlib/RepresentationTheory/Homological/GroupCohomology/LowDegree.lean`; they take an action of the group on the coefficients, here the trivial one); cite CohomologyOfGroups §1.1 for conjugation, saying that `kˣ` is used as an additive ℤ-representation with trivial action; and state the transport of a cocycle pair `(γ, ε)` along conjugation as a target of §1.2, since no supplier has it.

## R03 (P2) — TensorGroupActionsAndEquivariantization §0.3 is ℂ-linear, while the local-module statements here are over any algebraically closed k of characteristic zero

The Conventions fix "k is algebraically closed of characteristic zero" and keep ℂ for "Characters and the S₃ modular example" only, so the braided equivalence of local modules of `k^(G/H)` in §0.2 and the trivializing criterion of §1.2 are statements over k. Their only supplier for local modules, their relative tensor product and the descended braiding is §0.3 of that roadmap, which begins "Take C to be a ℂ-linear semisimple abelian braided monoidal category". For k ≠ ℂ the category "of local modules" in §1.2 therefore has no provider.

The smallest change is one of two. Either say in the Conventions that the local-module statements of §§0.2 and 1.2 are over ℂ, as the character statements already are; or keep k and add a target in Layer 0 that builds right modules, locality, the relative tensor product and the descended braiding for the finite semisimple k-linear categories `C_G` and `C_H`, with a sentence that it belongs with TensorGroupActionsAndEquivariantization §0.3. The second keeps the generality of [D], which works over such a k throughout.

## R04 (P2) — §0.1 plans again what QuasiHopfAlgebrasAndTwists §§4.2–4.3 state: the graded-action model of the centre and the orthogonality and completeness of the simple characters

§0.1 opens "Supply the equivalence of the graded-action model above with C_G and with finite-dimensional representations of the untwisted double. Prove the tensor, unit, braiding and dual comparisons", and later asks to "prove orthogonality and completeness" of the characters of the simple labels. Two roadmaps would then own the same theorems, and the README's own supplier contract already says that §§4.2–4.3 "supply … its centre equivalence, centralizer simple labels, trace and S/T formulas".

On main, QuasiHopfAlgebrasAndTwists §4.2 gives the modules of `D^ω(G)` "as graded vector spaces with cocycle-conjugation action", proves the half-braiding dictionary on homogeneous vectors and concludes `Rep_fd(D^ω(G)) ≃ Z(Vec_G^ω)`; §4.3 identifies `F_i(x,y) = Tr(y | V_i[x])` for commuting pairs and proves that the complete characters are an orthonormal basis of the function space for `(1/|G|) Σ_Comm F·conj K`. At ω = 1 these are the first and third paragraphs of §0.1.

The smallest change: in §0.1 replace "Supply" and "prove orthogonality and completeness" by the consumption of those two sections at ω = 1, and keep as this roadmap's own what they do not state: the character of an arbitrary object, its additivity, tensor and dual rules, the identity `dim Hom(V,W) = (1/|G|) Σ conj(χ_V) χ_W`, and the recovery of multiplicities.

## C01 — The classification is cited to the wrong sections of [D], and no statement in the layers carries a locator

The References give "§§3.2–3.4 (induction, the quadruple classification and local modules)". In [D] the quadruple classification is Theorem 3.5.1 and the trivializing criterion in `C_G` is Theorem 3.5.3, both in §3.5 (printed p. 20); the product-group statement of §2.2 is Remark 3.5.4 with Proposition 3.1.3. A reader sent to §§3.2–3.4 finds only the case `B_e = k`.

The layers themselves cite nothing, so a reader cannot match a target to its source. These are the numbers I checked against the text: Proposition 3.1.1 (the model, §0.1); the pairing on p. 14 (§0.1); Theorem 3.3.2 and Corollary 3.3.5 (§§0.2, 1.2); Lemma 3.4.1, Proposition 3.4.2, Lemma 3.4.3 and Theorem 3.4.4 (§§1.1, 1.2); Theorems 3.5.1 and 3.5.3 (§1.2); Proposition 4.1.1, Corollary 4.1.2 and Lemma 4.1.3 (§2.1); the table of §4.2, p. 27 (§2.2). [W] is listed with no locator at all, and the [EGNO] sections are attached to no statement; §8.27.11 there is a survey paragraph and supports none.

## C02 — ModularDataClassificationCertificates does not own modular invariants

Scope and ownership says "Numerical modular-invariant enumeration belongs to ModularDataClassificationCertificates". That roadmap on main classifies modular data (pairs S, T) of low rank; it states nothing about matrices commuting with S and T, and the words "modular invariant" do not occur in it. Say instead that the enumeration of numerical modular invariants is outside this roadmap and that no roadmap on main states it.

## N01 — Displayed formulas stand as plain paragraphs

The displays (the pairing in §0.1, the coset product in §0.2, the three conditions and the two gauge conditions in §1.1, the two formulas of §2.1, the four characters of §2.2) are unindented text, so `Σ_xy=yx`, `χ_Ind(B)` and the two-line sum render ambiguously; indented code blocks would fix it. `×Deligne` in §2.2 would read better as `⊠`.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 0.1 pairing `dim Hom = (1/|G|) Σ conj(χ_V) χ_W` | G = 1; G = C₃, V = W = character ω in degree e | G = 1: dim V · dim W both sides. C₃: (1+1+1)/3 = 1 = dim Hom; without conj (1+ω+ω²)/3 = 0 | holds; conj needed | none |
| 0.1 tensor rule for characters | y on `V_a ⊗ W_b`, ab = x | summand moves to `V_yay⁻¹ ⊗ W_yby⁻¹`; contributes only if y commutes with a and b | consistent with "correct grading sum" | none |
| 0.2 induced object, two models | [g,b] ↔ function supported on gH with a(g) = b | a(gh) = h⁻¹b, so [gh,b′] has a(g) = h·b′: matches [gh,e_f] = [g,h·e_f]; grade of [g,b], b ∈ B_f, is gfg⁻¹ | models agree | none |
| 0.2 Check, G = H = C₂, B = k | [e,1], [s,1] | [s,1] = [e,s·1] = [e,1]; product [e,1]·[e,1] = [e,1] ≠ 0; delta on representatives gives 0 | Check true, excludes the wrong rule | none |
| 0.2 Check H = 1, H = G; dimension | H = 1, B = k; H = G | functions G → k, degree e, dim |G|, pointwise product: k^G; H = G: a ↦ a(e) iso to B; dim = [G:H] dim B | true | none |
| 1.1 three conditions | derived from action, multiplicativity, braided commutativity | (gh)e_f gives ε_gh(f) = ε_g(hfh⁻¹)ε_h(f); h(e_f e_g) gives second; e_f e_g = (f·e_g)e_f gives γ(f,g) = ε_f(g)γ(fgf⁻¹,f) | all three as stated; agree with [D] (8)–(10) | none |
| 1.1 F = H formula | third condition with (f,g) → (h,f) | γ(h,f) = ε_h(f) γ(hfh⁻¹,h) | ε_h(f) = γ(h,f)/γ(hfh⁻¹,h) as stated | none |
| 1.1 gauge conditions | φ(e_f) = c(f)e′_f | φ(e_f e_g): γ(f,g)c(fg) = c(f)c(g)γ′(f,g); φ(h·e_f): ε_h(f)c(hfh⁻¹) = c(f)ε′_h(f) | as stated | none |
| 1.1 Check, C₃ × C₃ | γ = ω^(x₁y₂), x = (1,0), y = (0,1) | ε_y(x) = ω^(y₁x₂ − x₁y₂) = ω^(0−1) = ω²; reversed ratio ω | Check true; tells the two ratios apart | none |
| 1.2 trivializing iff F = H | H = 1; H = G, F = 1; general | dim of local modules |H|²/|F|² = 1 iff F = H; k^G: |G|²/|G|² = 1; 𝟙: C_G, dim |G|² | Checks true | none |
| 1.2 dimension and twist | A(H,H,γ) | dim = [G:H]·|H| = |G|; ε_f(f) = γ(f,f)/γ(f,f) = 1 (third condition, g = f) | true, for every F in fact | none |
| 1.2 classes (H,[γ]) | H = G | inner automorphisms act trivially on H²(G,kˣ), so distinct classes are distinct algebras | consistent with 2.1 | none |
| 2.1 induced character | fibre over gH in degree x | y fixes it iff g⁻¹yg ∈ H, then acts as g⁻¹yg on B_g⁻¹xg; sum over cosets = (1/|H|) Σ_t, t = g⁻¹ | formula as stated; χ_A(e,e) = [G:H]|F| | none |
| 2.1 equal characters | H = G, γ trivial on abelian subgroups | on ⟨x,y⟩, γ = dc, so γ(y,x)/γ(x,y) = 1 for commuting x, y | character equals that of trivial class | none |
| 2.2 S₃ count | pairs F ⊲ H up to conjugacy | H = 1: 1; C₂: 2; C₃: 2; S₃: F = 1, C₃, S₃: 3; H² trivial, H¹(C₂, Ĉ₃) = 0 | 8 classes, 4 trivializing | none |
| 2.2 four characters | H = S₃, C₃, C₂, 1 | degree e: k, sign⊕triv, perm rep, regular; 3-cycles: 2, 4, 0, 0 dims with trivial C₃ action; transpositions: 3, 0, 3, 0 | χ₀+χ₃+χ₆; χ₀+χ₁+2χ₃; χ₀+χ₂+χ₆; χ₀+χ₁+2χ₂; each of dimension 6 | none |
| supplier coefficients (R02, R03) | CohomologyOfGroups §6.1; TensorGroupActions §0.3 | `M : Rep k G` additive, no kˣ; "ℂ-linear" against k here | citations overreach | R02, R03 |
| 0.1 against QuasiHopf §§4.2–4.3 (R04) | ω = 1 | b_a = 1, u = 1: F_i(x,y) = χ_i(t_x⁻¹ y t_x), orthonormal for the same pairing | same statements | R04 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | ConcreteFusionCategories §0.1 | yes | yes | graded carriers, via PivotalSpherical Layer 8 |
| 0.1 | QuasiHopfAlgebrasAndTwists §§4.2–4.3 | yes | yes, and more | it states what §0.1 plans again (R04); §4.3 is over ℂ |
| 0.1 | PivotalSpherical §§2.1, 3.1–3.4 | yes | yes | categorical traces, dual bases, split simple families |
| 0.2 | TensorGroupActionsAndEquivariantization §0.3 | yes | no for k ≠ ℂ | ℂ-linear (R03) |
| 0.2 | TensorMoritaAndCentres §0.1 | yes | yes | relative tensor products, finite tensor categories |
| 1.1 | CohomologyOfGroups §6.1 | yes | no | R02 |
| 1.2 | TensorGroupActionsAndEquivariantization §0.3 | yes | no for k ≠ ℂ | R03 |
| 1.2 | CohomologyOfGroups §6.1 | yes | no | R02 |
| 2.1 | CohomologyOfGroups §6.1 | yes | no | R02 |
| 2.2 | PivotalSpherical §6.4 | yes | yes | Deligne product of finite semisimple categories |
| 2.2 | QuasiHopfAlgebrasAndTwists §§4.2–4.3 | yes | yes | S and T at ω = 1, over ℂ as §2.2 is |
| 2.2 | CohomologyOfGroups §6.1 | yes | no | R02 |

- Downstream use: classification of connected separable commutative algebras in `C_G` by (H,F,γ,ε) up to conjugation and gauge, 6 clauses: `C_G` → QuasiHopfAlgebrasAndTwists §4.2 and Mathlib `Center`; commutative algebra object → Mathlib `IsCommMonObj`; separable, connected → Conventions; induction → §0.2; cocycle γ → Mathlib `IsMulCocycle₂` (cited to the wrong supplier, R02); conjugation transport of (γ,ε) → none (R02).
- Downstream use: `A(H,F,γ,ε)` trivializing iff F = H, 3 clauses: algebra → §§0.2, 1.1; category of local modules with tensor product → TensorGroupActionsAndEquivariantization §0.3 over ℂ only (R03); transport through induction → §0.2.
- Downstream use: induced-character formula, 3 clauses: character → §0.1 (elaborated in a probe definition from `Submodule`, `Representation`, `LinearMap.trace`); `Ind_H^G` → §0.2; sum over t → Mathlib finite sums. Probe result: `IsMulCocycle₂` needs an action instance `SMul G kˣ`, which the prose leaves implicit (trivial action).
- Source locators checked against the text: 14 in [D] (Props 3.1.1–3.1.3, the pairing p. 14, Thm 3.3.2, Cor 3.3.5, Lemma 3.4.1, Prop 3.4.2, Lemma 3.4.3, Thms 3.4.4, 3.5.1, 3.5.3, Prop 4.1.1, Cor 4.1.2, §4.2 table); [EGNO] section headings 7.12–7.16, 8.20–8.21 and §8.27.11 (p. 272–273).
- Library declarations opened at the pins: `CategoryTheory.Center` and its braiding, `IsCommMonObj`, `groupCohomology.IsMulCocycle₂`, `IsMulCoboundary₂`, `CategoryTheory.TwistedGradedObject`.
- Cross-roadmap citations resolved on main: 12 (table above); the two ownership statements about FullCentresAndModularInvariants agree with its scope section at its open head.
- Dependency check: `depcheck: 38 roadmaps, 135 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: one failed, the folder lacking `Suggested.lean`; it is real (R01). No elaboration of the roadmap's own Lean was possible, there being none.
- The pull request's text agrees with the head: it adds a new roadmap, six sections, and says that only the README and the metadata were written.

Overlap check: read FullCentresAndModularInvariants, FiniteGroupDoubleSubcategories, FusionExtensionsAndBrauerPicard, ConcreteFusionCategories, TensorGroupActionsAndEquivariantization; shared: the graded-action model of `Z(Vec_G)` and simple-character orthogonality, owner QuasiHopfAlgebrasAndTwists §§4.2–4.3 (R04); nothing else shared (full centres stay with FullCentresAndModularInvariants, Lagrangian subgroups of abelian metric groups with FusionExtensionsAndBrauerPicard §1.2).

Source independence: 9 passages compared with 2 sources ([D], [EGNO]), none shared; largest share [D], 7 of 12 section locators; contents compared with [D]: same order as its §§3.1–3.5, 4.1–4.2, forced by the Needs lines (0.2 on 0.1, 1.1 on 0.2, 1.2 on 1.1, 2.1 on 1.2), not one to one (0.2 covers §§3.2–3.3, 2.2 covers Prop. 3.1.3, §3.6's setting and §4.2).

Research link: the roadmap states the classification of Davydov (2009), which [EGNO] §8.27.11 records as the classification of modular invariants for `Z(Vec_G)`; it supplies concrete Lagrangian algebras for the full-centre theory of Kong–Runkel. Rests on [D], [EGNO] and the README's scope section.

## Not verifiable

- [W] (Willerton): the README gives no locator, so there was nothing to check at a place; the text itself is readable on arXiv.
- Whether the parameter theorem of §1.1 can be written against `Center (TwistedGradedObject …)` as it stands: the Tau Ceti module had no built object file and I did not build it.

## Source issues

- **Error** in D at §3.1, the scalar product of characters, printed p. 14: the source says the pairing is the plain sum of products χ(f,g)ψ(f,g) over |G|; it should conjugate one factor (for C₃ and a nontrivial character in degree e the printed sum is 0, not 1); affects a stated result.
- **Error** in D at §3.5, the definition of A(H,F,γ,ε), printed p. 19: the source says the product of two spanning elements carries a delta on the chosen group elements g, g′; it should compare cosets gH and transport the second factor by the H-element relating them; affects a stated result.
- **Error** in D at Corollary 4.1.2 and its proof, printed p. 25: the source says y acts on e_x by ε_x(y), giving the ratio γ(x,y)/γ(y,x); by Proposition 3.4.2 and (10) it should be ε_y(x) = γ(y,x)/γ(x,y); affects a stated result.
- **Misprint** in D at Lemma 3.4.3, printed p. 18: the source says the second condition ends with ε′ evaluated at g; it should be evaluated at f; affects nothing.
- **Misprint** in D at §4.2, the list of simple labels, printed p. 27: the source says the label ((123),π₀) twice; it should list π₀, π₁, π₂; affects nothing.

## For the human reviewers

- **Scope.** The layers rest on one article, [D], cited by its arXiv number only; [EGNO] §8.27.11 (p. 273) records its classification. The layer order is that of [D] §§3.1–3.5, 4.1–4.2, with two merges.
- **Licence.** The README's last line (after the References) credits two AI tools for its preparation; whether that line belongs in a roadmap, and what it implies for provenance, is yours to decide.
