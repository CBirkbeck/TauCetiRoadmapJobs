# Review of RelativeFarguesFontaine (pull request #4656 at 18b4017)

**Verdict:** accepted

**Summary.** An incremental re-review of the 14 lines changed since `a7a9df2`, all citations of PadicPeriodRings and PadicHodgeTheory. The one finding of the previous review is repaired: the supplier contract now sends the fundamental period sequence to PadicPeriodRings §7.4, where this pull request states it, and the two small corrections and the format note are repaired with it. No finding remains; one format note, not blocking. Nothing is left for a human to decide beyond the standing licence note.

## N01 — Two names in code font in the supplier contract are declared nowhere

In the PadicHodgeTheory/PadicPeriodRings paragraph of Exact supplier contracts (`TauCetiRoadmap/RelativeFarguesFontaine/README.md`, line 2694, and again in §4.8 and the dependency lines of Layers 4 and 6), `bdRPlusAffinoid` and `filAffinoid` are attributed to PadicHodgeTheory §0.2. That section states the affinoid de Rham ring and its filtration on Mathlib's `BDeRhamPlus R⁺ p` in prose, but neither name occurs in PadicHodgeTheory's README or `Suggested.lean`, on main or at this head, nor in the pinned Tau Ceti. A reader who searches for them finds nothing. Citing "PadicHodgeTheory §0.2 (affinoid de Rham ring and filtration)" would say the same without the names. The text is older than this pull request.

## Previous findings

- R01 — repaired: "PadicPeriodRings §§3.1–3.3 supplies the geometric complete DVR, residue map and filtered fraction field; §7.4 supplies the underlying fundamental period sequence." §7.4 at this head is "The fundamental exact sequence".
- C01 — repaired: all seven citations now read "PadicPeriodRings, §§3.1–3.3 (geometric de Rham DVR)"; no citation of §§5.1–5.6 remains in the folder.
- C02 — repaired: with R01 repaired, the description's statement that supplier-contract citations of PadicPeriodRings were corrected holds for this folder.
- N01 — repaired: "PadicHodgeTheory §0.2, `bdRPlusAffinoid` and `filAffinoid`, supplies …" (single section sign).

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Contract: PadicPeriodRings §§3.1–3.3 supply the geometric complete DVR, residue map, filtered fraction field | Head §§3.1, 3.2, 3.3; `C = ℂ_p`, `ξ = [p♭] − p` | §3.1: complete DVR, residue `C`, fraction field `B_dR`, every complete alg. closed `C`; `θ(ξ) = p − p = 0`; §3.3: `Filⁱ = tⁱB_dR⁺`, `gr¹ ≃ C(1)` | supplied as cited | none |
| Contract: PadicPeriodRings §7.4 supplies the fundamental period sequence | Head §7.4; elements `1`, `t`, `t⁻¹` | §7.4: `0→ℚ_p→B_cris^{φ=1}→B_dR/Fil⁰→0`; `φ(1)=1`, image 0 (kernel); `φ(t)=pt≠t`; `φ(t⁻¹)=p⁻¹t⁻¹≠t⁻¹` | citation correct | none |
| §6.13 Check (uses the sequence): `H⁰(X,O) = ℚ_p`, `H¹(X,O) = 0` at `A = C` | `B_e = B_cris^{φ=1}`, trivial bundle | `H⁰ = B_e ∩ B_dR⁺ =` kernel `= ℚ_p`; `H¹ = B_dR/(B_e + B_dR⁺) =` cokernel `= 0` by surjectivity | agrees with §7.4 | none |
| Layer 4 Examples (cited by the changed dependency line): one geometric leg gives a DVR with residue `C♯` | one leg; two disjoint legs; `B⁺/ξ²` | one leg: DVR as §3.1; two legs: product, 2 maximal ideals; `B⁺/ξ²`: length 2, `ξ≠0`, `ξ²=0` | consistent | none |
| Contract: PadicHodgeTheory §0.2 supplies the affinoid de Rham ring and filtration | §0.2 at head | heading present; states `θ_dR`, `Filⁱ = ξⁱB_dR⁺`, `gr⁰ ≅ R` on `BDeRhamPlus R⁺ p`; names `bdRPlusAffinoid`, `filAffinoid`: 0 occurrences | content supplied; names undeclared | N01 |

The rows for untouched statements stand as in the previous review, of `a7a9df2`.

- Cross-roadmap citations resolved at this head: the 7 changed PadicPeriodRings citations (§§3.1–3.3), the §7.4 citation, PadicHodgeTheory §0.2; PadicPeriodRings §§3.1, 3.2, 3.3 and 7.4 read in full.
- Record check: against the merge base the folder changes 14 lines of `README.md` only; 0 headings and 0 Lean declarations removed or added, 8 layers kept.
- Source locators checked: 0. No changed passage carries a source locator, and no target of the seeded sample (§§0.1, 0.22, 1.4, 1.15, 1.16, 2.1, 2.4, 3.2, 4.3, 6.1, 6.4, 6.6, 6.7, 6.9, 7.2) falls in a changed passage.
- Library declarations opened: 0 new; `bdRPlusAffinoid` and `filAffinoid` searched in the pinned Tau Ceti and in every roadmap folder at this head: no occurrence outside this README.
- Automatic checks at this head: all passed. Dependency check output: `depcheck: 50 roadmaps, 225 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line; PadicPeriodRings precedes this roadmap in the merge order. Elaboration of `TauCetiRoadmap/RelativeFarguesFontaine/Suggested.lean`: 14 `declaration uses sorry` warnings and nothing else; the single import `import Mathlib`; no `set_option`.
- Pull request text: the title and description describe the PadicPeriodRings renumbering and the correction of consumer citations; this folder's change is of that kind and nothing in them is contradicted by this head. No change outside the roadmap folders.
- Other open pull requests: #4628 and #4629 conflict with this one in other folders' files only; the description states the order (this renumbering first, the others rebased).
- Overlap check: the change adds no object or statement; the scopes of FarguesFontaineDiamonds, RelativeFarguesFontainePartII and VectorBundlesAndIsocrystals were not reread this round; nothing shared arises from the changed lines.
- Source independence: changed passages only; 7 passages compared with 0 sources (each is a cross-roadmap citation carrying no prose from a source), none shared; arrangement not compared (no layer added, removed or reordered); locator shares not recounted.
- Research link: the relative Fargues–Fontaine curve, its `B_dR⁺`-lattice modifications and Beauville–Laszlo gluing for vector and `G`-bundles, as used in Fargues–Scholze's geometrization and the Scholze–Weinstein Berkeley lectures; rests on the README's own citations (FS, SW, Kedlaya–Liu), not on a source read this round.

## Not verifiable

- The seeded sample's source locators: not opened this round, since no changed passage carries or alters one.
- The description's statements about tools run by the author (`check_roadmap_topics.py`, the structural reader) are outside the files of this review.

## Source issues

- none

## For the human reviewers

- **Licence.** Unchanged from the earlier report: the References cite author-hosted copies (Fargues–Scholze, Scholze–Weinstein and others); no source text was opened in this review of 14 changed citation lines.
