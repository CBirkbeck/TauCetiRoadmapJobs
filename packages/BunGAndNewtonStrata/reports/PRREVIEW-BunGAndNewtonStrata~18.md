# Review of BunGAndNewtonStrata (pull request #4629 at 0c812c7)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 12 changed lines since `66d1f26`. The change rewrites six citations of VectorBundlesAndIsocrystals in §§1.20, 2.8, 3.10 and 4.8 from layer form to §4.2 and §6.1; the folder's text is the same as at the head read last time, and every check was made again at this head. Sections 4.2 and 6.1 of the supplier hold the cited subsections and state what each citing section uses: the endomorphism algebra and its invariant in §1.20, the slope-zero equivalence and semicontinuity behind FS Theorem III.2.4 in §2.8, the slope-zero equivalence in §3.10, and the classification and relative filtration in §4.8. No statement changes. Accepted, with two small corrections and one format note, none blocking: the description's sentence on citations still does not hold for this folder, and the other two remarks concern untouched text. Nothing is left for a human to decide.

## C01 — The description says that citations naming a single section now name it, but in this README 27 such citations of VectorBundlesAndIsocrystals keep the layer form

The description says "Citations elsewhere that name a single section's title or object now name that section, except where an entry below says otherwise", and it has no entry for BunGAndNewtonStrata. In this folder the change rewrites six citations, all of VectorBundlesAndIsocrystals Layers 4 and 6. Outside the supplier contracts it leaves 27 others in layer form, although each names a numbered section's heading or a subsection of one. Examples:

- line 82, Layer 0, "Ramified coefficient rings and coefficient changes": the heading of §0.1;
- line 1364, Layer 4, "Geometric classification of vector bundles": line 1612 cites the same subsection as §4.2;
- lines 1580 and 1620, Layer 6, "Geometric family filtrations and cohomology": the heading of §6.1;
- lines 619 and 625 of §1.20, which the change itself rewrites: Layer 1, "Arithmetic Brauer invariant and slope normalization" and "Division endomorphisms of a simple isocrystal", both in §1.2.

A reader who trusts the description expects one form; the README uses both, side by side in one *Needs:* line. Every one of these citations still resolves, so either repair would do:

- add an entry: "BunGAndNewtonStrata: no layer is divided. Its citations of VectorBundlesAndIsocrystals Layers 4 and 6 in §§1.20, 2.8, 3.10 and 4.8 name §4.2 and §6.1; its other citations of that roadmap stay layer citations"; or
- rewrite the remaining 27 citations to §§0.1, 1.1, 1.2, 2.1, 4.1, 4.2 and 6.1.

## C02 — Untouched text: in the References, the Kot97 entry links to a third party's copy, not the author's

The Kot97 link (line 1902) points to a teaching directory at Pisa (`people.dm.unipi.it/maffei/didattica/…/Kottwitz.pdf`), not to the author or the journal. That is not a legal place for the text. Cite the article as published (Compositio Mathematica 109, 1997) by its DOI or journal page instead. This pull request does not touch the entry; the repair belongs in a separate pull request.

## N01 — Untouched text: the *Needs:* lines of §§1.46 and 1.47 leave out sections that their Checks cite

- §1.46: its Checks cite §§1.11, 1.36 and 1.38 and EndoscopicTransferAndUnitaryTraceComparison §1.14; none is in its *Needs:* line (line 1045).
- §1.47: its Check cites §1.42 and EndoscopicTransferAndUnitaryTraceComparison §1.2; neither is in its *Needs:* line (line 1064).

List them, or mark them "(Checks only)". This pull request touches neither section.

## Previous findings

The previous review, of this same folder text at an earlier head of this pull request, had no finding.

- C01 (description sentence on citations) — not repaired: the sentence now carries "except where an entry below says otherwise", but no entry covers this folder. Raised again as C01.
- C02 (Kot97 link) — not repaired; untouched text the change does not affect. Raised again as C02.
- N01 (*Needs:* lines of §§1.46 and 1.47) — not repaired; untouched text the change does not affect. Raised again as N01.

## Verified sound

| Statement | Instances | Values computed | Result |
|---|---|---|---|
| §1.20 sign against VectorBundlesAndIsocrystals §4.2, “Stable-bundle division endomorphism comparison” | `λ=1/3`, `1/2`, `0`, `2` | Supplier: `End_Φ(D(−d,h))≅D_{d/h}`, inv `d/h`. With `d=−a`: `λ=1/3` gives inv `−1/3=2/3`; `1/2` gives `1/2` either sign; `h=1` gives `A=E`, inv `0` | agrees with §1.20 and its Remark |
| §1.20 Morita equivalence (FS Example III.4.4, pp. 101–102) | `h=2`; `E=E_b` | `Hom(E_b,E)` has `O`-rank `4=h²`, rank one over `A_λ⊗O`; `E=E_b` gives `A_λ⊗O` itself; FS's `Hom(E,E(D,φ))` is the left-module variant | holds; sidedness as the Hypotheses say |
| §2.8 (seeded; FS Theorem III.2.4, pp. 91–92) against §6.1, “Slope-zero bundles and E-local systems” | `GL₁`, `S=Spa C`; `O(1)⊕O(−1)`; `PGL₂` basic, `κ=1` | `Aut(O)=H⁰(X_C,O)^×=E^×=G(E)`; degree `0`, slopes `±1`: excluded by "every slope zero"; `PGL₂`: `ν=0`, `κ≠0`, outside `Bun^1` | holds; FS's proof invokes Corollary II.2.20, which §6.1 states |
| §2.8 against §6.1, “Geometric family filtrations and cohomology” | openness of `ν=0` | FS's proof uses Theorem III.2.3; §6.1 states upper semicontinuity of HN polygons (FS II.2.19(i)); polygon ≥ zero polygon, so `ν=0` is open | covers the step |
| §2.7 (seeded; cited by §§2.8, 3.10; FS Lemma III.2.6, p. 92) | `H=1`; `H=ℤ_p`; `H=S₃` | `H=1`: torsor `S`, section `id`; `ℤ_p`: limit of split finite étale covers; discrete `H`: étale cover of s.t.d. `S` splits | holds; source requires first-countable `H`, as §2.7 does |
| §3.10 (FS Remark III.5.4, p. 106) against §6.1 | `GL₂`, `E_b=O⊕O(1)`; basic `b` | `J̃_b=(E^×)²⋉BC(O(1))`, `J_b(E)=(E^×)²`; basic: positive part trivial, `J̃_b=J_b(E)` | slope-zero piece gives the `J_b(E)`-torsor |
| §4.8 (FS Example V.3.1, p. 173) against §4.2, “Geometric classification of vector bundles” | `0→O→E→O(1)→0` | rank `2`, degree `1`; `Hom(O(λ),O(1))=0` for `λ>1`, so slopes `(1,0)` or `(1/2,1/2)`: `O⊕O(1)` or `O(1/2)`; `Ext¹(O(1),O)=H¹(O(−1))≠0` | holds; matches the source's two cases |
| Headline `wittGL_isocrystal_classes` (§0.6) | `n=0`; `n=1`, `b=p^m` | `GL_0` trivial: one class, iff holds; `n=1`: `c=g p^m σ(g)⁻¹` iff `v(c)=m` iff isocrystals isomorphic (`k` alg. closed case) | unchanged; consistent |
| Headline `wittGL_newton_classification` (§1.11) | `n=2`: `(1/2,1/2)`, `(1/2,0)`; `b=[[0,1],[p,0]]` | `(1/2,1/2)` has multiplicity `2`, divisible by denominator `2`: admissible; `(1/2,0)`: `2∤1`, excluded; `bσ(b)=p·I`, slopes `(1/2,1/2)` | unchanged; consistent |
| §1.46 Check (N01) | `SL₂`, elliptic `T` | `π₁(SL₂)=0`, `X_*(T)_Γ=ℤ/2`; both classes of `B(T)` lie over `[1]` | true; §1.11 not in *Needs:* |
| §1.47 Check (N01) | `E=ℚ₃`, `E′=E(√3)` | `−1=√3/σ(√3)`, `v_{E′}(√3)=1`, so `κ̃(−1)=1∈ℤ/2` | true; §1.42 not in *Needs:* |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.20 (outline, *Needs:*) | VectorBundlesAndIsocrystals §4.2, “Stable-bundle division endomorphism comparison” | yes, under `### 4.2 Classification and Hom/Ext calculations` at this head | yes: `End_Φ(D(−d,h))≅End(O(d/h))≅D_{d/h}`, invariant `d/h` | sign matches `A_λ≅D_{−λ}` |
| §1.20 (text, outline, *Needs:*) | VectorBundlesAndIsocrystals Layer 1, “Arithmetic Brauer invariant and slope normalization” and “Division endomorphisms of a simple isocrystal” | yes, both in §1.2 | yes: `inv_E[D_λ]=λ`, arithmetic Frobenius, `Πx=σ(x)Π`; the presentation of `End_Φ(D(s,r))` | untouched items, layer form (C01) |
| §1.20 *Needs:* | ReductiveGroups Layer 7 (structure theory) | yes, §§7.1–7.4 | not used by the statement or outline | over-listed need, untouched item |
| §2.8 (outline, *Needs:*) | VectorBundlesAndIsocrystals §6.1, “Slope-zero bundles and E-local systems” | yes, a subsection of §6.1 | yes: local systems ↔ bundles with every geometric slope zero (FS Corollary II.2.20) | |
| §2.8 *Needs:* | VectorBundlesAndIsocrystals §6.1, “Geometric family filtrations and cohomology” | yes, the heading of §6.1 | yes: semicontinuity of HN polygons | |
| §2.8 *Needs:* | VStackSheavesAndLisseCategories §VS4.0 | yes | yes: `Bun_G`, its Newton and Kottwitz maps and strata | untouched item |
| §2.8 *Needs:* | ReductiveGroups Layer 7 (structure theory) | yes | not used by the outline | over-listed need, untouched item |
| §2.8 *Needs:* | DiamondsAndVStacks Layer D3 | yes, on `main`; §D3.10 Locally profinite torsors | yes: pro-étale torsors under `G(E)` behind `[*/G(E)]` | untouched item |
| §3.10 *Needs:* | VectorBundlesAndIsocrystals §6.1, “Slope-zero bundles and E-local systems” | yes | yes | |
| §3.10 *Needs:* | VectorBundlesAndIsocrystals Layer 5, “Two-term Banach–Colmez geometry” | yes, in Layer 5's undivided block | yes: the positive Banach–Colmez graded pieces | untouched item; a layer citation is the right form here |
| §3.10 *Needs:* | VStackSheavesAndLisseCategories §VS4.0; DiamondsAndVStacks Layer D3 | yes | yes: `J̃_b` and its filtration; §D3.10 representability | untouched items |
| §4.8 *Needs:* | VectorBundlesAndIsocrystals §4.2, “Geometric classification of vector bundles” | yes | yes: every bundle on `X_C` is a sum of `O(λ)` | |
| §4.8 *Needs:* | VectorBundlesAndIsocrystals §6.1, “Geometric family filtrations and cohomology” | yes | yes: relative HN filtration | |
| §4.8 *Needs:* | VectorBundlesAndIsocrystals Layer 5, “Two-term Banach–Colmez geometry” and “Ordinary Banach–Colmez properness” | yes, both in Layer 5 | yes: `BC(O(−1)[1])` and projectivized `BC` | untouched items |

- Source locators read in FS (arXiv v4, printed page numbers read from the running heads): Theorem III.2.4 and proof, pp. 91–92 (FS21 lines 3470–3492); Lemma III.2.6, p. 92 (lines 3497–3502); Proposition III.4.2, Corollary III.4.3, Example III.4.4, pp. 101–102 (lines 3833–3863); Remark III.5.4, p. 106 (lines 4056–4059); Example V.3.1, p. 173 (lines 6662–6679). 5 locators, all agree with the README.
- Seeded sample: §2.8 lies in the change and §2.7 is cited by two changed *Needs:* lines; both are in the table. The other 13 targets are untouched text the change does not affect.
- Cross-roadmap citations resolved at this head: the 6 rewritten ones, and the 9 untouched ones in the four changed sections (table above). VectorBundlesAndIsocrystals does not cite BunGAndNewtonStrata, so no cycle.
- Record: no heading, layer or id is removed or retitled (0 headings removed, 0 added); `Suggested.lean` is unchanged since the merge base.
- Automatic checks: all passed. Dependency check output: `depcheck: 35 roadmaps, 157 edges, 0 problem(s)`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/BunGAndNewtonStrata/Suggested.lean` gives two `declaration uses sorry` warnings (lines 102 and 131) and nothing else. The seven elaborated signatures were compared with §§0.6 and 1.11; none lost a binder.
- Description against the head: "against `main` it changes 87 READMEs" agrees (87 files); BunGAndNewtonStrata is rightly absent from the list of divided roadmaps; one sentence does not hold for this folder (C01).
- Other open pull request changing this folder: the meta pull request marking the core roadmaps; its head and this one merge cleanly.

Overlap check: read HeckeStacksAndLocalShtukas, IgusaVarietiesAndTorsionConcentration and AdmissiblePairsAndPadicHodgeStructures; nothing shared. The change adds no object; the slope-zero equivalence and the classification it cites belong to VectorBundlesAndIsocrystals, and the three roadmaps cite this one for `B(G)`, `J_b` and `Bun_G` without owning them.

Source independence: changed passages only. 2 passages compared (the rewritten outlines of §§1.20 and 2.8) with 1 source (FS: Example III.4.4 and the proof of Theorem III.2.4); the longest shared run is the standard term "E-local systems". The four rewritten *Needs:* lines carry only citations. Largest share of the README's source lines: FS, 30 of 81. Arrangement not compared: no layer is added, removed or reordered.

Research link: Layers 2–4 build the geometry of Bun_G from Fargues–Scholze (Geometrization of the local Langlands correspondence, 2021, Chapters III and V) on Kottwitz's B(G) (1985, 1997); HeckeStacksAndLocalShtukas consumes them. This rests on the README's summary and on FS Chapters III and V as read here.

## Not verifiable

- FS page numbers in the copy the References list (the author's page): not compared. In arXiv v4 the cited items fall on the pages the README gives.

## Source issues

- none

## For the human reviewers

- none
