# Review of FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII (pull request #4629 at 1fc077c)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 8 changed lines since `66d1f26`. The change rewrites four citations of VectorBundlesAndIsocrystals Layer 6 as citations of its §6.7; each resolves at this head, where §6.7 holds the unit “Integral group torsors and Frobenius” with the tensor–torsor dictionary that §§4.3 and 5.1 and the scope paragraph rely on, and the source locators of §4.3 (the one sampled section the change touches) were read at their places. The folder is unchanged since the previous review, whose remarks therefore all stand: there is no finding, so the folder is accepted with three small corrections and one format note, none blocking. One correction concerns the change itself (three sibling citations left as layer citations); the other two and the format note concern untouched text and belong in a separate pull request. One question for the author remains; nothing is left for the human reviewers to decide.

## C01 — Three more citations of a single VectorBundlesAndIsocrystals unit by its title are still layer citations, so the README cites one unit in two ways and the description's sentence does not hold for it

A reader who compares the *Needs:* lines of §§4.3 and 5.1 (now “§6.7”) with the supplier contract sees two locators for the same unit, and the description's sentence that citations naming "a single section's title or object now name that section, except where an entry below says otherwise" is not true of this README, for which the description has no entry. The contract paragraph under “From TauCetiRoadmap.VectorBundlesAndIsocrystals and TauCetiRoadmap.PadicHodgeTheory” (line 1657) still reads “its Layer 6, “Integral group torsors and Frobenius””. That paragraph and §2.0's *Needs:* line (line 492) also cite “Layer 1, “Finite isocrystals over the completed maximal unramified coefficient field””, a unit that at this head sits in VectorBundlesAndIsocrystals §1.1 (“Coefficient category and rational blocks”). All three still resolve, so nothing is false.

The fix: write “its §6.7, “Integral group torsors and Frobenius”” in line 1657 and “§1.1, “Finite isocrystals over the completed maximal unramified coefficient field”” in lines 492 and 1657; or add an entry to the description saying these three stay layer citations.

## C02 — Untouched text: §5.1 (Hyperspecial Breuil–Kisin tensor frames), lines 1148–1152, imports an “integral reductive tensor-descent theorem” that no section on its *Needs:* line states

An implementer of §5.1 cannot tell where the reductive torsor over Spec 𝔖 that the route trivializes comes from. Of the sections §5.1 cites, FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.16 gives a fully faithful tensor functor (not an exact one), and VectorBundlesAndIsocrystals §6.7 turns exact tensor functors into torsors. KP18 (Lemma 3.3.5 and its proof, p. 179; KP18 lines 2404–2420) obtains the frame in three steps: exactness on the punctured spectrum (KP18 Theorem 3.3.2), the torsor this gives there, and the extension of the resulting isomorphism through the closed point. §5.1's *Needs:* line cites none of the exactness statement, the extension of reductive torsors across the closed point, or §4.1.

The fix: name the three steps in the route and cite where each is stated: the exactness (§4.1 states it, under Layer 4's k = 𝔽̄_p, while §5.1 also allows finite k), the dictionary of VectorBundlesAndIsocrystals §6.7, and the purity statement §4.3 cites.

## C03 — Untouched text: twelve supplier gaps inherited from main remain in the README

Each is a statement asked of another roadmap that no section states: `gap:scheme-local-model-representative`, `gap:scheme-local-model-hodge-immersion`, `gap:full-fixer-cutting-tensors`, `gap:parahoric-disc-purity`, `gap:full-fixer-component-reduction`, `gap:punctured-disc-torsor-patching`, `gap:tensor-isomorphism-flatness-descent`, `gap:formal-dvr-point-detection`, `gap:relative-crystalline-constants`, `gap:integral-hodge-realization-extension`, `gap:perfect-residue-period-torsor-comparison` and `gap:ordinary-levi-full-fixer`. Two stand in lines this change touched (`gap:parahoric-disc-purity` in §4.3's *Needs:* line, `gap:perfect-residue-period-torsor-comparison` in the scope paragraph); both were there on `main` and the change did not introduce them.

The fix: state each in its supplier as a new section at the end of the layer its contract under `## Exact supplier contracts` names, and cite that section; a statement special to this roadmap is stated here instead.

## N01 — Untouched text: 197 locators of the form “<key> line N”, throughout the README (for example “KP18 line 2404” in §4.3), point into line-numbered text extractions that readers do not have

Drop them, with the sentence of the References preamble that explains them; the theorem, section and printed-page numbers beside each already locate the claim.

## Questions for the author

- In §5.1 the first case (k separably closed) does not require the integral group to be connected, while the second (k finite) does. Is a reductive ℤ_p-group with disconnected fibres meant in the first case? If so the Tannakian step needs the dictionary for that group, whereas VectorBundlesAndIsocrystals §6.7 states it for a smooth affine group with connected fibres. What stopped me: the README does not say whether "reductive group over Z_p" allows disconnected fibres.

## Verified sound

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.3 | VectorBundlesAndIsocrystals §6.7, “Integral group torsors and Frobenius” | yes: `### 6.7 The integral boundary and group torsors`, the unit a `####` in it | yes: G-torsors on a ℤ_p-scheme ↔ exact tensor functors on `Rep_{ℤ_p}(G)`, G smooth affine with connected fibres | applied to 𝒢°, connected; rewritten citation |
| §4.3 | SchemeAndStackFoundations §1.15 | yes, “Torsors, torsor classes and the multiplicative group” | yes: fppf torsors | untouched |
| §4.3 | SchemeAndStackFoundations §2.3 | yes, “Torsors and the first cohomology” | yes: H¹ as torsor classes | untouched |
| §4.3 | SchemeAndStackFoundations §0.6 | yes, “Reflexive sheaves, reflexive hulls and Hartogs” | yes: extension across codimension ≥ 2 | untouched |
| §4.3 | ReductiveGroupsPartII §RG2.3.3 | yes, “Bruhat–Tits and parahoric group schemes” | yes | untouched |
| §4.3 | ReductiveGroupsPartII §RG2.3.5 | yes, “integral models of stabilizers …” | partly: stabilizer models; tensor cutting is an inherited contract | untouched; C03 |
| §4.3 | gap:parahoric-disc-purity | contract paragraph only | inherited gap | C03 |
| Layer 4 Dependencies | VectorBundlesAndIsocrystals §6.7 | yes | yes, as for §4.3 | rewritten citation |
| Layer 4 Dependencies | FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.3.2–R07.3.3, R07.4.16–R07.4.25 | yes, twelve headings | yes: weak admissibility, Kisin's functor, Breuil–Kisin classifications and comparisons | untouched |
| Layer 4 Dependencies | SchemeAndStackFoundations §§0.6, 4.1, 4.7–4.8 | yes | yes: Hartogs, lifting criterion, formal spectrum, formal completion | untouched |
| §5.1 | VectorBundlesAndIsocrystals §6.7 | yes | yes for connected 𝒢; the disconnected case is the question | rewritten citation |
| §5.1 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.16 | yes | yes: fully faithful ⊗-functor on crystalline lattices | untouched; C02 |
| §5.1 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.25 | yes | yes: comparison of the Breuil–Kisin module with the contravariant crystal | untouched |
| §5.1 | ReductiveGroupsPartII §§RG2.3.3, RG2.3.5 | yes | yes, as for §4.3 | untouched |
| §5.1 | ReductiveGroupsPartII §RG2.3.7 | yes, “Lang's theorem and lifting” | yes: Lang map onto for smooth connected H over 𝔽_q | untouched |
| §5.1 | SchemeAndStackFoundations §§1.15, 2.3 | yes | yes: torsors and H¹; no purity statement cited | untouched; C02 |
| Scope and ownership, line 1577 | VectorBundlesAndIsocrystals §6.7 | yes | yes: "states the integral scheme tensor–torsor dictionary" is true of the unit's text | rewritten citation |
| Scope and ownership, line 1577 | PadicHodgeTheory §5.5 | yes, “General residue fields and the tensor torsor” | yes | untouched |

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| VectorBundlesAndIsocrystals §6.7 dictionary (cited by every changed line) | G = GL_n, 𝔾_m, trivial group, base Spec ℤ_p | GL_n: torsor ↔ rank-n bundle (image of standard rep); 𝔾_m: line bundle ↔ weight-1 character; trivial: one torsor, M ↦ M⊗O | consistent | none |
| same, connected-fibre hypothesis | G = constant ℤ/2 over 𝔽_p | H¹(𝔽_p, ℤ/2) = ℤ/2 ≠ 1: only the Lang step needs connectedness | hypothesis used where stated | question |
| citation keeps its object | VectorBundlesAndIsocrystals README at `66d1f26`, on main, at this head | unit title identical in all three; `### 6.7` exists only at this head; main has the unit unnumbered under Layer 6 | §6.7 resolves within this pull request | none |
| §4.3 (sampled; *Needs:* line changed), 𝒢 = GL_n | rank n ≥ 0 | H¹(U, GL_n) = 1: bundle on U extends to a reflexive, hence free, module on regular 2-dimensional 𝔖; n = 0: 0 ≅ 0 | frame exists | none |
| §4.3, torus | 𝒢 = 𝔾_m | H¹(U, 𝔾_m) = Pic(U) = Cl(𝔖) = 0 (𝔖 a UFD) | holds | none |
| §4.3 against §4.2's example | dilatation of GL₂, π₀ = μ_(p−1), image diag(1, χ_cyc) | reduction diag(1, ζ), ζ ≠ 1, lies outside 𝒢°: §4.3's hypothesis "image in 𝒢°(ℤ_p)" fails | no conflict | none |
| §4.3 against KP18 Lemma 3.3.5 | hypotheses side by side | source: H¹(D^×, 𝒢°) = 1 and ρ through 𝒢°(ℤ_p); README: the same two | agree | none |
| §5.1, finite k | 𝒢 = 𝔾_m; 𝒢 = O(2), p odd | H¹(𝔽_q, 𝔾_m) = 1; O(2): π₀ = ℤ/2, H¹(𝔽_p, ℤ/2) = ℤ/2 ≠ 1 | connectedness needed and stated | none |
| §5.1, separably closed k | smooth 𝒢 over henselian 𝔖 | H¹(𝔖, 𝒢) = H¹(k, 𝒢_k) = 1 | trivialization holds; Tannakian step open | question, C02 |
| Headline theorems | `Suggested.lean` | no declaration; docstring names each headline as not statable; file identical to the merge base | consistent | none |

- Previous review's remarks: no finding to repair; C01 not repaired (lines 492 and 1657 unchanged); C02, C03, N01 and the question concern untouched text and stand. The folder is byte-identical to the head the previous review read.
- Diff: 4 lines of README.md changed; no heading, id, layer or Lean declaration added or removed.
- Seeded sample: of the fifteen targets only §4.3 lies in changed or affected text. Its three locators read at their places: KP18 Lemma 3.3.5 and Corollary 3.3.6, pp. 179–180 (KP18 lines 2404–2432); KZ25 Proposition 3.3.2, p. 25 (KZ25 lines 1083–1097); Anschuetz22 Proposition 10.3, p. 33 (Anschuetz22 lines 1388–1392). All match.
- Cross-roadmap citations resolved: 18 rows above, each heading opened at this head; VectorBundlesAndIsocrystals also read on main and at the heads of the two other open pull requests that change it (the unit is unnumbered there; no clash with §6.7).
- Dependency check: `depcheck: 29 roadmaps, 132 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII/Suggested.lean` exits 0 with no message (no declaration, no `sorry`).
- Automatic checks: all passed; the note on the bare `import Mathlib` is form only and not raised.
- Downstream use: not rerun (a review of the change; no statement changed).

Overlap check: read ShimuraVarietiesPartII (main), GeometricSatakeAndFusionPartII (main), BunGAndNewtonStrata (main, and its folder at this head) and PadicHodgeTheory (main); very-goodness, adapted deformations and the tensor frames of §§4.3–4.4 are owned here and cited by ShimuraVarietiesPartII; scheme local models are owned by GeometricSatakeAndFusionPartII and cited here; G-isocrystals and B(G) are owned by PadicHodgeTheory §5.5 and cited here. The change alters none of these. The other open pull request that changes this folder merges cleanly with this one.

Source independence: changed passages only; the four changed lines cite roadmap sections and carry no source wording, so 0 passages compared with 0 sources (§4.3's untouched statement was set beside KP18 Lemma 3.3.5: own words, no shared run beyond the formula); largest share KPZ26; arrangement not compared, no layer added, removed or reordered.

Research link: Layers 2–6 are the local tensor-display deformation theory (very-good embeddings, versal adapted deformations, ordinary lifts) behind the integral models of abelian-type Shimura varieties of Kisin–Pappas–Zhou (KPZ26, 2026) and the independence of ℓ of Kisin–Zhou (KZ25, 2025); rests on the README's summary and references and on KP18 §3.3 and KZ25 §3.3 as read here.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
