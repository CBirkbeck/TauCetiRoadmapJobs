# Review of KLRAlgebras (pull request #8023 at a5bf1cb)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 26 changed lines since `d6212b7`. I checked the three changed passages (the supplier sentence of the overview, the isomorphism item of §6.2, and the first paragraph of Scope and ownership) against KacMoodyPartII §§1.2, 5.2, 5.3 and 5.5 at this head and on main, re-read the Kang–Kashiwara locators of §6.2 in the source, read the fingerprint record, ran the automatic checks and elaborated `Suggested.lean`. There is no finding: KacMoodyPartII §5.5 does state, for every symmetrizable datum, that the nonzero `G_λ(b)` form an `A`-basis of `V_A(λ)` and the `G(b)` an `A`-basis of `f_A`, and no statement of this roadmap changes. The one small correction of the previous review is repaired. Accepted with no small correction and no format note; nothing is left for a human to decide.

## Verified sound

Previous review (at `b798c12`, accepted, one small correction):

- C01 (Scope and ownership named KacMoodyPartII §5.5 as owner of the global basis, which §5.3 constructs): repaired. The sentence now reads "owns the global basis (§5.3) and its integrality (§5.5)"; KacMoodyPartII §5.3 is "Existence of global bases" and builds `G(b)`, `G_λ(b)`; §5.5 holds the `A`-bases.

| Statement | Instances tried | This roadmap | Supplier or source | Result |
| --- | --- | --- | --- | --- |
| Overview: KacMoodyPartII's integral forms are free over `ℤ[q, q⁻¹]` in every symmetrizable type by its global basis | `A₁`, `Λ = nϖ` (`n = 0, 2`) | §6.1 Check: basis `v, Fv, F^(2)v`, rank 3; `V_𝒜(0) = 𝒜`, rank 1 | KMII §5.5 Check: `G_λ(θ^(m)) = f^(m)u_λ` for `m ≤ n`: 3 elements at `n = 2`, 1 at `n = 0` | agrees; `ℤ[v^±1] = ℤ[q^±1]` at `v = q⁻¹` |
| §6.2: `V_𝒜(Λ)` free over `𝒜` for every symmetrizable datum; KMII §5.5 a parallel proof | `A₂`, `Λ = ϖ₁`, degree `α₁ + α₂` | `e(21) = 0` in `R^Λ` (`y₁⁰e(21) = 0`), `e(12) ≠ 0`: rank 1; `γ(θ₁θ₂) ↦ σ(θ₁θ₂)v = F₂F₁v ≠ 0` | KMII §5.5 Check: `κ(θ₁θ₂)u = 0`, `κ(θ₂θ₁)u = G_λ(f̃₂f̃₁u) ≠ 0`: one basis element | agrees, including the word order through `σ` |
| §6.2 rank against the cyclotomic nilHecke algebra | `A₁`, `Λ = 2ϖ`, `ν = mα`, `m = 0,…,3` | `R^Λ(mα)`: one indecomposable projective for `m ≤ 2`, zero for `m = 3` (`y₁²=0` and nilHecke relations); total rank 3 | `#B(2ω) = 3`; kernel of `π_λ` spanned by `θ^(m)`, `m > 2` (KMII §5.5 Check) | agrees |
| Scope: "the same freeness", for infinite `I` | `I = ℕ`, `A_∞`, `Λ = ϖ₁`, `β = α₁ + α₂` | weight `Λ − β` of `V_I(Λ)` is that of `V_J(Λ)`, `J = {1, 2}` (§6.1, injective transitions) | KMII states finite `I`; its §5.5 sub-datum item gives `G_J(b) = G(b)` | holds weight by weight after §6.1; no remark |
| Scope: KMII owns the global basis (§5.3) and its integrality (§5.5) | headings and items of KMII §§5.3, 5.5 | as cited | §5.3 gives `G`, `G_λ` from balanced triples; §5.5 item "integrality over `A`, for every symmetrizable datum" | correct |
| §6.2 Kang–Kashiwara locators (seeded sample) | Lemma 4.3, Cor. 4.4, Thm. 4.5, Cor. 4.6, Rem. 4.20(ii), Thms. 5.1, 5.2, Lemma 6.1, Thm. 6.2 | right and left projectivity; `F` exact, `E` preserves f.g. projectives; `R^Λ(n)` projective over `k`; `q^(−(αᵢ|αⱼ))FⱼEᵢ ≅ EᵢFⱼ` | KK11 lines 673–676, 720, 732–739, 1160–1162, 1179–1180, 1242–1253, 1593–1598, 1637–1638 | as stated |
| §6.2 functor normalization (Check in the changed item's section) | `A₁`, `Λ = 2ϖ`, `β = 0` | gdim `k[y]/(y²) = 1 + q²`; shift `q^(1−2)` gives `q⁻¹ + q` | `[2] = q + q⁻¹`, `EFv = [2]v`; KK Thm. 5.2(a) at `⟨h, λ⟩ = 2`, `E` on `R^Λ(0)` zero: `EF ≅ Id ⊕ q²Id` | agrees; unshifted gives `1 + q²` |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §6.2 (isomorphism item) | KacMoodyPartII §5.5 | yes, "Properties of global bases" | yes: `A`-bases of `f_A` and `V_A(λ)`, every symmetrizable datum | a parallel proof in a parenthesis, not on the Needs line |
| §6.2 (isomorphism item) | KacMoodyPartII §1.2 | yes | yes: the uniqueness item (`V(λ) ≅ M` matching highest vectors) | untouched citation inside the changed item |
| Scope and ownership | KacMoodyPartII §§1.2, 5.2, 5.3, 5.5 | yes | yes (`V(λ)`, kernel; `f_A`, `V_A(λ)`, stability; global bases; integrality) | — |
| Overview, supplier sentence | KacMoodyPartII (no section id) | §§1.2, 5.2, 5.5 | yes | — |

- Fingerprint changes: the record classifies 22 units of this folder as `editorial` and the check reads them so. The text changes are the overview's supplier sentence (opening material, which moves every unit), the parenthesis in §6.2 and the Scope paragraph; in §6.2 the target "`V_𝒜(Λ)` is free over `𝒜`, for every symmetrizable datum" is word for word as on main, only the remark about the supplier changes. `editorial` is right.
- The record of the revision is kept: 7 layers at `d6212b7` and at this head, no heading removed or added, `Suggested.lean` unchanged.
- Overlap check: read CyclotomicHeckeAlgebras, TwoKacMoodyAlgebras, GeometricKLRAlgebras (main), TensorProductAlgebrasAndKnotHomology (open) and KacMoodyPartII; one shared object, the freeness of `_𝒜f` and `V_𝒜(Λ)` over `𝒜`: KacMoodyPartII §5.5 owns it through the global basis, KLRAlgebras §§5.2, 6.2 give a second proof, and both Scope sections say so in matching terms (KacMoodyPartII: "KLRAlgebras gives a second proof … this roadmap uses nothing from it"). The two other open revisions of this folder merge cleanly with this head.
- Source locators checked: 9 Kang–Kashiwara locators in arXiv 1102.4677v4. Cross-roadmap citations resolved: KacMoodyPartII §§1.2, 5.2, 5.3, 5.5, 6.4 at this head; §5.5's integrality item and §5.3 are on main as well.
- Dependency check: `depcheck: 153 roadmaps, 794 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against d6212b789d01 (CYCLE, UNRESOLVED and HELD block)`. No supplier gap.
- Elaboration of `TauCetiRoadmap/KLRAlgebras/Suggested.lean`: exit 0, 17 warnings, all `declaration uses sorry`. The six binders reported as dropped are all `[DecidableEq ι]`, which no type mentions. `metadata.toml` has `core = true`.
- The pull request's text agrees with the head for this folder: the supplier paragraph, §6.2 and Scope are the three passages changed, and no statement changes. The changes to GeometricKLRAlgebras, KacMoodyPartII and QuantumGroupsAtRootsOfUnity are the pull request's own folders.
- Filed text: none found.

Source independence: changed passages only; 3 passages compared with 1 source (Kang–Kashiwara, arXiv 1102.4677v4) and with KacMoodyPartII's text, none shared; arrangement not compared, since no layer is added, removed or reordered.

Research link: Layers 5–6 are the categorification theorems of Khovanov–Lauda (2009), Rouquier and Kang–Kashiwara (2012); Brundan–Kleshchev (2009) use the cyclotomic quotients for blocks of cyclotomic Hecke algebras and Webster (2017) for knot invariants. Rests on the README's overview and References.

Scope: mainstream mathematics — the change adds no section, target or source. The headline targets are in Khovanov–Lauda, Represent. Theory 13 (2009) 309–347, and Kang–Kashiwara, Invent. Math. 190 (2012) 699–742. I verified both venues through Crossref (DOIs 10.1090/s1088-4165-09-00346-x and 10.1007/s00222-012-0388-1).

## Not verifiable

- none

Automatic checks set aside as false positives: the scan for process words hit "TODO" in §0.1 (line 198), where the sentence describes Mathlib's `CoxeterSystem` file and not this roadmap; the scan for names the README presents as its own declarations hit five names (`KLR.KLRAlgebra.center_eq`, `KLR.KLRAlgebra.projective_FE`, `KLR.KLRAlgebra.prop_2_12`, `KLR.KLRAlgebra.thm_3_17`, `KLR.KLRAlgebra.thm_3_17_G0`) that are declarations of the external formalization described under Provenance, not claims about `Suggested.lean`. Both passages are untouched.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- none
