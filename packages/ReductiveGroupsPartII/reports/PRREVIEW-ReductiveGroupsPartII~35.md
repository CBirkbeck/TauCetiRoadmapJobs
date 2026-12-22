# Review of ReductiveGroupsPartII (pull request #7669 at 5f649e2)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 224 changed lines since `8c9484b`. I recomputed the new section RG2.5.3 (twisting elements, the canonical `G_m`-extension, its dual and the C-group) statement by statement, compared it with Buzzard–Gee §§5.2–5.3, and checked its suppliers and library declarations. Every statement and Check holds as written, so there is no finding and the verdict is accepted. The three small corrections and one format note of the previous review of this same head still apply; none blocks, and nothing is left for a human to decide.

## Previous findings

- none: the previous review of this folder, at this same head, raised no finding. Its three small corrections and its format note were checked again and are repeated below, since the text has not changed.

## C01 — The exclusion of "the dual embedding `Ĝ ↪ Ĝ̃` of a z-extension" also covers a map that RG2.5.3 constructs

A reader of Scope and ownership (lines 7300–7305) meets `Ĝ̃` first as the dual of the canonical extension, which the roadmap owns, and then as the dual of a z-extension, whose dual embedding over `ℤ` it says it does not own. The two can be the same map. For `G = PGL_2` the canonical extension is `GL_2 → PGL_2` (Check `canonicalExtension_pgl_2`), and RG2.1 lists `GL_2 → PGL_2` as a z-extension (Check `gl2_pgl2`). Yet parts (3) and (4) of *dual-of-canonical-extension* construct its dual embedding `SL_2 → GL_2` as a morphism of `ℤ`-group schemes.

The opening of Layer RG2.5 has the same exclusion. In both places this would keep the intended scope: "nor, for an arbitrary z-extension, the dual embedding `Ĝ ↪ Ĝ̃` as a morphism of `ℤ`-group schemes (RG2.5.3 constructs it for the canonical `G_m`-extension)".

## C02 — Some of what RG2.5.3 uses is missing from two lists of needs

An implementer who schedules work from these lists would miss prerequisites. Part (3) of *twisting-element* argues through `G_der` and the torus `G/G_der` (lines 6958–6964). ReductiveGroups §6.1 supplies the derived group and §3.3 the quotient, but the *Needs:* line of that paragraph names only §§4.2 and 7.2. Adding §§3.3 and 6.1 there would match the route; *canonical-gm-extension* already lists both.

The layer's Dependencies paragraph also predates the section. It names only layers 7 and 9 of ReductiveGroups, and none of the Tau Ceti declarations on `2ρ` and `2ρ^∨` that RG2.5.3 cites. It would gain ReductiveGroups §§3.3, 4.2 and 6.1 and those declarations.

## C03 — Buzzard–Gee's Proposition 5.3.3 is about the dual group over `ℚ̄`, not over `ℚ̄_p`

Line 7086 cites "[Buzzard–Gee], Proposition 5.3.3 and its proof, pp. 32–33, over `ℚ̄_p`". Section 2 of that paper announces that its L-groups are over `ℚ̄`, takes `Ĝ` to be a connected reductive group over `ℚ̄`, and Proposition 5.3.3 names no other field. The README itself says `ℚ̄` in *langlands-dual-group*. Both fields are algebraically closed of characteristic 0, so no statement changes; writing "over `ℚ̄`" would match the source.

## N01 — The new Check labels are in code font, so they read as Lean declarations

Labels such as `twistingElement_gl_n`, `canonicalExtension_pgl_3` and `cGroup_pgl_2` are declared nowhere. Italics, which the layer already uses for *finiteLGroup_F2* and *transpose_antiHom*, would mark them as names of Checks.

## Questions for the author

- [Springer] 2.15 is cited as "(a), p. 11" and "(b) and (e), pp. 10–11" in RG2.5.3, while *dual-isogenies-and-products* puts (b), (e) and (f) on p. 11. If (a) is on p. 11, then (b) and (e), which follow it, cannot begin on p. 10. Which page is right? What stopped me: I found no legal copy of the article.

## Verified sound

| Statement | Instances tried | Values computed (text / independent) | Result | Change |
|---|---|---|---|---|
| *twisting-element*, definition and (1) | `GL_3`, `GL_2` | `δ = (1,0,−1)`, pairings 1, 1, integral / `δ = (½,−½) ∉ ℤ²` | holds | none |
| *twisting-element* (2), (3) | `GL_2` | twisting elements `(1,0)+c(1,1)`; differences `c·det`; `X^*(GL_2)_K = ℤ·det` | holds | none |
| `twistingElement_gl_n` | `n = 1, 2, 3` | `θ_k − θ_{k+1} = 1` gives `(a, a−1, …)`; `δ` integral for `n = 1, 3`, not `2` | holds | none |
| `twistingElement_pgl_2` | `PGL_2`, `SL_2` | `⟨kα, α^∨⟩ = 2k ≠ 1`; `SL_2`: `⟨ϖ, α^∨⟩ = 1`, so `ϖ` alone | holds | none |
| `twistingElement_torus` | norm-one torus | `γ = −1` on `ℤ`: fixed lattice `{0}`, and `0` is twisting | holds | none |
| `twistingElement_unitary` | `n = 1, …, 6` by enumeration | text `2a = n−1`; found `a = 0, –, 1, –, 2, –` | holds | none |
| *canonical-gm-extension* (1) | `PGL_2`, torus | kernel of `G^1 → G^ad` is `(Z^sc × G_m)/Z^sc ≅ G_m`; torus: `T × G_m` | holds | none |
| *canonical-gm-extension* (2) | `PGL_2`, `G̃ = GL_2` | text `{(k,m) : m ≡ k (2)}`; `GL_2`: `(a,b) ↦ (a−b, a+b)`, same lattice, index 2 | holds | none |
| *canonical-gm-extension* (3) | general, `PGL_2` | `⟨(δ,½),(0,2)⟩ = 1`; `2(δ,½) = (2δ,1)`; `PGL_2`: `(1,−1)+(1,1) = 2(1,0)` | holds | none |
| *canonical-gm-extension* (4) | `SL_2`, `PGL_2` | `SL_2`: `r = (0,½)`, `(g,λg) ↦ λ`; `PGL_2`: `det^k(λ) = λ^{2k} ≠ λ` | holds | none |
| `canonicalExtension_torus`, `canonicalExtension_sl_2` | tori, `SL_2` | `δ = 0`, `X^*(T̃) = X^* ⊕ ½ℤ`; `SL_2 ×_{PGL_2} GL_2 = {(g,λg)}` | holds | none |
| `canonicalExtension_pgl_2` | `PGL_2` | `λh = 1` forces `λ = ±1`, `h = λ⁻¹`: kernel `{(z,z)}`; `det(λh) = λ²` | holds | none |
| `canonicalExtension_pgl_3` | `PGL_3` | `2δ` on fundamental coweights `2, 2`, even; order-2 quotient leaves kernel `μ_3 × G_m` | holds | none |
| *dual-of-canonical-extension* (1) | `GL_2` | `ε(−1) = −1` central; `(e_1−e_2)∘(1,−1) = u²`, height 1 | holds | none |
| *dual-of-canonical-extension* (2), (3) | general | `ζ^{⟨2δ,μ⟩+m} = 1` on the sublattice, quotient `ℤ/2`; `d∘θ̃` has degree `⟨θ̃,ι⟩ = 1` | holds | none |
| *dual-of-canonical-extension* (4), (5) | `PGL_2` over `ℤ/n`, `n = 2,3,5,7,8,9,12` | `ℤ/8`: image `384·4/4 = 384`, times 4 classes `= 1536 = |GL_2(ℤ/8)|`; all seven agree | holds | none |
| `dualCanonical_gl_n` | general `n` | `(ζ^{n−1}, ζ) ↦ ζ^{2(n−1)} = 1`; kernel `z² = 1`, `g = z^{n−1}` | holds | none |
| `dualCanonical_pgl_2`, `dualCanonical_sl_2` | over `ℚ` | `det(zg) = z²`, so `diag(2,1)` is missed; `SL_2`: `2δ = 2ϖ`, `ε = 1` | holds | none |
| `dualCanonical_product` | `G_1 × G_2` | dimensions `d_1+d_2+1` on both sides; kernel `(ε_1(ζ), ε_2(ζ), ζ)` | holds | none |
| *c-group* (1)–(3), (5) | `PGL_2`, products | `ker(d, pr) = SL_2(R)`; conjugation fixes `det`; fibre product over `R^× × Γ` | holds | none |
| *c-group* (4) | `SL_2 → PGL_2` | dual `GL_2 → PGL_2 × G_m`, `h ↦ ([h], det h)`; `d'` composed is `det = d` | holds | none |
| *c-group* (6), `cGroup_pgl_2` | `k = ℂ` | `(g,γ,z) ↦ (zg,γ)` kills `((−1,1),−1)`; `θ̃(z) = diag(z,1)`, `det = z` | holds | none |
| `cGroup_gl_n`, `cGroup_torus` | `n = 2`, tori | `(g,z) ↦ (zg, z²)`, `d = z²`; torus: `ε = 1`, `(t,z) ↦ (t,z²)` | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| RG2.5.3 (*twisting-element*) | ReductiveGroups §4.2 | yes, on `main` | yes: characters as an anti-equivalence with Galois modules | |
| RG2.5.3 (*twisting-element*) | ReductiveGroups §7.2 | yes | yes: root datum, bases, absolute root datum with Galois action | |
| RG2.5.3 (*canonical-gm-extension*) | ReductiveGroups §3.3 | yes | yes: quotients by normal closed subgroups, nonreduced ones included | |
| RG2.5.3 (*canonical-gm-extension*) | ReductiveGroups §4.2 | yes | yes | |
| RG2.5.3 (*canonical-gm-extension*) | ReductiveGroups §6.1 | yes | yes: the centre, of multiplicative type; central isogenies | |
| RG2.5.3 (*canonical-gm-extension*) | ReductiveGroups §9D.5 | yes | yes: simply connected and adjoint forms, their kernels and base change | |
| RG2.5.3 (*dual-of-canonical-extension*) | ReductiveGroups §9B.2 | yes | yes: the central isogeny of `ℤΦ ⊂ Λ ⊂ X` with kernel `D(X/Λ)` | |
| RG2.5.3 (*dual-of-canonical-extension*) | ReductiveGroups §9D.1 | yes | yes: `M ↦ D_S(M)` fully faithful over a connected base | |
| RG2.5.3 (*c-group*, prose, not a need) | SmoothRepresentationsOfLocalGroups SR.4.2 | yes | yes: `(L-group × G_m)/⟨(Σ*(−1), −1)⟩`, characteristic not `p` or 2 | its `Σ*(−1)` is `e_G` |

- Source locators: 6 Buzzard–Gee locators read in the text (Definition 5.2.1; §5.2, pp. 28–29; Propositions 5.3.1 and 5.3.3; Definition 5.3.2; the character `ξ`, p. 32); all match apart from C03. 2 [Springer] locators not readable. No target of the seeded sample falls in the changed or affected text.
- Library declarations opened at the pin: in `TauCeti/LinearAlgebra/RootSystem/Weyl/Vector.lean`, `twoWeylVector` (line 122), `coroot'_twoWeylVector` (154), `smul_twoWeylVector_sub_twoWeylVector` (241), `smul_two_smul_sub_twoWeylVector_of_forall_coroot'_eq_one` (280); in `TauCeti/Algebra/AlgebraicGroup/SplitTorus/RootDatum/TwoWeylCocharacter.lean`, `twoWeylCocharacter` (71) and `charPoints_comp_cocharPoints_twoWeylCocharacter` (142); Mathlib `RootPairing.Base`, `SemidirectProduct.map`, `SemidirectProduct.rightHom`.
- Cross-roadmap citations resolved: 9, all on `main`. No id the README cites is dropped by an open pull request.
- Automatic checks: all passed. Dependency check rerun: `depcheck: 71 roadmaps, 260 edges, 0 problem(s)`. Section check rerun: `sections: 0 finding(s) against 8c9484b1fba1`.
- Elaboration: `TauCetiRoadmap/ReductiveGroupsPartII/Suggested.lean`, which the change does not touch, gives 11 `sorry` warnings and no error. Nothing outside the folder changes. No layer or item is removed or renumbered, and no fingerprint changes.
- Filed text: none found.
- Downstream use: a C-group-valued Galois parameter in the form of Buzzard–Gee's conjecture (from the description), 4 clauses: target `^CG` → *c-group*; projection to `Γ` → *l-group*; character `d` → *c-group*; cyclotomic condition on `d` → the parameter roadmaps, excluded by this one's scope.

Overlap check: read ReductiveGroupsPartIII, AdelicAlgebraicGroups, HeckeStacksAndLocalShtukasPartII and ReductiveGroups; nothing in them shares the new objects (ReductiveGroups assigns dual and L-groups to RG2.5). A search of `main` and the open heads finds the C-group only in SmoothRepresentationsOfLocalGroups SR.4.2, the special case that *c-group* (6) generalizes; RG2.5.3 owns the general object.

Source independence: changed passages only; 8 passages compared with 1 source ([Buzzard–Gee]: the definition of a twisting element, `θ − δ`, the construction, the canonical element, the splittings, `ξ`, the dual kernel, the C-group), none shared beyond formulas and short definitions; largest share in the change [Buzzard–Gee], 6 of 8 locators; contents not compared, since no layer is added, removed or reordered.

Research link: RG2.5.3 states the twisting elements, canonical extension and C-group of Buzzard–Gee (2014), §§5.2–5.3, in which they formulate their conjecture attaching Galois representations to C-algebraic automorphic representations. SmoothRepresentationsOfLocalGroups SR.4.2 uses the same quotient for the canonical Satake isomorphism. This rests on the README and on Buzzard–Gee, which I read.

Scope: mainstream mathematics — the added notions and results are Buzzard–Gee, LMS Lecture Note Series 414 (CUP, 2014), 135–187, venue as the README gives it (the arXiv record has no journal reference; the publisher's page was not reached); the authors are not the pull request's author; field: algebraic groups and the Langlands programme.

## Not verifiable

- [Springer] 2.15 (a), and (b) and (e): the sources service found no legal copy (the AMS page refused access). The facts they support were derived instead: characters of `G` are those vanishing on the saturated coroot lattice, and `X^*(T^ad) = Q`, `X^*(T^sc) = P`, `X^*(Z^sc) = P/Q`.
- The published venue of Buzzard–Gee: taken from the README; the publisher's page was not read.
- The description's statement that every definition needed for `GL_n` is on `main` concerns other roadmaps and was not checked.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- none
