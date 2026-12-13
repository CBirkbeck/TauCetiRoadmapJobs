# Review of FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII (pull request #4629 at 233ef48)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 8 changed lines since `66d1f26`. The change rewrites four citations of VectorBundlesAndIsocrystals Layer 6 as citations of its §6.7. Each one resolves at this head: §6.7 holds the unit “Integral group torsors and Frobenius”, whose text is unchanged since the merge base and still states the tensor–torsor dictionary that §§4.3 and 5.1 and the scope paragraph rely on. There is no finding, so the folder is accepted with three small corrections and one format note, none blocking. One correction is about the change itself: three more citations of a single VectorBundlesAndIsocrystals unit were left as layer citations. The other two corrections and the format note concern untouched text and belong in a separate pull request. There is also one question for the author, and nothing is left for the human reviewers to decide.

## C01 — Three more citations of a single VectorBundlesAndIsocrystals unit by its title were left as layer citations, so the README now cites one unit in two ways

A reader who compares the *Needs:* lines of §§4.3 and 5.1 (now “§6.7”) with the supplier contract (still “Layer 6”) sees two locators for the same unit. For this README, the description's sentence that citations naming "a single section's title or object now name that section" does not hold. In the contract paragraph under “From TauCetiRoadmap.VectorBundlesAndIsocrystals and TauCetiRoadmap.PadicHodgeTheory” (line 1657), the text still reads “its Layer 6, “Integral group torsors and Frobenius””. That paragraph (line 1657) and §2.0's *Needs:* line (line 492) also cite “Layer 1, “Finite isocrystals over the completed maximal unramified coefficient field””. At this head that unit sits inside VectorBundlesAndIsocrystals §1.1 (“Coefficient category and rational blocks”). All three citations still resolve, so nothing here is false.

The fix: write “its §6.7, “Integral group torsors and Frobenius”” in line 1657, and “§1.1, “Finite isocrystals over the completed maximal unramified coefficient field”” in lines 492 and 1657.

## C02 — Untouched text: §5.1 (Hyperspecial Breuil–Kisin tensor frames), lines 1150–1152, imports an “integral reductive tensor-descent theorem” that none of the sections on its *Needs:* line states

An implementer of §5.1 cannot tell where the reductive torsor over Spec 𝔖 that the route trivializes comes from. The phrase occurs nowhere else in the repository. Of the sections §5.1 cites, FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.16 states that Kisin's functor is not exact. VectorBundlesAndIsocrystals §6.7 turns exact tensor functors into torsors. KP18 (Lemma 3.3.5 and its proof, p. 179) obtains the frame from three steps:

- exactness on the punctured spectrum (KP18, Theorem 3.3.2);
- the torsor that this exactness gives there;
- extending the resulting frame through the closed point.

§5.1's *Needs:* line cites none of the exactness statement, the vanishing or extension of reductive torsors on the punctured spectrum, or §4.1. The fix is to name these steps in the route and cite where each is stated: the exactness (§4.1 states it, but under Layer 4's k = 𝔽̄_p, whereas §5.1 also allows finite k), the dictionary of VectorBundlesAndIsocrystals §6.7, and the extension of a reductive torsor across the closed point (the purity statement that §4.3 cites).

## C03 — Untouched text: twelve supplier gaps inherited from main remain in the README

None of these gaps is new, but each one is a promise from another roadmap, and no section states it. They are `gap:scheme-local-model-representative`, `gap:scheme-local-model-hodge-immersion`, `gap:full-fixer-cutting-tensors`, `gap:parahoric-disc-purity`, `gap:full-fixer-component-reduction`, `gap:punctured-disc-torsor-patching`, `gap:tensor-isomorphism-flatness-descent`, `gap:formal-dvr-point-detection`, `gap:relative-crystalline-constants`, `gap:integral-hodge-realization-extension`, `gap:perfect-residue-period-torsor-comparison` and `gap:ordinary-levi-full-fixer`. Two of them appear in lines this change touched: `gap:parahoric-disc-purity` (§4.3's *Needs:* line) and `gap:perfect-residue-period-torsor-comparison` (in the scope paragraph). Both were already there on `main`.

The fix: state each one in its supplier as a new section at the end of the layer named in its contract under `## Exact supplier contracts`, and cite that section. Where a statement is special to this roadmap, state it here instead.

## N01 — Untouched text: 197 locators of the form “<key> line N”, throughout the README (for example “KP18 line 2404” in §4.3), point into line-numbered text extractions that readers do not have

Drop them, together with the sentence in the References preamble that explains them. The theorem, section and printed-page numbers that stand beside each one already locate the claim.

## Questions for the author

- In §5.1, the first case (k separably closed) does not require the integral group to be connected, while the second case (k finite) does. Is a reductive ℤ_p-group with disconnected fibres meant in the first case? If so, the Tannakian step needs the dictionary for that group. However, VectorBundlesAndIsocrystals §6.7 introduces its G with connected fibres, and the supplier contract (line 1657) applies the dictionary "to the connected parahoric reduction". That reduction exists only when the Galois image lies in 𝒢°(ℤ_p), which §4.2 proves only for algebraically closed k. What stopped me: the README does not say whether "reductive group over Z_p" includes disconnected fibres. Kisin17 Theorem 1.1.4 draws the same distinction.

## Verified sound

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.3 | VectorBundlesAndIsocrystals §6.7, “Integral group torsors and Frobenius” | yes, `### 6.7`, unit `####` inside it | yes: G-torsors on ℤ_p-schemes ↔ exact tensor functors, smooth affine G with connected fibres | applied to 𝒢°, connected; the citation this change rewrote |
| §4.3 | SchemeAndStackFoundations §1.15 | yes | yes: fppf torsors for flat, locally finitely presented G | untouched |
| §4.3 | SchemeAndStackFoundations §2.3 | yes | yes: H¹ as torsor classes | untouched |
| §4.3 | SchemeAndStackFoundations §0.6 | yes | yes: finite locally free sheaves extend across codimension ≥2 (Hartogs) | untouched |
| §4.3 | ReductiveGroupsPartII §RG2.3.3 | yes | yes: parahoric and Bruhat–Tits group schemes | untouched |
| §4.3 | ReductiveGroupsPartII §RG2.3.5 | yes | partly: stabilizer models; tensor cutting is a separate inherited contract | untouched |
| §4.3 | gap:parahoric-disc-purity | contract, line 1633 | inherited gap | C03 |
| Layer 4 Dependencies | VectorBundlesAndIsocrystals §6.7 | yes | yes, as for §4.3 | rewritten citation |
| Layer 4 Dependencies | FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.3.2–R07.3.3, R07.4.16–R07.4.25 | yes, all twelve headings | yes: weak admissibility, Kisin functor, Breuil–Kisin classifications | untouched |
| Layer 4 Dependencies | SchemeAndStackFoundations §§0.6, 4.1, 4.7–4.8 | yes | yes: Hartogs, lifting criterion, formal spectra and completions | untouched |
| §5.1 | VectorBundlesAndIsocrystals §6.7 | yes | yes for connected 𝒢; the disconnected case is the open question | rewritten citation |
| §5.1 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.16 | yes | yes: fully faithful ⊗-functor, stated not exact | untouched; C02 |
| §5.1 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.25 | yes | yes: φ*M/u ≅ D(H)(W) | untouched |
| §5.1 | ReductiveGroupsPartII §§RG2.3.3, RG2.3.5 | yes | yes, as for §4.3 | untouched |
| §5.1 | ReductiveGroupsPartII §RG2.3.7 | yes | yes: H¹(𝔽_q,H)=1 for smooth connected H | untouched |
| §5.1 | SchemeAndStackFoundations §§1.15, 2.3 | yes | yes: torsors and H¹ | untouched; no purity statement cited (C02) |
| Scope and ownership, line 1577 | VectorBundlesAndIsocrystals §6.7 | yes | yes: the sentence "states the integral scheme tensor–torsor dictionary" is true at this head | rewritten citation |
| Scope and ownership, line 1577 | PadicHodgeTheory §5.5 | yes, “General residue fields and the tensor torsor” | yes | untouched |

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| VectorBundlesAndIsocrystals §6.7 dictionary (cited by every changed line) | G=GL_n, 𝔾_m, trivial, on Spec ℤ_p | GL_n: torsor ↔ image of standard rep, rank n; 𝔾_m: line bundle ↔ weight-1 character; trivial: one torsor, functor M↦M⊗O | consistent | none |
| same, connected-fibre hypothesis | G = constant ℤ/2, base Spec 𝔽_p | dictionary still true (Broshi); H¹(𝔽_p,ℤ/2)=ℤ/2≠1, so only the Lang step needs connectedness | hypothesis narrower than needed, not false | question |
| §6.7 text, merge base vs head | body of the unit | identical apart from the heading id 6.7 and one added *Needs:* line | citation keeps its object | none |
| §4.3 tensor frames, hyperspecial | 𝒢=GL_n; rank 0 | H¹(U,GL_n)=1: bundle extends to reflexive, hence free, on 2-dim regular local 𝔖; rank 0: frame 0≅0 | frame exists, as R07.4.16's freeness predicts | none |
| §4.3, torus | 𝒢=𝔾_m | H¹(U,𝔾_m)=Pic(U)=Cl(𝔖)=0, 𝔖 a UFD | holds | none |
| §4.3 against §4.2's example | dilatation of GL₂, π₀=μ_(p−1), image diag(1,χ_cyc) | reduction diag(1,ζ)∉𝒢°, so §4.3's hypothesis "image in 𝒢°(ℤ_p)" fails | no conflict | none |
| §5.1, finite k | 𝒢=𝔾_m; 𝒢=O(2), p odd | H¹(𝔽_q,𝔾_m)=1 (Hilbert 90); O(2): π₀=ℤ/2, H¹(𝔽_p,ℤ/2)=ℤ/2≠1 | connectedness is needed and stated | none |
| §5.1, separably closed k | any smooth 𝒢 over henselian 𝔖 | H¹(𝔖,𝒢)=H¹(k,𝒢_k)=1 | trivialization holds; Tannakian step open | question, C02 |
| Headline theorems | Suggested.lean | no declaration; docstring names each as not statable; unchanged since merge base | consistent | none |

- Diff: 4 lines of README.md changed; no heading, id, layer or Lean declaration added or removed; merge-base README compared line by line.
- Cross-roadmap citations resolved: 18 rows above, in VectorBundlesAndIsocrystals at this head and at `66d1f26`, plus SchemeAndStackFoundations, ReductiveGroupsPartII, FiniteFlatGroupsAndIntegralPadicHodgeTheory and PadicHodgeTheory at this head.
- Open revisions of VectorBundlesAndIsocrystals (#5289, #5417): both keep the unit unnumbered under the same heading; no id clash with §6.7.
- Dependency check: `depcheck: 34 roadmaps, 153 edges, 0 problem(s)`.
- Elaboration: `lake env lean` on Suggested.lean exits 0 with no message (no declarations, no `sorry`).
- Automatic checks: all passed; the bare `import Mathlib` note is form only and is not raised.
- Source text opened: KP18 Theorem 3.3.2 and Lemma 3.3.5 (pp. 178–179; KP18 lines 2359–2420), and Kisin17 Theorem 1.1.4 (p. 7; Kisin17 lines 295–302).
- The seeded sample (0.2, 0.10, 1.5, 2.5, 3.1, 3.3, 4.1, 4.2, 4.5, 4.6, 5.3, 5.6, 5.7, 5.15, 5.18) falls outside the changed and affected text, so it was not re-checked.

Overlap check: I read ShimuraVarietiesPartII (main and the head of #4856), GeometricSatakeAndFusionPartII (main), BunGAndNewtonStrata (main) and PadicHodgeTheory (main and the head of #4856). These objects are shared:

- very-goodness and adapted deformations: owned here (§§2.10, 4.12) and cited by ShimuraVarietiesPartII;
- the tensor frames of §§4.3–4.4: owned here and cited by ShimuraVarietiesPartII;
- scheme local models: owned by GeometricSatakeAndFusionPartII and cited here;
- G-isocrystals and B(G): owned by PadicHodgeTheory §5.5 and cited here.

The change alters none of these.

Source independence: changed passages only. The four changed lines cite roadmap sections and carry no source wording or locator, so 0 passages were compared with 0 sources. The largest share of locators is KPZ26's, with 137 of 430 source-key occurrences. The arrangement was not compared, because no layer was added, removed or reordered.

Research link: Layers 2–6 are the local tensor-display deformation theory (very-good embeddings, versal adapted deformations, ordinary lifts) behind the integral models of abelian-type Shimura varieties of Kisin–Pappas–Zhou (KPZ26, 2026) and the independence of ℓ of Kisin–Zhou (KZ25, 2025). This rests on the README's summary and references, and on KP18 §3.3 as read here.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
