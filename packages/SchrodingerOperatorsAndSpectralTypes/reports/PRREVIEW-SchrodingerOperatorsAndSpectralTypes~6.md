# Review of SchrodingerOperatorsAndSpectralTypes (pull request #4172 at 1218a13)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 4 changed lines since `f141f54`. The change rewrites the *Needs:* line of 3.3 so that the distributional action comes from ComplexKahlerGeometry K5a.DistributionalAction (§5.11), where this pull request moves it. I checked three things: §5.11 at this head builds that action by bilinear transpose; `BundleDistribution`, `H^s_loc` and interior regularity are still in sections labelled K5a (§§5.1, 5.4, 5.7); and 3.3's definitions and statements match bms02 at the cited locators. The dependency check is clean, and `Suggested.lean`, which this pull request does not touch, elaborates with only `sorry` warnings. There are no findings. There are two small corrections: the description reports changes to roadmaps this head does not touch, and the supplier contract still credits the action to K5a without the new label. There is also one format note on untouched text. Nothing is left for a human to decide.

## Previous findings

The previous AI review of this folder (of an earlier pull request, accepted) had no findings, no small corrections and no format notes, so there is nothing to repair.

## C01 — The description reports changes to roadmaps that this head does not touch

The description leads a reader to expect about a hundred revised roadmaps and the result that no cycle remains among the stated needs. The head changes 42 files in 41 roadmap folders. The description lists new sections AdelicAlgebraicGroups §§1.6 and 5.4, CotangentLagrangian §2.4, AutomorphicSpectralTheory §7.3 and BanachSpaceTheory §7.4, and edits to BelyiMaps, FuchsianOrbifolds and KleinianGroups. The diff against `main` is empty for each of those folders, and BanachSpaceTheory has no §7.4 at this head. Three passages describe a larger change than the head makes: the opening "In 107 roadmaps", the paragraph "Every other roadmap (109 groups in 79 roadmaps …)", and its closing "With them, no cycle remains among the stated needs of the tree".

To fix it, give the count at this head, and either drop the paragraphs about roadmaps the head leaves alone or say which pull request carries them. For this folder the sentence "Eighteen other READMEs: a citation follows the material it uses to its new number" is accurate.

## C02 — The ComplexKahlerGeometry supplier contract still credits the distributional action to K5a, while 3.3 now cites K5a.DistributionalAction

A reader who follows the contract to the sections labelled K5a will no longer find the action there. At this head, ComplexKahlerGeometry §5.1 says the distributional operator action on its carriers is 5.11's, and §5.11 has the label K5a.DistributionalAction. Three untouched passages still name only K5a:

- the contract under "From TauCetiRoadmap.ComplexKahlerGeometry" (line 2036, "the distributional action of a differential operator by transpose");
- the P1.0 contract (line 2049, "used by K5a's distributional action");
- the scope bullet "Stated by TauCetiRoadmap.ComplexKahlerGeometry K5a" (line 1773).

Nothing becomes false, because the new label is a K5a sub-label. One fix would add "(K5a.DistributionalAction, §5.11)" after the action in the contract, as the contract already does for K5a.ComponentwiseCompact, and write "K5a.DistributionalAction" at line 2049.

## N01 — Untouched text: README, throughout (for example 1.1 line 64, 3.2 line 882, 3.3 lines 912–916)

68 source locators include a line number of a text extraction, such as "bms02 line 151–157" or "teschl line 1780", which a reader of the published text cannot resolve. Each one also gives the section, theorem or printed page, so deleting the "<id> line N," part is enough.

## Verified sound

| Statement | Instances tried | Statement side (computed) | Other side (computed) | Result |
|---|---|---|---|---|
| 3.3 *Needs:* line (changed) | each cited item looked up at this head | `BundleDistribution`: §5.1 (K5a); `H^s_loc`: §5.4 (K5a), defined on noncompact M; interior regularity: §5.7 (K5a), `Pu ∈ H^s_loc ⇒ u ∈ H^{s+2}_loc` | action: §5.11 (K5a.DistributionalAction), needs §5.1 and P1.0; P1.0 is "Differential-operator core"; Mathlib `mem_adjoint_domain_of_exists` present | all resolve; at the merge base the action was in §5.1 |
| 3.3 `Δ₀† = Δ_max` (sample) | bms02 §2.1, p. 4, with E trivial, D = d, V = 0; `X = ℝ`, `u = e^{−|x|}`; `X` zero-dimensional | `−u″ = −u + 2δ₀ ∉ L²`, so `u ∉ dom Δ_max`, while `u′ ∈ L²`; `Δ₀ = 0`, `Δ₀† = 0` on all of `ℓ²` | source: maximal operator := adjoint of minimal, domain `{u ∈ L² : Hu ∈ L²}`; `Δ_max = 0` with domain `ℓ²` | holds; Check agrees |
| 3.3 `dom Δ_max ⊆ H²_loc` (sample) | bms02 Thm 2.3(i), p. 5, V = 0; `(0,1)` with `1`, `eˣ`; `ℝ³`, `u = χ/|x|` | `Δ1 = 0`, `(Δ+1)eˣ = 0`, both smooth; `Δu = 4πδ₀ + smooth`, not in `L²` | `u ∈ L²` (`∫r^{−2}r²dr < ∞`), but `∫r^{−6}r²dr = ∞`, so `u ∉ H²_loc` | consistent both ways |
| 3.3 sign Check | `1/|x|` on `ℝ³` | nonnegative `Δ = −Σ∂²` gives `+4πδ₀` | Mathlib Euclidean Laplacian gives `−4πδ₀` | Check correct |
| 3.3 transpose vs §5.11 | smooth `u` | `⟨Δu, φ dvol⟩ = ∫ u·Δφ`, bilinear, no conjugate | §5.11: bilinear transpose on E*⊗density tests; Green gives `∫ u Δφ = ∫ (Δu) φ` | agree; gives the classical Δu bullet |

Downstream use: 3.3, consumed by 3.4, 3.6 and 3.7, 6 clauses: `L²(X)` → SmoothBundlesConnections B2.2; `Δ₀` → 3.2; adjoint → Mathlib `LinearPMap.adjoint`, HilbertModules H6; an L² function as a distribution → ComplexKahlerGeometry §5.1 (K5a); `Δu` as a distribution → K5a.DistributionalAction §5.11 over PseudodifferentialOperators P1.0; `H²_loc` and interior regularity → K5a §§5.4, 5.7.

- Source locators checked against the text: 3, all bms02 (§2.1, p. 4, read at bms02 lines 128–157; Theorem 2.3(i), p. 5, at lines 179–182). bms02 assumes M connected, but 3.3's statements are local and hold componentwise. The other seeded-sample targets (1.1–1.9, 2.3, 3.5, 3.7, 3.11, 4.2, 4.3) fall outside the changed and affected passages and were not checked again.
- Cross-roadmap citations resolved at this head: ComplexKahlerGeometry §§5.1, 5.4, 5.7, 5.11 and the new label; PseudodifferentialOperators P1.0; QuantumFoundations §8.2, now on `main`, which settles the earlier note that this supplier was still open.
- Library declarations opened: `LinearPMap.mem_adjoint_domain_of_exists` (Mathlib, `Analysis/InnerProductSpace/LinearPMap.lean`).
- Dependency check: `depcheck: 41 roadmaps, 248 edges, 0 problem(s)`. Nothing is changed outside the pull request's own folders. The four other open pull requests that change this roadmap carry the identical 3.3 line, so they do not conflict.
- Automatic checks: all passed on this head; a manual run (below) flags only the pull request's other folders.
- Elaboration: `lake env lean` on `Suggested.lean` gives 13 `sorry` warnings and nothing else. The file is identical to the merge base, so the `#check` comparison and the one-tactic probe were not repeated.
- Merge-base record: 4 layers at `f141f54`, none removed or retitled; no heading or declaration removed.

Overlap check: read UnboundedOperators, SelfAdjointSpectralTheory, VariationalMethods and CongruenceSpectralGap (on `main`). The change adds no object. Its one object, the distributional action, is owned by ComplexKahlerGeometry K5a.DistributionalAction and owned by none of those four. Shared objects and owners are as before: essential spectrum, UnboundedOperators UO-C02; free Laplacian, QuantumFoundations §8.2. CongruenceSpectralGap §0.2 builds the orbifold Laplacian on `Γ\ℍ`, a different object. Ownership against the open revisions of UnboundedOperators was not checked, because their files are not among the checkouts given.

Source independence: changed passages only: 2 passages compared with 1 source (the changed *Needs:* line, which holds no source wording, and 3.3's definition of the maximal operator against bms02 §2.1), none shared beyond the formula for the domain. Largest share teschl, 37 of about 115 source-id mentions, unchanged by this change. Contents not compared again, because the change adds, removes and reorders no layer.

Research link: Layer 1 is the trace-class scattering theory of Kato 1957, Rosenblum 1957 and Pearson 1978. §§3.6–3.11 give the Laplacian and essential spectrum on cusped surfaces that Hide–Magee 2023 and Lax–Phillips 1980 work with. §§4.4–4.5 are the operators of Karpeshina–Parnovski–Shterenberg 2026. This rests on the README's summary and sources.

## Not verifiable

- Nothing in the changed or affected passages; 3.3 cites only bms02, which was read.

Automatic checks set aside as false positives: the rule that a pull request changes no file outside the roadmap folders it owns, so that it cannot slip an edit into another roadmap or the tooling, when run by hand without the list of this pull request's own folders, names the 41 files of the other roadmap folders this pull request revises; each lies in a folder the pull request owns, so nothing is changed outside them.

## Source issues

- none

## For the human reviewers

- none
