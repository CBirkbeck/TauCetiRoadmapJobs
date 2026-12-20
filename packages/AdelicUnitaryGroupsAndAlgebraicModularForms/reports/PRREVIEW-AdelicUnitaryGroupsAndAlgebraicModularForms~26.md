# Review of AdelicUnitaryGroupsAndAlgebraicModularForms (pull request #7292 at c2639da)
Folder: `TauCetiRoadmap/ShortGRH/AdelicUnitaryGroupsAndAlgebraicModularForms/`
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 64 changed lines since `ead5979`. The five changed passages (the new route of 1.1, the route and needs of 1.4, the definition and needs of 6.1, the route and needs of 6.3, and the three new lines of the list of results taken from other roadmaps) were read against the supplier sections they now cite, all of which exist and state what is used. One finding: the rewritten definition of the forms of level `(K, χ)` in 6.1 asserts that every vector with `φ(gk) = χ(k)φ(g)` is fixed by a compact open subgroup of `ker χ`, which is false for a character with non-open kernel and leaves open whether the forms are required to be smooth. There are three small corrections and one format note, none blocking; nothing is left for a human to decide.

## R01 (P2) — In 6.1, "Every such vector is fixed by a compact open subgroup of `ker χ`" is false when `ker χ` is not open, and the sentence leaves open whether a form of level `(K, χ)` must have open stabiliser

The rewritten bullet of 6.1 (lines 1423–1430) says: "its `χ`-eigenspace consists of the vectors satisfying `φ(gk) = χ(k)φ(g)`. Every such vector is fixed by a compact open subgroup of `ker χ`, so this is a subspace of the same smooth carrier." On `main` the forms of level `(K, χ)` were, by definition, forms with open stabiliser that satisfy the `χ`-condition. The new text can be read in two ways, and the two give different spaces. If "the vectors" are vectors of the space with open stabiliser, the last clause is true by definition and the middle sentence still fails for the zero vector whenever `ker χ` is not open (it then contains no open subgroup). If "the vectors" are all functions with the two covariances, and smoothness is being deduced, the deduction is false: take `E = ℚ(i)`, `n = 1`, trivial weight (`W = ℂ`, `ρ = 1`), `K` the maximal compact subgroup of `G_f`, so `Γ ∩ K = μ₄`. The quotient `K/μ₄` maps onto `(ℤ/2)^ℕ` through the components at the inert primes `p ≡ 7 (mod 8)` (the norm-one group of `𝒪_E/p` is cyclic of order `p + 1`, and `(p + 1)/4` is even), so a non-principal ultrafilter gives a character `χ` of `K`, trivial on `μ₄`, with non-open kernel. The function `φ(γk) = χ(k)` on `ΓK`, `0` elsewhere, is well defined, left `Γ`-invariant and satisfies `φ(gk) = χ(k)φ(g)` (the group is abelian), and its stabiliser meets `K` in `ker χ`, which is not open. So under the second reading the space is at least one-dimensional and not inside the smooth carrier, while under the first (and on `main`) it is `0`. 6.3 (b) quantifies over every character `χ` of an open `K`, with no continuity, and the consumers (GaloisRepresentationsOfUnitaryEigenforms, WeilRepresentationsOnBanachSpacesOfData) cite 6.1 for forms with open right stabiliser, so the definition has to say which.

The smallest change: say that the `χ`-eigenspace is taken inside the space with open stabiliser ("the forms of level `(K, χ)` are the vectors of that space with `φ(gk) = χ(k)φ(g)`"), and replace the middle sentence by what the route of 6.3 already says correctly: a nonzero such form exists only when `ker χ` is open, and it is then fixed by a compact open subgroup of `ker χ`.

## C01 — The rewritten bullet of 6.1 no longer names the "algebraic modular form of weight `(κ, e)`" or the "forms of level `(K, χ)`", which the later sections use

On `main` the bullet opened "An *algebraic modular form of weight `(κ, e)`* on `V` is a function `φ : G_f → W` …" and ended "the forms of level `(K, χ)` are those with …". The head opens with an instruction ("Use Gross's rational coefficient model …"; "these are the forms in that model", with no antecedent for "these") and calls the second space "its `χ`-eigenspace". 6.2, 6.3 (b), (d), 6.4 (a) and 8.6 (a) still say "algebraic forms of weight `(κ, e)`", "forms of level `(K, χ)`" and "forms of level `K`", and other roadmaps cite 6.1 for them, so a reader who looks the terms up finds no sentence that defines them. Keeping the two italic terms in the new bullet ("An *algebraic modular form of weight `(κ, e)`* on `V` is an element of the directed union …; the *forms of level `(K, χ)`* are …") restores this without changing the choice of carrier.

## C02 — The paragraph "Origin and method" of the conventions no longer describes 1.1 and 6.3

That paragraph (lines 133–147) says every section of Layers 1–7 that states something carries `*Method of the formal proof:*`, and that a `*Proof route:*` paragraph "after the method" gives the derivation. At this head 1.1 carries `*Proof route on a homogeneous space:*` before a paragraph now headed `*Method of the source proof:*`, and 6.3 has no method paragraph at all: its text, including the arguments for (c) and (d) that record the formal proof, stands under `*Proof route:*`. In 1.1 "the source integrates on the ambient space" also leaves it unclear which source is meant, since the *Origin* just above names Kallenberg, Gentner–Last and Bourbaki while the sentence is about `[ShortProof]` (the rest of the paragraph still says "the formal proof"). Either keep the label `*Method of the formal proof:*` on these two paragraphs (in 6.3, on the part that records the formal proof), or adjust the conventions paragraph to the labels used.

## C03 — The new route of 1.1 applies the quotient measure of AnalyticNumberTheoryPartII §5.3k "in (d)", but (d) is stated for discrete subgroups to which §5.3k does not apply

"Apply its Weil formula and ordinary unfolding in (d) and (f)" (lines 163–166). §5.3k needs the modular characters of `G` and `H` to agree on `H`; (d) is stated for any discrete `Γ` and a left Haar measure. In the group of maps `x ↦ ax + b`, `a > 0`, with `Γ = {x ↦ 2^k x}`, the modular character takes the value `2` or `1/2` at the generator, so §5.3k gives no measure on `Γ\G`, while (d) holds there with the fundamental domain `1 ≤ a < 2`; the `*Proof route:*` (d) further down proves it that way, and the closing paragraph of 1.1 already says §5.3k gives (d) "for unimodular `G`". Nothing is unsupported, but the new paragraph reads as if §5.3k covered (d). Adding "when the modular character of `G` is trivial on `Γ`; in general by the fundamental domain, as in the route for (d) below" makes it exact.

## N01 — The needs line of 1.4 still lists Tau Ceti `DoubleCoset.multiplicity_def`, which only the removed derivation used

The new route of 1.4 (a) reads the multiplicities through AutomorphicFormsOnReductiveGroups §0.6 and `HeckeCosetModule.mul`; the declaration is no longer mentioned in the section. Drop it from the line or name it in the route.

## Verified sound

Earlier findings: the previous review of this folder read another revision (pull request #6490) and had no finding; nothing carries over.

| Statement | Instances tried | Values computed (both sides) | Result | Change |
|---|---|---|---|---|
| 6.1, forms of level `(K, χ)` (changed) | `E = ℚ(i)`, `n = 1`, trivial weight, `χ` trivial on `μ₄` with non-open kernel | main's definition: space `0`; head, read without smoothness: contains `φ = χ` on `ΓK`, stabiliser `∩ K = ker χ` not open | readings differ; middle sentence false | R01 |
| 6.1, space with open stabiliser = union of Gross's level spaces (changed) | compact open `K′ ⊂ K`; `G_f` locally profinite | fixed by `K` ⇒ fixed by `K′`; open stabiliser contains a compact open subgroup | same object as on `main` | C01 (names) |
| 6.3 (a) route: values at a representative (changed) | `γ ∈ Γ ∩ gKg⁻¹`, `k = g⁻¹γg` | `φ(γg) = ρ(γ)φ(g)`; `φ(gk) = χ(g⁻¹γg)φ(g)`; equal since `γg = gk` | condition `ρ(γ)v = χ(g⁻¹γg)v`, as stated; trivial stabilisers give `#(Γ\G/K)·dim W` | none |
| 6.3 (b) route: non-compact open `K`, arbitrary `χ` (changed) | nonzero `φ` with stabiliser `U` | `k ∈ U ∩ K` gives `χ(k)φ = φ`, so `U ∩ K ⊂ ker χ`: kernel open; then level `(K, χ) ⊂` level `K′`, `K′ ⊂ ker χ` compact open, finite-dimensional by §7.5 | true | none |
| 1.4 (a) route through §0.6 (changed) | `K = 1`; `G = S₃`, `K = {1, (01)}`, `D = K(12)K` | `K = 1`: `π(δ_g ∗ δ_h) = π(gh)`; `S₃`: `D` is 2 cosets, `(1_D ∗ 1_D)(1) = 2`, total 4 cosets, so `1_D ∗ 1_D = 2·1_K + 1_D` (eigenvalues 2, −1) | agrees with mixed-level composition of §0.6 for `(Δ, 1, K)` and `(Δ, K, K)` | none |
| 1.4, inversion against SR.1.2 (changed) | `G = ℤ`, `U = 0` | SR.1.2: right action of `[U·1·U]` is `ρ(1)⁻¹`; here left operator of `1_{−1}` is `π(−1)` | `[KgK]` there = `π(1_{Kg⁻¹K})` here, as stated | none |
| 1.1, new route applied to (d) (changed) | `ax + b` group, `Γ = ⟨x ↦ 2x⟩` | modular character at the generator `2^{±1} ≠ 1`: §5.3k not applicable; (d) holds with domain `1 ≤ a < 2` | route covers (d) only for matching modular characters | C03 |
| 8.4 (b), 8.6 (a) (cite the changed 1.4, 6.1) | level `K` compact open | `1_K ∗ H(G) ∗ 1_K` with `μ(K) = 1` in SR.1.2; `S(K, W_ι)` and `f(g) = ρ(g_p)⁻¹F(g)` in §7.4 | unchanged and still supported | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 (new route; results list) | AnalyticNumberTheoryPartII §5.3k | yes, on `main` | yes: invariant measure on `H\G`, Weil's formula for Borel and integrable `f`, unfolding for discrete `Γ` in unimodular `G` | needs matching modular characters (C03) |
| 1.1 (results list) | AdelicAlgebraicGroups §2.3 | yes, on `main` | yes: "Finite covolume forces unimodularity" | none |
| 1.4 | AutomorphicFormsOnReductiveGroups §0.6 | yes, on `main` | yes: operators of `(Δ, Γ₁, Γ₂)` on invariants over any commutative ring, mixed-level composition with the multiplicities of `HeckeCosetModule.mul` | `Γ₁ = 1` gives the coset module |
| 1.4 | SmoothRepresentationsOfLocalGroups §SR.1.2 | yes, on `main` | yes: `1_U ∗ H(G, A) ∗ 1_U` for `μ(U) = 1`, right action of `[UgU]` as the operator of `1_{Ug⁻¹U}` | none |
| 6.1 | AutomorphicFormsOnReductiveGroups §§7.4–7.5 | yes, on `main` | yes: Gross's model `F(γg) = ρ(γ)F(g)`, `F(gu) = F(g)` for `G/F` over any commutative scalar ring, restriction; automorphic realisation with the dual coefficient | hypotheses of §7.4 hold for a definite unitary group |
| 6.1 | IntegralRepresentationsOfGeneralLinearGroups §§1.1, 2.1, 2.3–2.4 | yes, at this head | yes: `ev_y` (1.1), Gram matrix (2.1), invariance under `ρ_{κ,e}(ū)` (2.3 (c)), highest coefficient (2.4 (d)) | none |
| 6.3 | AutomorphicFormsOnReductiveGroups §7.5 | yes, on `main` | yes: `S(J, M) ≃ ⊕_i M^{Γ_i}`, finite stabilisers; rational coefficients act by `ρ(γ)` | none |
| 6.3 | DiscreteSeriesCoefficientsAndAutomorphicMetrics §§7.5a, 7.5c | yes, on `main` | yes: 7.5c gives `dim S(J, M) = mass J · dim M` when every `Γ_i` is trivial (then `mass J` is the class number); the Hecke-adjoints clause of 7.5a gives `[JgJ]* = [Jg⁻¹J]` for the class-set inner product | citation untouched by the change (the needs line is only re-wrapped); 7.5a is cited in the route, as a second derivation |
| 6.3 | WeilRepresentationsOnBanachSpacesOfData §9.2 (a), (b) | yes, on `main` | yes: (a) `B(T_{w,j}v, v′) = B(v, T_{w̄,j}v′)` on spherical vectors and commutation of `T_{w,i}`, `T_{u,j}`; (b) joint eigenvectors on a finite-dimensional stable spherical subspace, for a conjugation-stable set of split places | the split places `w` with `w, w̄ ∉ S` of 6.3 (d) form a conjugation-stable set; citation untouched by the change |

- Changed passages read in full: 5 (1.1 route and method label; 1.4 route and needs; 6.1 bullet, removed comparison paragraph and new needs line; 6.3 route and needs; three lines of the results list).
- Record against the merge base: 8 layers, no heading, id or Lean declaration removed or renamed; the item of 6.1 keeps its covariance laws (C01 for its names).
- Supplier sections opened: 9 (rows above). Library declarations opened at the pin: `HeckeCosetModule.mul` (`TauCeti/NumberTheory/HeckeRing/Multiplication.lean`).
- Seeded sample: of the 15 targets, 6.3 is changed and 8.4, 8.6 cite changed text (rows above); the others lie in untouched, unaffected text. The README flags no locator as unverified; the change adds no locator into an outside source.
- Dependency check: `depcheck: 52 roadmaps, 182 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against ead597911165`.
- Elaboration: `lake env lean` on `Suggested.lean` gives only `declaration uses sorry` (line 99); the file is unchanged, no `set_option`, no sorried data. Automatic checks: all pass.
- The pull request's text against the head: title and each sentence of the description hold; the only other change in the pull request is in `TauCetiRoadmap/ShortGRH/IntegralRepresentationsOfGeneralLinearGroups/`, its own.
- Overlap check: read WeilRepresentationsOnBanachSpacesOfData, ThetaLiftChainsAndTheSeesawIdentity, GaloisRepresentationsOfUnitaryEigenforms (their citations of 1.1, 6.1, 6.3); the carrier of algebraic modular forms is owned by AutomorphicFormsOnReductiveGroups §7.4 and the Hecke action on invariants by its §0.6, both now cited here; the forms of weight `(κ, e)` on a definite space with an adelic frame stay this roadmap's. No open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only; 5 passages compared with 4 texts (AutomorphicFormsOnReductiveGroups §§0.6, 7.4, 7.5; SmoothRepresentationsOfLocalGroups §SR.1.2; AnalyticNumberTheoryPartII §5.3k), nothing shared beyond the covariance formulas; Gross (1999) not opened. Largest share of locators: `[ShortProof]`. Arrangement not compared: no layer is added, removed or reordered.

Research link: Layer 6 is Gross's algebraic modular forms (Gross 1999) on definite unitary groups over a CM field, and Layer 7 a comparison of traces for unitary groups (Labesse 2011; Harris and Labesse 2004); they supply the forms and Hecke eigenforms used by the argument of `[ShortProof]`. Rests on the README's overview and references.

Scope: mainstream mathematics — the change adds no section, target or source, so the check passes without more; the changed passages rest on Gross, Israel J. Math. 113 (1999) and Shimura (1971), venues as the README's references give them, not reopened here.

## Not verifiable

- Gross (1999) and Shimura (1971), ch. 3: not opened; the changed text adds no locator into either, and what it uses is taken from the supplier sections in the table.

## Source issues

- none

## For the human reviewers

- none
