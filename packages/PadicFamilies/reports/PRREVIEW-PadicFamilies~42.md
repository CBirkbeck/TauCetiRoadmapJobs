# Review of PadicFamilies (pull request #10603 at e1ea994)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 11 changed lines since `22d6af4`. The corrections to §§5.2 and 5.5 hold: the double-coset convention, the coset decompositions, the trace's compatibility with `T₀(p)⁺` and `e⁺`, the new Check, and the twisted maps `ι⁺`, `tr⁺` all check out by computation. One new sentence of §5.5 is false, though. The trace does map the image of `e` into the image of `e`; in fact it maps it into `p^{d(b−a)}` times that image, which is the real reason plain traces cannot carry `M⁺_∞`. That is the one finding (P2). There are two small corrections (the description repeats the false reason; a sentence of ClassicalSerreModularity that the description already defers to a separate pull request), no format notes, and nothing for the human reviewers.

## R01 (P2) — The trace does preserve the image of `e`, so the reason §5.5 gives for the twisted traces is false

In the opening paragraph of §5.5 (line 2713) the twisted maps are justified by "pullback need not preserve the image of `e⁺`, nor trace the image of `e` (§5.2)". The second clause is false, and §5.2 does not support it: its last Check shows only that the trace does not commute with `e`, which is a statement about the kernel of `e`, not its image. An implementer who reads the clause will look for a failure that never happens and will miss the actual obstruction to plain traces.

Here is why the clause is false. Take `b > a ≥ 1` and put `V_b = U_b·T_a`, where `T_a` is the group of diagonal matrices `≡ 1 mod p^a` at the places above `p`, so that `H⁰(X(V_b), R) = H⁰(X(U_b), R)^{T_a}`.

1. `V_b g^{−1} V_b = ⊔_j h_j V_b` with the level-free `h_j = p_p^{−1}(p_p j; 0 1)`. So `T₀(p)` at level `V_b` is the restriction of `T₀(p)` at level `U_b`.
2. For `u = (α β; γ δ) ∈ V_{b−1}`, the matrix `h_{j′}^{−1} u h_j = (α − j′γ, (αj + β − j′(γj + δ))/p; pγ, γj + δ)` lies in `V_b` once `j′ ≡ (αj + β)(γj + δ)^{−1} mod p`. So `T₀(p)` maps level `V_b` into level `V_{b−1}`, and `eH⁰(X(V_b), R)` is the pullback of `eH⁰(X(U_a), R)`.
3. The trace from `U_b` to `V_b` is `Σ_{t ∈ T_a/T_b} f(x t)`, which commutes with `T₀(p)`. The trace from `V_b` to `U_a` multiplies a pulled-back form by `[U_a : V_b] = p^{d(b−a)}`.

Hence the trace maps `eH⁰(X(U_b), R)` into `p^{d(b−a)}·eH⁰(X(U_a), R)` for `R = 𝒪`, finite `R` and `K/𝒪`. The same factor appears from the pullback side. Iterating the computation of §5.2's last Check gives `(T₀(p)⁺)^{b−a}(pullback f) = N^{b−a}·f(x g^{b−a})` with `N^{b−a} = p^{d(b−a)}`, so `e⁺ ∘ pullback ≡ 0 mod p^{d(b−a)}`; its transpose at perfect levels is `e ∘ trace ∘ e`. The identity of step 2 was also checked with exact rational matrices for `(p, a, b) = (3,1,2), (3,1,3), (5,2,3), (3,2,4)`.

The smallest repair replaces the clause with the true reason. For example: "pullback need not preserve the image of `e⁺` (§5.2), and the trace maps the image of `e` at level `U_b` into `p^{d(b−a)}` times the image of `e` at level `U_a`, so the inverse limit along the traces would be zero". Alternatively, drop the clause on the trace.

## C01 — The description gives the same false reason for the trace

Under **What changes**, the §5.5 bullet says that the adjoint pair "cannot use the pullbacks and traces, which do not preserve the relevant ordinary parts". That holds for the pullbacks (the image of `e⁺`), but not for the traces, as R01 shows. Text that would be right: "cannot use them: pullback does not preserve the image of `e⁺`, and along the traces the images of `e` have inverse limit zero." The note on the record's `PadicFamilies.5.5` entry repeats the sentence. The check reads only that entry's kind, but the same change would make the note true.

## C02 — Untouched text: ClassicalSerreModularity, §I.1 (README line 307), forms the adjoint tower along untwisted traces

That sentence defines `M_∞(U)` as "the inverse limit, under trace, of the ordinary integral function modules" and says that "the adjoint-action version has the same assertions". By R01, the inverse limit of the images of `e` along the untwisted traces is zero. So the version whose ordinary part is that of `T₀(p)` (this roadmap's `M⁺_∞(U)`) needs the twisted traces of §5.5. The description already defers this sentence to a separate pull request; this is the fact that pull request needs. It is not asked of this one.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §5.2 action of `[U_a g U_a]`: `Σ_i f(x g_i^{−1})` over `⊔ U_a g_i` | SW (3.1) p. 29 and slash p. 28; GL2AutomorphicRepresentationsAndTransfer §R17.3.8b slash `φ(gδ⁻¹)` | both conventions give `f(x g_i^{−1})`; the two agree | holds | none |
| §5.2 route: `U_c g^{−1} U_c = ⊔_j p_p^{−1}(p_p j; 0 1)U_c`, `c ≥ 1` | `F_v = ℚ_3`, `c = 1, 2`; `c = 0` | `U_c ∩ hU_ch^{−1} = {β ≡ 0 mod p}`, index 3 at both levels; `c = 0`: `N + 1 = 4` cosets (excluded by `a ≥ 1`) | holds | none |
| §5.2: `e` commutes with pullback | `b > a ≥ 1` | `T_b(π^*f)(x) = Σ_j f(x h_j) = π^*(T_a f)(x)`, same representatives | holds | none |
| §5.2: trace commutes with `T₀(p)⁺`, hence `e⁺` | `d = 1`, `p = 3`, `a = 1`, `b = 2` | `U_b`-cosets in `U_a g U_a`: `N[U_a:U_b] = 3·27 = 81`; in `U_a g U_b`: `[U_a : U_a ∩ gU_bg^{−1}] = 9·9 = 81` | holds | none |
| §5.2 new Check: `T₀(p)⁺_b(π^*f) = N·f(xg)` | `b = a + 1` and `b = a + 3` | `g^{−1}n_b(j)g = n_{b−1}(j) ∈ U_a`; `N = p^d`; if pullback kept `e⁺`-images, `e⁺_a`-image ⊆ `∩_k N^k H⁰ = 0` | holds | none |
| §5.2: trace not asserted to commute with `e` | perfect levels, `e⁺_a ≠ 0` | transpose of the Check gives `e_a∘tr ≠ tr∘e_b` | holds | none |
| §5.5: `w_a` normalises `U_a` | `u = (α β; γ δ) ∈ U_a` | `w_a u w_a^{−1} = (δ, γp^{−a}; p^aβ, α) ∈ U_a`; `w_a² = p^a` central | holds | none |
| §5.5: `ι⁺_{a,b}f(x) = f(x·diag(p^{a−b},1))`, commutes with `T₀(p)⁺` | `b = a`; `b > a` | `w_b^{−1}w_a = diag(p^{a−b},1)`; `δ n_a(j) δ^{−1} = n_b(j)`; `b = a` gives identity | holds | none |
| §5.5: `τ_a` exchanges `T₀(p)⁺` and `T₀(p)·R_{p_p}` | `w_a g w_a^{−1}`, `w_a^{−1} g w_a` | both `diag(p,1)`; `std[U diag(p,1) U] = R_p ∘ std[U g^{−1}U]` | holds | none |
| §5.5: `tr⁺` is the transpose of `ι⁺` | pairing weighted by `c_U(x)^{−1}` (SW p. 34) | right translation by `w_a` permutes `X(U_a)`, keeping stabiliser orders | holds | none |
| §5.5: "nor trace the image of `e`" (R01) | `V_b = U_bT_a`, `(p,a,b) ∈ {(3,1,2),(3,1,3),(5,2,3),(3,2,4)}` | `tr(eH⁰_b) ⊆ p^{d(b−a)}eH⁰_a`; 1200 random `u ∈ V_{b−1}`, 0 failures of step 2 | false | R01 |
| §5.5: `M⁺_∞ ≅ Hom(H⁺_∞, K/𝒪)` | finite level, perfect pairing | `eH⁰(𝒪)` dual to `e⁺H⁰(K/𝒪)`; twisted maps transpose; `τ` identifies the pair with `(M_∞, H_∞)` | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.2 | GL2AutomorphicRepresentationsAndTransfer §R17.3.8b | yes | yes: finite class sets, level forms, restriction, trace `Σ φ(gu)|u⁻¹`, slash `φ(gδ⁻¹)|δ` | slash matches the new action formula |
| 5.2 | HilbertModularVarietiesAndShimuraCurves §R18.5.16b | yes | yes: refinement fibres `Γ_x\U/U′` | — |
| 5.2 | HilbertModularVarietiesAndShimuraCurves §R18.5.16a | yes | yes: maximal orders and splittings `j_v` | — |
| 5.2 | HilbertModularVarietiesAndShimuraCurves §R18.3.1 | yes | yes: centre-quotiented class set `C_U` | — |
| 5.2 | HilbertModularVarietiesAndShimuraCurves §R18.3.6 | yes | yes: `T(ℓ)`, `S(ℓ)` at split unramified places | its inversion remark agrees with the convention |
| 5.5 | GL2AutomorphicRepresentationsAndTransfer §R17.3.8b | yes | yes: pullback and trace | — |
| 5.5 | HilbertModularVarietiesAndShimuraCurves §R18.5.16b | yes | yes | — |
| 5.5 | HilbertModularVarietiesAndShimuraCurves §R18.3.5 | yes | yes: `|Γ_t|⁻¹`-weighted perfect pairing; adjoint of `[UgU]` is `[Ug⁻¹U]` up to `ψ(Nrd g)` | stated for central character `ψ`; §5.2's central-fibre comparison carries it over; unchanged line |
| 5.5 | HilbertModularVarietiesAndShimuraCurves §R18.3.4 | yes | yes: neat levels and base change | — |

- Downstream use: `M⁺_∞(U) ≅ Hom_𝒪(H⁺_∞(U), K/𝒪)` as `T_∞(U, 𝒪)`-modules, consumed by §5.6. It has 6 clauses: class sets → GL2AutomorphicRepresentationsAndTransfer §R17.3.8b; pullback and trace → the same; `e`, `e⁺` → §5.2 (§§0a.2, 0a.14); `w_a ∈ N(U_a)` → §5.5 itself (`U_v = GL₂(𝒪_{F,v})` at `v | p`); perfect pairing → HilbertModularVarietiesAndShimuraCurves §§R18.3.4–R18.3.5; `T_∞` → §5.3. Duality of the limits → PadicMeasuresIwasawaAlgebras Layer 0 (unchanged).
- Seeded sample: §5.2 (SW §3.2 pp. 32–34: `e` p. 32, `D` and the double cosets p. 33, `H⁰(X(U),R)`, `T₂ = eT` and `t⁺` p. 34) and §5.5 (SW p. 35: `M_∞`, `H⁺_∞`, `M⁺_∞`, the trace and the pairing compatibility) were read in the cached Numdam scan (SW99 lines 852–1093). SW's hypotheses (`F` of even degree, `U_v = GL₂` at `v | p`) are carried. The other thirteen sample targets are untouched; §§5.6 and 5.14 cite §5.5 and hold for the twisted `M⁺_∞` through `τ`. SW Prop. 3.3 (p. 35) carries §5.6.
- Library at the pin: `levelTrace` and `stabilizerWeightedPairing_levelTrace` (TauCeti/GroupTheory/DoubleCoset/WeightedPairing.lean); no `adjointAlgEquiv` declaration, which agrees with the description's library sentence.
- Dependency check: `depcheck: 165 roadmaps, 1163 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 22d6af4d4e29 (CYCLE, UNRESOLVED and HELD block)`. The worker's automatic checks all passed.
- Elaboration of `TauCetiRoadmap/PadicFamilies/Suggested.lean`: three `sorry` warnings (lines 58, 94, 120) and nothing else; the file is unchanged by the pull request.
- Record and fingerprints: no layer, heading or Lean declaration removed, added or retitled. §5.2 and §5.5 are both recorded `strengthened`, which is right: a statement was replaced and two towers were redefined. Nothing outside the pull request's own folders and record changes.
- Previous review (of another pull request, #7285): it had no finding. Its one small correction, on another roadmap's text (LengthBoundsInPadicFamilies, line 560), is still on main and is outside this pull request.
- Filed text: none found.

Overlap check: read ModularSymbolsPadicLFunctions, AutomorphicGaloisRepresentations and OrdinaryAutomorphicFormsAndModularityLifting. The quaternionic towers are stated in PadicFamilies §5.5. OrdinaryAutomorphicFormsAndModularityLifting cites PadicFamilies §§5.2–5.3 and its own §1.5 (same pull request) agrees with §5.2. ClassicalSerreModularity's consumers paragraph (line 707) already claims the targets of PadicFamilies §§5.1 and 5.3–5.9; that is untouched by this change (see C02). The other open pull request that changes this folder (#3027) merges cleanly here.

Source independence: changed passages only. 6 passages were compared with 1 source (SW pp. 28, 29, 34, 35): the action formula, the definition of `e⁺`, the superscript sentence, the twisted maps (absent from SW), the sentence on SW's p. 35 claim, and the coset route. Nothing is shared beyond forced formulas. The largest share was not recounted; contents were not compared, since no layer is added, removed or reordered.

Research link: Layer 5 is Hida's nearly ordinary theory over totally real fields (Hida, Adv. Stud. Pure Math. 17, 1989, Thm 3.8), as used by Skinner–Wiles (1999) for residually reducible modularity; §§5.2–5.6 are the definite quaternionic towers and the duality behind SW Prop. 3.3. This rests on the README's sources and SW §3.2.

Scope: mainstream mathematics — the change corrects two sections and adds no section, target or source; Layer 5 rests on Skinner–Wiles, Publ. Math. IHÉS 89 (1999) 5–126 (venue read from the Numdam scan's title page) and Hida 1989; no cited work is by the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The formulas of SW (3.1), p. 29, and the slash on p. 28 are garbled in the OCR text layer, and the page images could not be rendered on this worker. The convention was confirmed through SW's local formula on p. 30, the stated compatibility of pullback with `T₀(p)` on p. 31, and the slash of GL2AutomorphicRepresentationsAndTransfer §R17.3.8b.

## Source issues

- **Error** in SW at §3.2, p. 35: the source says the trace `tr(U_b, U_a)` is compatible with the actions of `t` and `t⁺` for `t ∈ T₂(U_b, 𝒪)`; it should be compatible with `t⁺` only, since for `b > a` it fails for `t = T₀(p)` whenever ordinary forms exist; affects a stated result.

## For the human reviewers

- none
