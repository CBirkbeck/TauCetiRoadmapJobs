# Review of RelativeFarguesFontainePartII (pull request #4629 at 84083f4)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 6 changed lines since `66d1f26`. The change alters no statement: in §6.1 and §10.6, two citations of VectorBundlesAndIsocrystals that named a whole layer now name §3.2 and §4.2, as this pull request numbers that roadmap. Both sections exist at this head and state what §6.1 (the Banach topology of each twisted Frobenius-invariant space, independent of small radii) and §10.6 (the classification of bundles on X_C) use; the FF17 locators of both sections, their computed checks, the build and the dependency check hold. Accepted, with two small corrections (one on the description, one on untouched text) and one format note on untouched text, none blocking; nothing is left for a human to decide.

## C01 — The description has no entry for this roadmap, and its general sentence does not describe what happened here: two citations of VectorBundlesAndIsocrystals were re-pointed and about thirty of the same kind were not

The description says: "Citations elsewhere that name a single section's title or object now name that section, except where an entry below says otherwise; the rest stay layer citations". No entry below names RelativeFarguesFontainePartII, so a reader takes the sentence to hold here. Only the citations in §§6.1 and 10.6 changed. The others still cite by layer and title although each title now lies in one numbered section of the supplier: "Layer 0, Ramified coefficient rings and coefficient changes" (§0.1; lines 84, 250, 486, 589, 629, 644), "Layer 2, Slope-sensitive cohomology of standard bundles" (in §2.2; lines 1312, 1471, 1593), "Layer 2, Annular Frobenius descent for bundles" (in §2.1; line 2010). So one *Needs:* line mixes the two forms: line 1312 has "§3.2" beside "Layer 2, Slope-sensitive…", line 2010 has "§4.2" beside "Layer 2, Annular…". The contract paragraph for VectorBundlesAndIsocrystals (line 2228) still says "Layer 4, Classification and Hom/Ext calculations" and "Layer 3, Norm topology on twisted Frobenius invariants" for the two sections the *Needs:* lines now call §4.2 and §3.2. Every one of these citations resolves, so no statement is affected.

Either repair would do: re-point the rest (the two titles in the contract paragraph to §4.2 and §3.2 first), or add an entry to the description, as BunGAndNewtonStrata has: "RelativeFarguesFontainePartII: no layer is divided. Its citations of VectorBundlesAndIsocrystals Layers 3 and 4 in §§6.1 and 10.6 name §3.2 and §4.2; its other citations of that roadmap, and the supplier contract, stay layer citations."

## C02 — Untouched text: Exact supplier contracts (lines 2230, 2240, 2250, 2256, 2262, 2268) still leave six statements for suppliers to provide

The six paragraphs opening "What <Supplier> must provide" (the degree-two obstruction, the quantitative cochains, the pro-final radius, Lubin–Tate modules over all local fields, the closed infimal convolution, the scheme torsor) are on `main` and this pull request does not touch them. As they stand, the sections that use them rest on statements no roadmap states. A separate pull request would close each one: state it as a new section at the end of the supplier's layer that the paragraph names (VectorBundlesAndIsocrystals Layer 5, PerfectoidSpaces Layer P3, the layer of CrystallineCohomology §CR.1.1, the layer of LubinTateFormalModulesAndQuasiCanonicalLifts that holds its formal-module interfaces, OptimalTransport Layer 5, the layer of SchemeAndStackFoundations §1.23) and cite that section; or state it in this roadmap where it is special to it.

## N01 — Untouched text: "Their specializations" has no clear antecedent in Scope and ownership (line 2198)

"Their specializations supply integral period geometry and Berkovich arithmetic." follows the sentence on §8.4 and the rings B_I, which is not what it is about. It would read correctly placed directly after "…and the analytic-field differential criterion to §11.2 here."

## Previous findings

- The previous review (at `233ef48`) had no findings; the folder and VectorBundlesAndIsocrystals are unchanged since that head. Its C01 (the description) is not repaired: the description gained "except where an entry below says otherwise" but still has no entry for this roadmap; carried as C01. Its C02 and N01 concern untouched text and are carried as C02 and N01.

## Verified sound

| Statement | Instances | Values computed | Result | Change |
|---|---|---|---|---|
| §6.1 fundamental interval gives an equivalent norm (imports VBI §3.2) | q=2, h=d=1; x=Σ_{n∈ℤ}[a^(2^(−n))]π^n, 0<\|a\|<1 | φ(x)=πx; \|φ(y)\|_(ρ²)=\|y\|_ρ² gives \|x\|_(ρ^(1/2))²=ρ·\|x\|_ρ: norms off the interval are determined | true | none |
| §6.1 degenerate degrees | d=0; d=−1 | B^(φ=1)=E (FF17 Prop. 4.1.1); B^(φ=π⁻¹)=0 (Prop. 4.1.2); limit formula only for d≥1 (Prop. 4.1.6) | as stated | none |
| §6.1 supplier fit: VBI §3.2 | Γ_n(M)=ker(φ−π^n), each n separately; M=0 | VBI states Banach topology and equivalence at small radii per n; M=0 gives 0; §6.1 itself proves the extension to all ρ | states what is used | none |
| §10.6 degree, imports VBI §4.2 | Φe=π⁻¹e; dual; tensor | deg=−v_π(π⁻¹)=1, fixed vectors {a: φ(a)=πa}≠0; dual deg −1, B^(φ=π⁻¹)=0; tensor deg 0 | consistent with O(1), O(−1), O | none |
| §10.6 sign convention against VBI | VBI: Φ(ae)=πφ(a)e, e∈Γ_1 | Γ_1 of the trivial module is B^(φ=π) = fixed vectors of Φe=π⁻¹e here: both are H⁰(O(1)) | conventions agree | none |
| §10.6 Check on the (q−1)-st power class | Φe=[c]⁻¹e, a=[w]; q=3, c=t; q=2 | [w^q]=[c][w] ⇔ w^(q−1)=c; v(w)=1/2∉ℤ[1/3], order-2 character; 𝔽₂×=1 trivial | Check true | none |
| §10.6 supplier fit: VBI §4.2 | C complete algebraically closed perfectoid; rank one | every bundle on X_C is ⊕O(λ): rank one gives O(d), d∈ℤ; Hom(O(1),O)=0 as λ=1>μ=0 | states what is used | none |
| `not_isBezout_wittVector_preTilt_padicComplexInt_invert_p` (unchanged, §11.1) | zero-ring case | p is a non-zero-divisor of W(O_(ℂ_p^♭)), so the localization is nonzero; negation not vacuous | stands | none |
| `exists_strict_laurentClosure_endomorphism` (unchanged, §11.2) | f = identity, f = Frobenius | identity is surjective; Frobenius on the perfect completion is surjective: neither is a witness | not trivial | none |
| `exists_untilt_padicComplex_not_continuouslyIsomorphic` (unchanged, §11.3) | K=ℂ_p | identity isomorphism refutes the last clause for K=ℂ_p itself, so the witness differs | stands | none |
| `exists_hahnSeries_automorphism_rescaling_order` (unchanged, §11.5) | z=0; orders 1 and 2 | junk order of 0 is 0 and c·0=0; ratio 2 sends order 1/2 to 1 | stands | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §6.1 (text and *Needs:*) | VectorBundlesAndIsocrystals §3.2, Norm topology on twisted Frobenius invariants | yes, a subsection of §3.2 at this head | yes: Banach topology of ker(φ−π^n), equivalent norms at sufficiently small radii, per n | §3.2 is numbered by this pull request |
| §6.1 *Needs:* | VectorBundlesAndIsocrystals Layer 0, Rank-one Frobenius twists and Homogeneous section ring | yes (§§0.7–0.8) | yes | unchanged citation |
| §6.1 *Needs:* | VectorBundlesAndIsocrystals Layer 2, Slope-sensitive cohomology of standard bundles | yes (in §2.2) | yes | unchanged citation |
| §10.6 *Needs:* | VectorBundlesAndIsocrystals §4.2, Classification and Hom/Ext calculations | yes, heading of §4.2 | yes: geometric classification, Hom vanishing for λ>μ | hypotheses on C cover the use |
| §10.6 *Needs:* | VectorBundlesAndIsocrystals Layer 2, Annular Frobenius descent for bundles | yes (in §2.1) | yes | unchanged citation |

- Source locators checked against the text: 2 (FF17 Props 4.1.1–4.1.6, FF17 lines 6049–6104; FF17 §7.8 with Props 7.8.1–7.8.2, lines 11005–11025). No seeded-sample target lies in changed or affected text.
- Library declarations: `Suggested.lean` is unchanged; the elaborated types of its instance and four theorems were read against §§11.1, 11.2, 11.3, 11.5; no binder lost.
- Cross-roadmap citations resolved: 5 (table above), at this head.
- Dependency check: `depcheck: 29 roadmaps, 131 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed; the bare `import Mathlib` note raises no remark.
- Elaboration: `lake env lean` on `Suggested.lean`: four `sorry` warnings (lines 66, 74, 96, 111), nothing else.
- Merge-base comparison: 0 headings removed or retitled, 0 Lean declarations changed. Outside the folder the pull request changes only the roadmap folders it names as its own.
- Overlap with open pull requests: one other open pull request changes this folder and merges cleanly; no cited id is dropped.

Overlap check: read RelativeFarguesFontaine, VectorBundlesAndIsocrystals, PadicHodgeTheory; the Banach topology of twisted Frobenius invariants is owned by VectorBundlesAndIsocrystals §3.2 (refined in §6.1 here), the bundle classification by VectorBundlesAndIsocrystals §4.2 (used in §10.6 here); nothing else shared by the changed passages.

Source independence: changed passages only; 3 passages compared (the §6.1 paragraph and the two *Needs:* lines) with 1 source (FF17 §4.1, §7.8), none shared, as the change replaces citation ids only; largest share FF17; no layer added, removed or reordered, so the contents were not compared.

Research link: Layers 0–10 are the function theory of the curve of Fargues–Fontaine (2017), on which the classification of vector bundles and p-adic Hodge theory on the curve rest; Layer 11 states results of Kedlaya–Temkin (2016), Berger (2008) and Poonen (1993). Rests on the README's References.

## Not verifiable

- none

## Source issues

- **Misprint** in FF17 at Lemme 4.1.4, statement, printed p. 153: the source repeats the word for "topology" twice in a row; it should occur once; affects nothing.

## For the human reviewers

- none
