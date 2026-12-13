# Review of HigherHidaAndColemanTheory (pull request #4629 at 233ef48)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 4 changed lines since `66d1f26`. The change rewrites the citation of three AdicCoefficientsAndComparisons sections, in the *Needs:* line of §2.2 and in the Layer 2 Dependencies, from slugs to the ids §§L2.3, L2.7, L2.8. This pull request gives those ids to AdicCoefficientsAndComparisons, and they name the same three sections, whose statements are unchanged and cover what §2.2 uses (BP-Hida Lemmas 2.1.4–2.1.6, p. 7, read at the text). The suppliers the pull request revises elsewhere (SolidAnalyticRings §§7.2–7.4, AutomorphicFormsOnReductiveGroups §6.7, LieHighestWeight) keep every section this roadmap cites. There are no findings. One small correction (the ten supplier gaps inherited from `main`) and one format note, neither blocking; nothing is left for a human to decide.

## C01 — Untouched text: `README.md`, Exact supplier contracts and the *Needs:* lines that cite them: ten supplier gaps from `main` are still stated as contracts on other roadmaps

The README on `main` already asks its suppliers for ten statements that none of them makes: `gap:solid-localization-kernel` and `gap:discrete-adic-solid-comparison` (SolidAnalyticRings, lines 1728–1730), `gap:coherent-correspondences` and `gap:abelian-subcanonical-vanishing` (AutomorphicBundlesPartII, 1563–1565), `gap:siegel-ordinary-igusa` and `gap:klingen-height-one-igusa` (HodgeTateAndCanonicalSubgroups, 1592–1594), `gap:abelian-affinoid-basis` (PerfectoidShimuraVarieties, 1672), `gap:projective-banach-cohomology` (AdicSpacesPartIII, 1506), `gap:banach-support-duality` (AdicSpacesPartIV, 1513) and `gap:klingen-lci-model` (ShimuraCompactifications, 1708). Until each is stated somewhere, the targets that cite them (for example §§2.1, 2.3, 3.1, 5.3, 6.9) rest on statements no roadmap makes. This pull request did not add them: the changed Layer 2 Dependencies line carries three of them over unchanged. In a separate pull request, state each one in its supplier as a new section at the end of the layer the contract names, and cite that section; a gap that only this roadmap needs in that form would instead be stated here.

## N01 — Untouched text: `README.md`, "From TauCetiRoadmap.AdicCoefficientsAndComparisons" (lines 1495–1497) names the three sections by slug only

§2.2 and the Layer 2 Dependencies now cite §§L2.3, L2.7, L2.8. The supplier contract still lists `L2/strict-from-dense`, `L2/cartier-boundary-cofinal` and `L2/vector-bundle-extension-cofinal`. Both forms resolve, because each supplier heading carries both. Putting the id before each slug (`L2.3 (L2/strict-from-dense)`, …) would let a reader match the contract to the *Needs:* line without opening the supplier.

## Verified sound

Previous review: this folder's previous report was of the pull request that added the roadmap. It accepted with no finding, so there is nothing to repair.

| Statement | Instances tried | Values computed (one side / other side) | Result |
| --- | --- | --- | --- |
| §2.2 route, strictness of blow-up maps ← AdicCoefficientsAndComparisons §L2.3 | ℙ³_𝔽ₚ blown up at x̄, X=ℙ³∖{x̄}; X=𝔸¹_𝔽₂, X̄′=ℙ¹⊔Spec 𝔽₂, point ↦ 0 | dense source: ξ⁻¹(X)=X, strict. Non-dense X̄′: ξ⁻¹(X)=𝔸¹⊔pt≠X, not strict. BP-Hida Lemma 2.1.4 assumes density too | agrees |
| §2.2(3) Cartier refinement ← §L2.7, over S=Spec ℤ/4 | X=𝔸¹⊂ℙ¹_(ℤ/4), chart (ℤ/4)[u] at ∞ | u is a nonzerodivisor, so V(u) is already Cartier (identity refinement). Reduced ideal (2,u): dim (2,u)/(2,u)²⊗𝔽₂=2, not invertible; blow-up iso over X | agrees |
| §2.2(4) vector-bundle refinement ← §L2.8 | ℙ³_𝔽ₚ∖{x̄}, F=ker(O(−1)³→O) | rank F=2; stalk of j_*F at x̄ needs 3 generators, so not free. After blowing up x̄, ker(O(−1)³→O(−Ex)) is locally free of rank 2 | agrees |
| Hypotheses of §2.2 against §§L2.3, L2.7, L2.8 | S=Spec ℤ/p^s, s=1,2; a non-noetherian base | §2.2: noetherian affine S, separated finite type. L2.7/L2.8: the same; L2.3: none. Finite locally free on noetherian X ⇒ locally constant rank (L2.8's hypothesis) | covered |
| Supplier text under the new ids | AdicCoefficientsAndComparisons L2.3–L2.8, merge base vs head | statement lines changed: 0. Only the heading ids were added and the *Needs:* lines moved; slugs kept in the headings | same sections |
| Headline amplitude §4.9/§8.4 (unchanged) | g=1,2,3 | d=g(g+1)/2=1,3,6; 0 changed lines in Layers 4 and 8; `Suggested.lean`: 0 declarations, docstring lists the same 10 headlines | unchanged |
| Pull request text | "changes 87 READMEs"; "Citations elsewhere … now name that section" | 87 files changed against the merge base, all README.md; here 3 slug citations → 3 ids on 2 lines | agrees |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §2.2 | AdicCoefficientsAndComparisons §L2.3 | head, heading L2.3 (`L2/strict-from-dense` on main) | yes: a map with topologically dense source is strict, also non-reduced | strictness of each blow-up |
| §2.2 | AdicCoefficientsAndComparisons §L2.7 | head, heading L2.7 (`L2/cartier-boundary-cofinal`) | yes: Cartier-boundary compactifications initial, strict refinements, noetherian affine S | route of (3) |
| §2.2 | AdicCoefficientsAndComparisons §L2.8 | head, heading L2.8 (`L2/vector-bundle-extension-cofinal`) | yes: extension compactifications initial, strict refinements, locally constant rank, no integrality of S | used in (4) |
| §2.2 | AutomorphicBundlesPartII §3.1 | main and head, unchanged | yes: cohomological correspondence with p₁×p₂ proper | citation unchanged |
| §2.2 | AutomorphicBundlesPartII §3.10 | main and head, unchanged | yes: set-theoretic contracted and expanded supports | citation unchanged |

- Source locators checked against the text: BP-Hida Lemmas 2.1.4, 2.1.5 and 2.1.6, printed page 7 (BP-Hida lines 299–329), which the three contract entries behind the changed citation cite. Each matches.
- Seeded sample: none of the fifteen targets lies in the changed or affected text, so none was reopened.
- Cross-roadmap citations resolved on the two changed lines: 26 section citations, all present at this head. AutomorphicBundlesPartII has 11, DeformationAndDerivedPatchingAlgebra 6, SolidAnalyticRings 3, AdicCoefficientsAndComparisons 3, and IntegralHeckeAndGaloisDeterminants, PadicFamilies and SchemeAndStackFoundations 1 each.
- Suppliers this pull request revises elsewhere: SolidAnalyticRings §§7.2–7.4 and AutomorphicFormsOnReductiveGroups §6.7 have the same headings and text. The LieHighestWeight diff adds nothing on Verma resolutions or linkage, so the scope sentence (line 1475) still holds.
- Automatic checks rerun on this head: every check 0. Elaboration of `Suggested.lean`: no error, no warning. It declares nothing, so there was no `#check` comparison and no padding probe; the 10 headlines named not statable in its docstring are unchanged.
- Dependency check: `depcheck: 35 roadmaps, 166 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Outside the folder: 87 changed files, all READMEs of folders this pull request owns; no other file changes.

Overlap check: read PadicFamiliesPartII, AutomorphicBundlesPartII and OverconvergentAutomorphicForms. The compactification refinements are owned by AdicCoefficientsAndComparisons (§§L2.3, L2.7, L2.8) and the dynamical compactifications by this roadmap (§2.2); no other roadmap on main or at the checked-out heads states either. Nothing is shared, and #5417 changes this folder with no conflict.

Source independence: changed passages only: 2 passages compared with 1 source (BP-Hida §2.1, p. 7); none shared, since both are lists of section citations. Largest share BP-Coleman, 85 of 195 source mentions in `README.md`. Contents not compared: no layer was added, removed or reordered.

Research link: the headline targets are the main theorems of Boxer–Pilloni on higher Hida theory for Siegel modular forms (2026) and higher Coleman theory (2021), with Pilloni's singular-weight results (2020). The changed §2.2 is the compactification input of BP-Hida §2.1. Rests on the README's Summary and References and on BP-Hida p. 7.

## Not verifiable

- Humphreys-BGG (cited in §6.5(0)) is recorded as uncertified and was not read; it lies outside the change.
- Ownership against open pull requests was checked through the overlap report, the 37 checked-out heads and `main`, not against all 320 open heads.

Automatic checks set aside as false positives: a rerun of the checks on this head reported the other roadmap folders this pull request changes (AInfCohomology, AdicCoefficientsAndComparisons and the rest) as changes outside the folder that are not supplier additions. Each of them belongs to this pull request and has a review of its own.

## Source issues

- **Misprint** in BP-Hida at Lemma 2.1.5, proof, p. 7: the source says to blow up X along the ideal of the boundary; it should be the compactification X̄ that is blown up along that ideal; affects nothing.
- **Gap** in BP-Hida at Lemma 2.1.6, proof, p. 7: the source blows up a coherent extension to make its strict transform locally free, without making X dense or the rank constant as the cited blow-up lemma needs; it should first pass to the closures of the constant-rank pieces of X; affects the proof.

## For the human reviewers

- none
