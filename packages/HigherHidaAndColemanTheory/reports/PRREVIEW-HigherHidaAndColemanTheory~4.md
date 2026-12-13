# Review of HigherHidaAndColemanTheory (pull request #4629 at 1fc077c)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 4 changed lines since `66d1f26`. The change replaces the slug citations of three AdicCoefficientsAndComparisons sections by the ids §§L2.3, L2.7, L2.8, in the *Needs:* line of §2.2 and in the Layer 2 Dependencies; this pull request gives those ids to the same three sections, whose statements are unchanged and cover what §2.2 uses (BP-Hida Lemmas 2.1.4–2.1.6, p. 7, read at the text). The folder is the same as at the head the previous review read, which had no finding. There are no findings; one small correction (the ten supplier gaps inherited from `main`) and one format note, both on untouched text and neither blocking. Nothing is left for a human to decide.

## C01 — Untouched text: `README.md`, Exact supplier contracts and the *Needs:* lines that cite them: ten supplier gaps from `main` are still stated as contracts on other roadmaps

The README on `main` asks its suppliers for ten statements that none of them makes: `gap:solid-localization-kernel` and `gap:discrete-adic-solid-comparison` (SolidAnalyticRings), `gap:coherent-correspondences` and `gap:abelian-subcanonical-vanishing` (AutomorphicBundlesPartII), `gap:siegel-ordinary-igusa` and `gap:klingen-height-one-igusa` (HodgeTateAndCanonicalSubgroups), `gap:abelian-affinoid-basis` (PerfectoidShimuraVarieties), `gap:projective-banach-cohomology` (AdicSpacesPartIII), `gap:banach-support-duality` (AdicSpacesPartIV) and `gap:klingen-lci-model` (ShimuraCompactifications). The targets that cite them rest on statements no roadmap makes. This pull request did not add them: the changed Layer 2 Dependencies line (line 273) carries three of them over unchanged. In a separate pull request, state each one in its supplier as a new section at the end of the layer the contract names and cite that section, or state it here when it is special to this roadmap.

## N01 — Untouched text: `README.md`, "From TauCetiRoadmap.AdicCoefficientsAndComparisons" (lines 1495–1497) names the three sections by slug only

§2.2 and the Layer 2 Dependencies now cite §§L2.3, L2.7, L2.8, while the supplier contract lists `L2/strict-from-dense`, `L2/cartier-boundary-cofinal` and `L2/vector-bundle-extension-cofinal`. Both forms resolve, since each supplier heading carries its id and its slug; writing the id before each slug in the contract would let a reader match it to the *Needs:* line without opening the supplier.

## Verified sound

Previous review (of the same folder text, at 233ef48): accepted with no finding, so there is nothing to repair. Its C01 and N01 concern untouched text and stand as C01 and N01 above; `git diff 233ef48 1fc077c` shows no change in this folder, and in AdicCoefficientsAndComparisons only the repairs of that folder's own review (L2.10/L2.11), none in L2.3, L2.7 or L2.8.

| Statement | Instances tried | Values computed (one side / other side) | Result |
| --- | --- | --- | --- |
| §2.2 route: blow-up maps are strict ← AdicCoefficientsAndComparisons §L2.3 | X=𝔸¹_𝔽₂ in ℙ¹; X̄′=ℙ¹⊔Spec 𝔽₂ with the point ↦ 0 | dense source: ξ⁻¹(X)=X. Non-dense X̄′: ξ⁻¹(X)=𝔸¹⊔pt≠X, not strict; L2.3 and BP-Hida 2.1.4 both assume density | agrees |
| §2.2(3) Cartier refinement ← §L2.7, S=Spec ℤ/4 | X=𝔸¹⊂ℙ¹_(ℤ/4), chart (ℤ/4)[u] at ∞ | u nonzerodivisor ⇒ V(u) Cartier already. Reduced boundary ideal m=(2,u): m²=(2u,u²)∌2, dim m/m²=2, not invertible; blow-up needed, iso over X | agrees |
| §2.2(4) bundle refinement ← §L2.8 | ℙ³_𝔽ₚ∖{x̄}, F=ker(O(−1)³→O) | rank 2; at x̄ the pushforward is the syzygy module of (x,y,z), 3 generators, not free; free of rank 2 after blowing up x̄ | agrees |
| Hypotheses of §2.2 against §§L2.3, L2.7, L2.8 | S=Spec ℤ/p^s, s=1,2 | §2.2: noetherian affine S, no reducedness. L2.7, L2.8: noetherian affine S, separated finite type; L2.3: none; L2.8 rank locally constant, automatic for finite locally free | covered |
| Supplier text under the new ids | L2.3, L2.7, L2.8, merge base vs head | statement lines changed: 0; headings gain the ids and keep the slugs; only *Needs:* lines rewritten | same sections |
| Headline amplitude §4.9/§8.4 (unchanged, cited for the record) | g=1,2,3 | dimension g(g+1)/2 = 1, 3, 6; 0 changed lines in Layers 4 and 8; `Suggested.lean` has 0 declarations and names 10 headlines not statable | unchanged |
| Pull request text | "changes 87 READMEs" | 87 files changed against the merge base, all `README.md`; here 3 slug citations → 3 ids on 2 lines | agrees |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §2.2 | AdicCoefficientsAndComparisons §L2.3 | head, heading L2.3 (`L2/strict-from-dense`; slug-only on main) | yes: a map of compactifications with topologically dense source is strict, also non-reduced | strictness of each blow-up |
| §2.2 | AdicCoefficientsAndComparisons §L2.7 | head, heading L2.7 (`L2/cartier-boundary-cofinal`) | yes: Cartier-boundary compactifications initial with strict refinements, noetherian affine S | route of (3) |
| §2.2 | AdicCoefficientsAndComparisons §L2.8 | head, heading L2.8 (`L2/vector-bundle-extension-cofinal`) | yes: extension compactifications initial, strict refinements, no integrality of S | used in (4) |
| §2.2 | AutomorphicBundlesPartII §3.1 | main and head, unchanged by this pull request | yes: cohomological correspondences | citation unchanged |
| §2.2 | AutomorphicBundlesPartII §3.10 | main and head, unchanged | yes: contracted support filtrations | citation unchanged |

- Source locators checked against the text: 3 (BP-Hida Lemmas 2.1.4, 2.1.5, 2.1.6, printed page 7; BP-Hida lines 300–329); each matches the contract entry behind the changed citation.
- Seeded sample: none of the fifteen targets lies in the changed or affected text; none was reopened.
- Cross-roadmap citations on the two changed lines: 26 section citations; the three changed ones opened at this head, SolidAnalyticRings §§7.2–7.4 and AutomorphicBundlesPartII §§3.1, 3.10 headings confirmed; AutomorphicBundlesPartII, DeformationAndDerivedPatchingAlgebra, PadicFamilies, SchemeAndStackFoundations and IntegralHeckeAndGaloisDeterminants are not changed by this pull request. The citation resolver reports none found nowhere.
- Library declarations: none added or changed by the diff; `Suggested.lean` declares nothing, so no `#check` comparison and no one-tactic probe.
- Automatic checks rerun on this head: every text check 0. Elaboration of `Suggested.lean`: no error, no warning.
- Dependency check: `depcheck: 29 roadmaps, 142 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Record: 9 layers at the merge base, 0 removed, 0 retitled, 0 headings changed.
- Outside the folder: 86 other changed files, all READMEs of folders that belong to this pull request.

Overlap check: read PadicFamiliesPartII, AutomorphicBundlesPartII, OverconvergentAutomorphicForms; nothing shared. The compactification refinements are owned by AdicCoefficientsAndComparisons §§L2.3, L2.7, L2.8 and cited here; #5417 changes this folder and merges cleanly with this head.

Source independence: changed passages only: 2 passages compared with 1 source (BP-Hida §2.1, p. 7), none shared, both being lists of section citations; largest share BP-Coleman among the README's locators; contents not compared, since no layer is added, removed or reordered.

Research link: the headline targets are the main theorems of Boxer–Pilloni on higher Hida theory for Siegel modular forms (2026) and higher Coleman theory (2021), with Pilloni's singular-weight results (2020); the changed §2.2 is the compactification input of BP-Hida §2.1. Rests on the README's Summary and References and on BP-Hida p. 7.

## Not verifiable

- Humphreys-BGG (cited in §6.5) is recorded as uncertified and was not read; it lies outside the change.
- Ownership against open pull requests was checked through the overlap report and the 31 checked-out heads, not against every open head.

Automatic checks set aside as false positives: the rerun reported the other roadmap folders this pull request changes as changes outside the folder that are not supplier additions; each belongs to this pull request and has a review of its own.

## Source issues

- **Misprint** in BP-Hida at Lemma 2.1.5, proof, p. 7: the source says to blow up X along the ideal of the boundary; it should be the compactification X̄ that is blown up along that ideal; affects nothing.
- **Gap** in BP-Hida at Lemma 2.1.6, proof, p. 7: the source blows up a coherent extension to make its strict transform locally free without arranging schematic density of X or constant rank, which the cited blow-up lemma needs; it should first pass to the closures of the constant-rank pieces of X; affects the proof.

## For the human reviewers

- none
