# Review of RelativeFarguesFontainePartII (pull request #4629 at 233ef48)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 6 changed lines since `66d1f26`. The pull request changes no statement here. In §6.1 and §10.6, two citations of VectorBundlesAndIsocrystals that named a whole layer now name §3.2 and §4.2, as this pull request numbers that roadmap. Both sections exist at this head and state what §6.1 (the Banach topology of each twisted Frobenius-invariant space) and §10.6 (the classification of rank-one bundles on X_C) use. Their FF17 locators and the computed checks of both statements hold, and the build and the dependency check are clean. Accepted, with two small corrections (one about the description, one about untouched text) and one format note about untouched text, none blocking; nothing is left for a human to decide.

## C01 — The description says citations naming a single section now name it, but here only two of about thirty such citations of VectorBundlesAndIsocrystals were re-pointed

The description says: "Citations elsewhere that name a single section's title or object now name that section; the rest stay layer citations". A reader would take that to cover this README. In fact only the two citations in §§6.1 and 10.6 changed. The other 32 citations of VectorBundlesAndIsocrystals Layers 0–2 still cite by layer and title, although each title now heads, or is the sole item of, one numbered section. Examples are "Layer 0, Ramified coefficient rings and coefficient changes" (§0.1, lines 84, 250, 486, 589, 629, 644), "Layer 2, Slope-sensitive cohomology of standard bundles" (the only item of §2.2, lines 1312, 1471, 1593) and "Layer 2, Annular Frobenius descent for bundles" (in §2.1, line 2010). So the same *Needs:* line now mixes the two forms: line 1312 cites "§3.2" next to "Layer 2, Slope-sensitive…", and line 2010 cites "§4.2" next to "Layer 2, Annular…". The VectorBundlesAndIsocrystals contract paragraph (line 2228) also still names "Layer 4, Classification and Hom/Ext calculations" and "Layer 3, Norm topology on twisted Frobenius invariants" for the two sections that the *Needs:* lines now cite as §4.2 and §3.2. Every one of these citations still resolves, so no statement is affected.

Either repair would do. One is to re-point the rest: the Layer 0 titles to §0.1, §0.2, §0.5, §0.6 and §§0.7–0.8, the Layer 1 title at line 518 to §1.1, the Layer 2 titles to §2.1, §2.2 and §2.3, and the two titles in the contract paragraph to §4.2 and §3.2. The other is to add a sentence to the description: "In RelativeFarguesFontainePartII only the citations of VectorBundlesAndIsocrystals Layers 3 and 4 in §§6.1 and 10.6 are re-pointed; its other citations of that roadmap stay layer citations."

## C02 — Untouched text: Exact supplier contracts (lines 2230, 2240, 2250, 2256, 2262, 2268) still leave six statements for suppliers to provide

The six paragraphs headed "What <Supplier> must provide" (the degree-two obstruction, quantitative cochains, the pro-final radius, all-local-field Lubin–Tate, closed infimal convolution, the scheme torsor) are already on `main`, and this pull request does not touch them. As written, §§11.6, 4.1–4.2, 7.2, 9.3, 1.13, 6.9, 0.4 and 10.3 depend on statements that no roadmap states. VectorBundlesAndIsocrystals Layer 5 at this head, for example, still has no section on the non-representability of B^(φ=p²). A separate pull request would close these. For each one, state the statement as a new section at the end of the supplier layer that contains the section the paragraph names: VectorBundlesAndIsocrystals Layer 5, PerfectoidSpaces Layer P3, the layer of CrystallineCohomology §CR.1.1, the layer of LubinTateFormalModulesAndQuasiCanonicalLifts §3.2, OptimalTransport Layer 5, and the layer of SchemeAndStackFoundations §1.23. Then cite the new section. Where the statement is special to this roadmap, state it in this roadmap instead.

## N01 — Untouched text: "Their specializations" has no antecedent in Scope and ownership (line 2198)

The sentence "Their specializations supply integral period geometry and Berkovich arithmetic." follows the sentence on §8.4, so "Their" seems to refer to the rings B_I or to the Fréchet–Stein theory. It would read correctly placed directly after "…and the analytic-field differential criterion to §11.2 here."

## Previous findings

- The previous review (an earlier pull request, at `509eca1`) had no findings. Its one format note, the "Their specializations" sentence, is not repaired. It is in text this change does not touch and is carried as N01 above.

## Verified sound

| Statement | Instances | Values computed | Result | Change |
|---|---|---|---|---|
| §6.1 Banach topology of B^(φ^h=π^d), now importing VBI §3.2 | q=2, h=d=1, E=𝔽₂((π)), x=Σ_n[a^(2^(−n))]π^n, \|a\|=1/2 | φ(x)=πx; \|x\|_(ρ^(1/2))²=sup 2^(−2^(1−n))ρ^n=ρ\|x\|_ρ, so the norms at ρ and ρ^(1/2) determine each other | fundamental-interval claim true | none |
| §6.1 supplier fit: VBI §3.2 at n=0 | M of O(1/2): Φe₁=e₂, Φe₂=π⁻¹e₁; d=0, d=−1 | Γ₀(M)={ae₁+φ(a)e₂: φ²(a)=πa}≅R^(φ²=π); d=0 gives E (FF17 Prop. 4.1.1), d=−1 gives 0 (Prop. 4.1.2) | VBI §3.2 states what is used, for each n separately | none |
| §6.1 locator FF17 Props 4.1.1–4.1.6, pp. 152–154 | d∈ℕ, h≥1; ρ,ρ′∈(0,1) | Prop. 4.1.3 p. 153 (d∈ℕ); Lemma 4.1.4 p. 153 (all radii); Prop. 4.1.6 p. 154, inverse lim π^(−kd)φ^(kh) for d,h≥1 | supports the statement as written | none |
| §10.6 degree and characters, now importing VBI §4.2 | Φe=π⁻¹e and its dual; Hom(O(1),O) | deg 1, H⁰=B^(φ=π)≠0; dual deg −1, H⁰=B^(φ=π⁻¹)=0; VBI §4.2 gives Hom(O(λ),O(μ))=0 for λ=1>μ=0 | consistent with supplier | none |
| §10.6 Check, (q−1)-st power class | q=3, F=perfection of 𝔽₃((t)), c=t; q=2 | w²=t needs v(w)=1/2∉ℤ[1/3]: character of order 2 in μ₂; 𝔽₂×=1, so trivial | Check true | none |
| §10.6 convention against VBI §0.7 | O(1) section sign | VBI: sections of O(1) satisfy φ(f)=πf; here Φe=π⁻¹e gives φ(a)=πa, deg=+1 | signs agree | none |
| §10.6 locator FF17 §7.8, pp. 272–273 | definition of degree, Pic⁰ | deg=−v_π(λ), surjective onto ℤ, Pic⁰≅Hom(G_F,E×) on p. 272; Props. 7.8.1–7.8.2 p. 273 | supports the statement | none |
| `not_isBezout_wittVector_preTilt_padicComplexInt_invert_p` (unchanged) | zero-ring collapse | W(O_(ℂ_p^♭)) is p-torsion-free, so the localization is nonzero and the negation is not vacuous | stands | none |
| `exists_strict_laurentClosure_endomorphism` (unchanged) | Frobenius as a candidate f | the completion is perfect, so Frobenius is surjective and is no witness: the target is not trivial | stands | none |
| `exists_untilt_padicComplex_not_continuouslyIsomorphic` (unchanged) | K=ℂ_[p]; characteristic p | the identity refutes the last clause for ℂ_[p]; 0<v(p) excludes the tilt | stands | none |
| `exists_hahnSeries_automorphism_rescaling_order` (unchanged) | x=t, y=t², z=t^(1/2), z=0 | ratio 2; order(σz)=1=2·(1/2); 0=2·0 at the junk value | stands | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §6.1 (text and *Needs:*) | VectorBundlesAndIsocrystals §3.2, Norm topology on twisted Frobenius invariants | yes, a subsection of §3.2 at this head | yes: Banach topology of ker(φ−π^n), equivalent norms at sufficiently small radii, for each n | §3.2 is numbered by this pull request; main has no such id; the two other open revisions of VBI do not number Layers 3–4 |
| §6.1 *Needs:* | VectorBundlesAndIsocrystals Layer 0, Rank-one Frobenius twists and Homogeneous section ring | yes (§§0.7–0.8) | yes: O(n), sections φ(f)=π^n f, P | unchanged citation |
| §6.1 *Needs:* | VectorBundlesAndIsocrystals Layer 2, Slope-sensitive cohomology of standard bundles | yes (only item of §2.2) | yes: H⁰ vanishing for λ<0, H⁰=E for λ=0 | unchanged citation |
| §10.6 *Needs:* | VectorBundlesAndIsocrystals §4.2, Classification and Hom/Ext calculations | yes, heading of §4.2 | yes: every bundle on X_C is ⊕O(λ), so rank one is O(d); Hom vanishing | C complete algebraically closed perfectoid, as used |
| §10.6 *Needs:* | VectorBundlesAndIsocrystals Layer 2, Annular Frobenius descent for bundles | yes (in §2.1) | yes: bundles on X_S ≃ annular modules with Frobenius identification | unchanged citation |

- Source locators read at the text: 2 (FF17 §4.1, printed pp. 152–154, FF17 lines 6041–6122; FF17 §7.8, printed pp. 271–273, lines 10960–11029). Both support the statements as written. None of the seeded-sample targets falls in the changed or affected text.
- Library declarations: `Suggested.lean` is unchanged. The elaborated types of its five declarations (the instance and the four theorems) agree with §§11.1, 11.2, 11.3 and 11.5 of the README, and no binder is lost.
- Cross-roadmap citations resolved: 5, the citations of VectorBundlesAndIsocrystals in the two changed *Needs:* lines, at this head (table above). The other cited supplier ids (RelativeFarguesFontaine §§0.11–0.14, PadicDifferentialEquationsAndRigidCohomology §§RD.0.18–RD.0.23, RD.0.51, RD.0.52, RD.0.54) keep their headings in this pull request.
- Dependency check: `depcheck: 35 roadmaps, 155 edges, 0 problem(s)`. There is no UPWARD or CYCLE line, and every supplier is on `main`.
- Automatic checks on this head: all passed. The only note is the bare `import Mathlib`, which is form and raises no remark.
- Elaboration: `lake env lean` on `Suggested.lean` gives four `sorry` warnings (lines 66, 74, 96, 111) and nothing else.
- Files changed outside the folder: the 86 other roadmap folders this brief names as the pull request's own. There is nothing else.
- Overlap with open pull requests: only one other open pull request changes this folder, and it merges cleanly with this one. No id this README cites is dropped, and this pull request drops no id.

Overlap check: read RelativeFarguesFontaine, VectorBundlesAndIsocrystals, PadicHodgeTheory. The changed passages share two objects. The Banach topology of twisted Frobenius invariants is owned by VectorBundlesAndIsocrystals §3.2 and refined here in §6.1. The degree and characters of Frobenius lines are owned here in §10.6, which imports the bundle classification from VectorBundlesAndIsocrystals §4.2. Nothing else is shared.

Source independence: changed passages only; 3 passages compared (the §6.1 paragraph and the *Needs:* lines of §§6.1 and 10.6) with 1 source (FF17 §4.1 and §7.8): no wording is shared, since the change replaces citation ids only. The largest share is FF17, 109 of 115 locator lines. The diff adds, removes or reorders no layer, so the contents were not compared again: independent, as found before.

Research link: Layers 0–10 are the function theory of the curve of Fargues–Fontaine (2017 author copy; Astérisque 406, 2018), on which the classification of vector bundles and p-adic Hodge theory on the curve rest. Layer 11 states Kedlaya–Temkin 2016, Theorems 1.2–1.3, Berger 2008, Remark 1.1.3, and Poonen 1993, Theorem 2. This rests on the README's References and the sources read.

## Not verifiable

- none

## Source issues

- **Misprint** in FF17 at Lemma 4.1.4, proof, printed p. 153: the source takes k with ρ′^(q^(kh)) in the interval from ρ^(1/q^h) to ρ, which is empty for 0<ρ<1; it should be the interval [ρ, ρ^(1/q^h)]; affects nothing.
- **Misprint** in FF17 at Lemma 4.1.4, proof, printed p. 153: the source writes the factor ρ^(kd) when it iterates the eigen-relation from radius ρ′; it should be ρ′^(kd); affects nothing, since only a constant changes in the comparison of topologies.

## For the human reviewers

- none
