# Review of ReductiveGroupsPartII (pull request #7669 at 5f649e2)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 224 changed lines since `8c9484b`. I checked the new section RG2.5.3 (twisting elements, the canonical `G_m`-extension, the dual `Ĝ̃ = (Ĝ × G_m)/μ_2` and the C-group) statement by statement on `GL_n`, `SL_2`, `PGL_2`, `PGL_3`, tori, unitary groups and products, over `ℚ`, `ℂ` and `𝔽_2`; its six Buzzard–Gee locators against the arXiv text; its eight supplier citations; and its six Tau Ceti declarations at the pin. Every statement and Check holds as written, so there are no findings. The verdict is accepted, with three small corrections and one format note, none of them blocking (one sentence of Scope and ownership now overlaps the new section, some needs are not listed, and the field of one source is misattributed); nothing is left for a human to decide.

## Previous findings

- none: the previous review of this folder (pull request #6701 at `e1411a3`) raised no finding, small correction or format note.

## C01 — The exclusion of "the dual embedding `Ĝ ↪ Ĝ̃` of a z-extension" now also covers a map that RG2.5.3 constructs

In Scope and ownership (lines 7300–7304), `Ĝ̃` first names the dual of the canonical extension. Two lines later it names the dual of a z-extension, and the sentence says the roadmap does not own that dual embedding. Sometimes the canonical extension is itself a z-extension, so the sentence excludes a map the roadmap now owns. Take `G = PGL_2`. Its canonical extension is `GL_2 → PGL_2` (`canonicalExtension_pgl_2`). The kernel `G_m` is an induced torus and the derived group `SL_2` is simply connected, so this is a z-extension in the sense of RG2.1 *z-extension* (line 2297). Yet *dual-of-canonical-extension* (3)–(4) constructs its dual embedding `ĵ : SL_2 → GL_2` as a morphism of `ℤ`-group schemes.

The layer's opening paragraph (lines 6557–6558) has the same exclusion. A wording that keeps the intended scope, in both places: "nor, for an arbitrary z-extension, the dual embedding `Ĝ ↪ Ĝ̃` as a morphism of `ℤ`-group schemes (RG2.5.3 constructs it for the canonical `G_m`-extension)".

## C02 — Some of RG2.5.3's needs are not listed in two places

The layer's Dependencies paragraph (lines 7215–7220) still names only ReductiveGroups layers 7 and 9 and the older Tau Ceti declarations. RG2.5.3 also uses ReductiveGroups §§3.3, 4.2, 6.1, 9D.1 and 9D.5, which lie outside those two layers. It also cites the Tau Ceti declarations `TauCeti.twoWeylVector`, `TauCeti.coroot'_twoWeylVector`, `TauCeti.smul_twoWeylVector_sub_twoWeylVector`, `TauCeti.smul_two_smul_sub_twoWeylVector_of_forall_coroot'_eq_one`, `RootPairing.twoWeylCocharacter` and `RootPairing.charPoints_comp_cocharPoints_twoWeylCocharacter`.

Separately, part (3) of *twisting-element* argues through `G_der` and the torus `G/G_der` (line 6960). ReductiveGroups §6.1 supplies the derived group and §3.3 the quotient. The section's *Needs:* line (lines 6970–6973) lists only §§4.2 and 7.2, while *canonical-gm-extension* lists both. Adding the missing sections to the Dependencies paragraph, and §§3.3 and 6.1 to that *Needs:* line, would make the bookkeeping match the routes.

## C03 — Buzzard–Gee's Proposition 5.3.3 is about the dual group over `ℚ̄`, not over `ℚ̄_p`

At line 7086 the README cites "[Buzzard–Gee], Proposition 5.3.3 and its proof, pp. 32–33, over `ℚ̄_p`". Buzzard–Gee take `Ĝ` to be a connected reductive group over `ℚ̄` (§2.1, p. 5). The README says the same in *langlands-dual-group* (line 6630), and Proposition 5.3.3 (p. 32) names no other field. Both fields are algebraically closed of characteristic 0, so no statement changes. Writing "over `ℚ̄`" would match the source and the rest of the layer.

## N01 — The new Check labels are in code font, so they read as Lean declarations

Labels such as `twistingElement_gl_n`, `canonicalExtension_pgl_3`, `dualCanonical_product` and `cGroup_pgl_2` are written in code font, and so are the in-text pointers "(`twistingElement_unitary`)" and "(`dualCanonical_product`)". They therefore read as declarations, but `Suggested.lean` declares none of them. The layer already sets some labels in italics (*finiteLGroup_F2*, *transpose_antiHom*); italics here would mark these as names of Checks.

## Questions for the author

- [Springer] 2.15 is cited as "(a), p. 11" (line 6962) and as "(b) and (e), pp. 10–11" (line 6998). Since (b) and (e) follow (a), they cannot start on p. 10 if (a) is on p. 11. Line 6920 also puts (b) on p. 11. Should line 6998 read p. 11, or is (a) on p. 10? What stopped me: I found no legal copy of the Corvallis article.

## Verified sound

| Statement | Instances tried | Values computed (text / independent) | Result | Change |
|---|---|---|---|---|
| *twisting-element*, definition and (1) | `GL_3`, `GL_2` | `δ = (1,0,−1)`: pairings 1, 1, integral, so twisting / `δ = (½,−½) ∉ ℤ²`: not twisting | holds | none |
| *twisting-element* (2), (3): a torsor under `X^*(G)_K` | `GL_2` | twisting elements `(1,0)+c(1,1)`; differences `c·det`; `X^*(GL_2)_K = ℤ·det` | holds | none |
| `twistingElement_gl_n` | `n = 2, 3` | `θ_k − θ_{k+1} = 1` gives `(a, a−1, …)`; `δ` integral only for `n = 3` | holds | none |
| `twistingElement_pgl_2` | `PGL_2`, `SL_2` | `⟨kα, α^∨⟩ = 2k ≠ 1`; `SL_2`: `⟨ϖ, α^∨⟩ = 1`, `X^*(SL_2) = 0`, so `ϖ` is unique | holds | none |
| `twistingElement_torus` | norm-one torus, `γ = −1` on `ℤ` | `Δ = ∅`; fixed lattice `{0}`; `0` is twisting | holds | none |
| `twistingElement_unitary` | `n = 2, 3` | `n=2`: `γθ = (1−a, −a) = θ` forces `2a = 1`, none; `n=3`: `a = 1`, `θ = (1,0,−1) = δ` | holds | none |
| *canonical-gm-extension* (2): the lattice `X_*(T̃)` | `PGL_2`, `G̃ = GL_2` | text `{(k,m): m ≡ k}`; `GL_2` cocharacter `(a,b) ↦ (a−b, a+b)` gives the same lattice | holds | none |
| *canonical-gm-extension* (3): `2θ̃ = 2δ∘c + ξ` | `PGL_2` | `α∘c + det = (1,−1)+(1,1) = (2,0)`, so `θ̃ = (1,0)`; `⟨θ̃, ι⟩ = ⟨(1,0),(1,1)⟩ = 1` | holds | none |
| *canonical-gm-extension* (4): splittings ↔ twisting elements | `SL_2`, `PGL_2` | `SL_2`: `θ̃ − (ϖ,0)` is `(g, λg) ↦ λ`; `PGL_2`: `det^k(λ·1) = λ^{2k} ≠ λ`, no splitting | holds | none |
| `canonicalExtension_torus` | torus | `δ = 0`, `G^1 = G_m`, `G̃ = T × G_m`; `θ̃` is the projection; the splittings are `(−t, 1)` | holds | none |
| `canonicalExtension_pgl_3` | `PGL_3` | `ρ = α_1+α_2 ∈ Q`; quotient by `⟨(1,−1)⟩` maps onto `PGL_3` with kernel `μ_3 × G_m` (3 components) | holds | none |
| *dual-of-canonical-extension* (1) | `GL_2` | `ε(−1) = diag(−1,−1)` central; root `e_1−e_2` composed with `(1,−1)` is `u ↦ u²` | holds | none |
| *dual-of-canonical-extension* (2): kernel `(2δ,1)(μ_2)` | general | for `(μ,m) ∈ X_*(T̃)`: `ζ^{⟨2δ,μ⟩+m} = ζ^{even} = 1`; the injection `μ_2 →` kernel has order 2 | holds | none |
| *dual-of-canonical-extension* (4), (5): sequence of points | `PGL_2` over `ℚ`, `𝔽_2` | `diag(2,1)`: `d = 2 ∉ ℚ^{×2}`; over `𝔽_2`: `|SL_2(𝔽_2)| = 6 = |GL_2(𝔽_2)|`, `μ_2(𝔽_2) = 1` | holds | none |
| `dualCanonical_gl_n` | `n = 2` | `(ζg, ζz) ↦ ζ²zg = zg`; kernel `(−1,−1) = (e_G, −1)`, `e_G = (−1)^{n−1} = −1` | holds | none |
| `dualCanonical_pgl_2`, `dualCanonical_sl_2` | `SL_2 × G_m`, `PGL_2 × G_m` | `zg` has determinant `z²`; `ε = 1` for `SL_2` since `2δ = 2ϖ ∈ 2X^*` | holds | none |
| `dualCanonical_product` | `G_1 × G_2` | kernel of `[(g_1,g_2,z)] ↦ ([(g_1,z)],[(g_2,z)])` is `(ε_1(ζ), ε_2(ζ), ζ)`; onto after `ζ`-correction | holds | none |
| *c-group* (1), (4) | `PGL_2`; isogeny `SL_2 → PGL_2` | `ker(d, pr) = SL_2(R)`; dual `GL_2 → PGL_2 × G_m`, `h ↦ ([h], det h)`, `d'` composed is `det = d` | holds | none |
| *c-group* (6), `cGroup_pgl_2` | `k = ℂ` | `(g, γ, z) ↦ (zg, γ)` kills `((−1,1),−1)`; `θ̃ = z ↦ diag(z,1)`, `det = z` | holds | none |
| Scope clause on z-extensions (C01) | `PGL_2` | `GL_2 → PGL_2`: induced-torus kernel, `SL_2` simply connected (a z-extension); RG2.5.3 builds `ĵ: SL_2 → GL_2` over `ℤ` | overlap | C01 |
| [Buzzard–Gee] Definition 5.2.1, p. 28; §5.2, pp. 28–29 | Buzzard–Gee lines 1388, 1401–1408 | Galois-stable, simple-coroot pairing 1; `θ − δ ∈ ½X^*(S′)` on printed p. 29 | matches | none |
| [Buzzard–Gee] Proposition 5.3.1, pp. 30–31; Definition 5.3.2, p. 32; Proposition 5.3.3, pp. 32–33 | lines 1472–1547, 1555, 1573–1596 | push-out, pull-back, `θ`, bijection of splittings; `^CG = ^LG̃`; `ξ = λ²`, kernel `(e, −1)` | matches; field slip | C03 |
| *dual-isogenies-and-products* (1), as the change uses it | `Z = ι(μ_2) ⊂ G̃` | kernel character group `(X_* ⊕ ℤ)/X_*(T̃) ≅ ℤ/2`, so the kernel is `μ_2` | consistent | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| RG2.5.3 (*twisting-element*) | ReductiveGroups §4.2 | yes, on `main` | yes: multiplicative type, pinned finite Galois descent | |
| RG2.5.3 (*twisting-element*) | ReductiveGroups §7.2 | yes | yes: the absolute root datum with Galois action | |
| RG2.5.3 (*canonical-gm-extension*) | ReductiveGroups §3.3 | yes | yes: quotients by normal subgroups and their exact sequences | |
| RG2.5.3 (*canonical-gm-extension*) | ReductiveGroups §4.2 | yes | yes | |
| RG2.5.3 (*canonical-gm-extension*) | ReductiveGroups §6.1 | yes | yes: the centre and central isogenies | |
| RG2.5.3 (*canonical-gm-extension*) | ReductiveGroups §9D.5 | yes | yes: simply connected and adjoint forms with their kernels | |
| RG2.5.3 (*dual-of-canonical-extension*) | ReductiveGroups §9B.2 | yes | yes: central isogeny for `ℤΦ ⊂ Λ ⊂ X` with kernel `D(X/Λ)` | |
| RG2.5.3 (*dual-of-canonical-extension*) | ReductiveGroups §9D.1 | yes | yes: `M ↦ D_S(M)` fully faithful over a connected base | |
| RG2.5.3 (*c-group*, prose, no need) | SmoothRepresentationsOfLocalGroups SR.4.2 (*c-group-formulation*) | yes | yes: `(L-group × G_m)/⟨(Σ*(−1), −1)⟩`, characteristic ≠ `p`, 2 | `Σ*(−1)` is the root sum at `−1` |

- Source locators: 6 Buzzard–Gee locators checked against arXiv v3, whose page markers match the printed pages; 2 [Springer] locators not readable (below).
- Library declarations opened at the pin: the four `TauCeti.*Weyl*` declarations in `TauCeti/LinearAlgebra/RootSystem/Weyl/Vector.lean`; `RootPairing.twoWeylCocharacter` and `RootPairing.charPoints_comp_cocharPoints_twoWeylCocharacter` in `TauCeti/Algebra/AlgebraicGroup/SplitTorus/RootDatum/TwoWeylCocharacter.lean`. The latter is applied to `Ψ_0(G)^∨`, so `2ρ^∨` there is `2δ`. Also Mathlib `RootPairing.Base`, `SemidirectProduct.map` and `SemidirectProduct.rightHom`.
- Cross-roadmap citations resolved: 8 on `main`; the 6 internal labels exist; no id the change cites is dropped by an open pull request.
- Automatic checks: all passed. Dependency check: `depcheck: 66 roadmaps, 234 edges, 0 problem(s)`, with no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 8c9484b1fba1`. The note on the bare `import Mathlib` is not a remark.
- Elaboration: `lake env lean` on `TauCetiRoadmap/ReductiveGroupsPartII/Suggested.lean` gives 11 `sorry` warnings and no error; the change does not touch the file. No file outside the folder changes, and `metadata.toml` keeps `core = true`.
- Record: no layer or item is removed or renumbered (7 layers at the merge base and at the head), and no unit's fingerprint changes.
- Filed text: none found.
- Downstream use: Buzzard–Gee Conjecture 5.3.4's `ρ : Gal → ^CG(ℚ̄_p)` with `pr∘ρ = id` and `d∘ρ` cyclotomic, 5 clauses: `^CG(ℚ̄_p)` → *c-group*; `pr` → *l-group*; `d` → *c-group*; `Ĝ̃`-conjugacy and `ξ̂` → *dual-of-canonical-extension* (2)–(3) with `ξ = (0,1)`; the cyclotomic condition → the parameter roadmaps, outside this one by its scope.

Overlap check: I read ReductiveGroupsPartIII, AdelicAlgebraicGroups and HeckeStacksAndLocalShtukasPartII on `main`, and ReductiveGroups at the open heads. I also searched every roadmap on `main` and at the open heads for C-groups and twisting elements. SmoothRepresentationsOfLocalGroups SR.4.2 states the special case that *c-group* (6) generalizes; RG2.5.3 owns the general object, and SR is its consumer. AutomorphicFormsOnReductiveGroups uses twisting elements only as a hypothesis. Nothing else is shared.

Source independence: changed passages only; 11 passages compared with 1 source (the six locator passages plus *twisting-element* (3), *canonical-gm-extension* (1), *dual-of-canonical-extension* (4), *c-group* (1)–(3) and `twistingElement_unitary`), none shared beyond formulas and the dozen-word definitions; largest share [Buzzard–Gee], 6 of 8 locators in the change; contents not compared, since no layer is added, removed or reordered.

Research link: RG2.5.3 states the twisting elements, canonical extension and C-group of Buzzard–Gee (2014), §§5.2–5.3. Their Conjecture 5.3.4 attaches C-group-valued Galois representations to C-algebraic automorphic representations. SmoothRepresentationsOfLocalGroups SR.4.2 on `main` uses the same quotient for the canonical Satake isomorphism. This rests on the README and Buzzard–Gee, which I read.

Scope: mainstream mathematics — the added notions and results are Buzzard–Gee, LMS Lecture Note Series 414 (CUP, 2014), 135–187, venue as the README gives it (the arXiv record has no journal reference; the publisher's page was not reached); the authors are not the pull request's author; field: algebraic groups and the Langlands programme.

## Not verifiable

- [Springer] 2.15 (a), p. 11, and 2.15 (b) and (e), pp. 10–11: the sources service found no legal copy (the AMS page of the Corvallis volume refused access). Instead I checked the facts they support by computation: characters of `G` vanish on the saturated coroot lattice, and `X^*(T^ad) = Q`, `X^*(T^sc) = P`, `X^*(Z^sc) = P/Q`.
- The published venue of Buzzard–Gee: the arXiv record has no journal reference, and I did not reach the publisher's page.
- The description's sentence that every definition needed for `GL_n` is on `main` concerns other roadmaps and the sibling pull requests, which this review does not read. The sentence that the three can merge in any order holds on this side: this README cites no id that only an open pull request defines.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- none
