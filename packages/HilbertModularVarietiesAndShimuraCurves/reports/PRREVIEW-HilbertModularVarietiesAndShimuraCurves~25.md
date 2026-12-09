# Review of HilbertModularVarietiesAndShimuraCurves (pull request #4880 at e0cd262)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 6 changed lines since `a7c9b7b`. The change re-points three links, in the `*Needs:*` lines of §§R18.3.29, R18.4.19 and R18.4.27, to the new heading of FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.3.0; I checked that the new anchor exists at this head, that the cited sections keep their ids and still supply what the three targets use, the dependency direction, and the elaboration of `Suggested.lean`. Accepted with no finding; one small correction (the order against two open pull requests that edit the same three lines), no format note, nothing left for a human to decide.

## C01 — Two open pull requests edit the same three lines and keep the old anchor, and no order between them is stated

Whichever of the three merges second either conflicts or brings the dead link back. The pull requests "Roadmaps: cite sections by the ids their headings carry, tree-wide" (#4628) and "Divide the remaining large layers into sections" (#4629) both change `TauCetiRoadmap/HilbertModularVarietiesAndShimuraCurves/README.md`, and at their heads the `*Needs:*` lines of §§R18.3.29, R18.4.19 and R18.4.27 still link to `#r0730-finite-k-comparison-of-period-rings-and-realizations` (three occurrences each), an anchor that this pull request removes from the supplier by retitling §R07.3.0 to "Comparison of period rings and realizations". Say in the description which goes first: the natural order is that this one merges first and the other two are rebased on it, taking the new anchor in those three lines.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Changed link target `#r0730-comparison-of-period-rings-and-realizations` (lines 3692, 3959, 3995) | Slug of the supplier's heading at this head, line 4155 | "R07.3.0 Comparison of period rings and realizations" → `r0730-comparison-of-period-rings-and-realizations`; old slug occurs 0 times in the tree | resolves | none |
| Cited range §§R07.3.0–R07.3.3, R07.4.13, R07.4.27–R07.4.28 | Headings at merge base against head | All seven ids present on both sides; only R07.3.0's title differs; R07.3.1–3.3, R07.4.13, R07.4.27–28 text untouched | ids and subjects kept | none |
| Supplier §R07.3.0 now over a p-adic field with perfect residue field; consumers use `K = F_v` finite over `ℚ_p` | `K = ℚ_p`; `K = F_v`, residue field finite hence perfect | Finite `K/ℚ_p` is an instance of the general base; embedding-labelled weights stay restricted to finite `K` with `E ⊇` all embeddings, as R18.4.19 uses them | consumers' case covered | none |
| Convention carried by §R07.3.0: `ℚ_p(1)` | covariant `D_cris`: basis `t⁻¹⊗e`; dual: `t⊗e^∨` | `φ(t⁻¹)=p⁻¹t⁻¹`, jump −1; `D*_cris`: `φ=p`, jump 1; agrees with the supplier's Check and unchanged from the base | consistent | none |
| Monodromy normalisation `N = e·N_p` in §R07.3.0 | `e=1`; `e=2` | `log p = e·log π + log(unit)`: `N_p(log π)=1/e`, so `N_π = e·N_p`; `e=1` gives equality, `e=2` gives `N_π=2N_p` | consistent | none |
| LocalGaloisDeformationRings §0.2 (cited in the supplier contracts, line 4476) after its change | finite `K/ℚ_p` | Head keeps "take finite `K/ℚ_p`" for the labelled fixed-type comparison and the every-`p`, finite-coefficient descent extension this README names | still supplies it | none |

- Source locators checked against the text: 0; the changed lines carry none, and no target of the seeded sample falls in changed or affected text.
- Library declarations opened: 0; the change names none. `Suggested.lean` is unchanged and declares nothing.
- Cross-roadmap citations resolved: 5 distinct link targets from this README into folders the pull request changes (FiniteFlatGroupsAndIntegralPadicHodgeTheory with and without anchor, LocalGaloisDeformationRings with and without anchor, NeronModelsAndSemistableAbelianVarieties), all present at this head; Néron §3.14, Layer 4, §§5.0a–5.0c and LocalGaloisDeformationRings §§0.2, 1.1, 1.15, 1.16 headings unchanged.
- Record: 13 layers at the merge base, 13 at the head; no heading removed, retitled or added; no item changed.
- Dependency check: `depcheck: 36 roadmaps, 186 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `TauCetiRoadmap/HilbertModularVarietiesAndShimuraCurves/Suggested.lean`: exit 0, no output (no declaration, so no `sorry` warning and nothing for a one-tactic probe or `#check`).
- Automatic checks: all passed at this head. Changes outside this folder: only the other roadmap folders the pull request owns.
- Pull request text: no sentence of the title or description is contradicted by this folder at the head; the folder's change is a link update that follows the supplier's retitled section.

Overlap check: read CompletedCohomologyAndLocalGlobalCompatibility, SerreWeightAndLevelOptimisation, AutomorphicGaloisRepresentations; nothing shared (each cites this roadmap's R18 layers as a consumer; the change moves no ownership).

Source independence: 3 passages compared with 0 sources (changed passages only; they are link targets and contain no prose from a source), none shared; arrangement not compared, since the diff adds, removes or reorders no layer.

Research link: The README plans Hilbert moduli (Deligne–Pappas), Čerednik–Drinfeld uniformisation and Ihara's lemma for Shimura curves after Manning–Shotton (2019), with Galois representations after Carayol (1986), Saito (2009) and Kisin (2008); it rests on the README's own source list and the headline list in the `Suggested.lean` docstring.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
