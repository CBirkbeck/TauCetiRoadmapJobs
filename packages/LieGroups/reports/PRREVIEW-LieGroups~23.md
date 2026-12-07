# Review of LieGroups (pull request #4172 at 5efe96e)
Folder: `TauCetiRoadmap/RepresentationTheory/LieGroups/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 27 changed lines since `f141f54`. I checked the move of the connected-source integration criterion from §5.1 to the new §5.5 (its statement, its Check, both *Needs:* lines and the scope list), the reworded *Needs:* line of §9.2 against CotangentLagrangian §§2.0–2.1 on `main` and at this head, every citation of §5.1 in this roadmap and in the roadmaps that cite it, the section-level dependency graph, and the elaboration of `Suggested.lean`. There is no finding. The criterion moved complete and is true as stated, and §5.1 no longer needs Layer 4, which makes the build guide's sentence about §5.1 true. Accepted with three small corrections, none blocking: §5.5 has no locator, and two concern untouched text of §9.2 (a target also owned by CotangentLagrangian §2.4, and a locator that covers only the semisimple case). There is also one format note, and nothing is left for the human reviewers.

## C01 — The new §5.5 states a theorem with no locator

§5.5 is the only target of Layer 5 that cites no source, so a reader cannot check the criterion against a text (§5.5, lines 958–961). On `main` it sat in §5.1, under that section's citation of Kirillov's Thm. 2.5. That theorem is about the cover, not about the criterion. Kirillov's online author copy gives the criterion in two steps. Thm. 2.5 (p. 10) gives the cover and its central kernel `π₁(G)`. Thm. 3.38 (p. 31) integrates on the simply connected cover. The remark after Thm. 4.3 (p. 40) states the descent through the kernel for representations. Adding "(Kirillov, online author copy, Thms. 2.5 and 3.38, and the remark after Thm. 4.3)" after the statement would do.

## C02 — Untouched text: README, §9.2 (lines 2004–2014): the matrix applications to `C_ℝ` and `Sp_{2n}(ℝ)` are also CotangentLagrangian §2.4's

An implementer cannot tell which roadmap the specialization of the generic matrix-model theorem to these two groups belongs to. §9.2 takes `H = C_ℝ` or `H = Sp_{2n}(ℝ)` with `π = id`. It proves closedness, transpose stability and connectedness, and identifies `K_H` with the realified `U(n)`. CotangentLagrangian §2.4, item 2, states the same target in the same terms. At this head that is a new section; on `main` it was C2.1 item 6, so this pull request did not create the overlap. Each roadmap's scope claims it: here "all of Layers 7, 8 and 9" (line 2225), and in CotangentLagrangian "Their applications to C_R and Sp_R are §§2.1 and 2.4 here". The split removes the cycle between sections, but the object still has two owners. Whichever roadmap keeps the two applications, the other would cite it by section instead of planning them again. If CotangentLagrangian §2.4 keeps them, §9.2 also loses its need on CotangentLagrangian §2.1. This belongs in a separate pull request.

## C03 — Untouched text: README, §9.2 (line 2017): Knapp Ch. VI §3 supports only the connected semisimple branch

The section's only locator is Knapp, Ch. VI, §3. Its Thm. 6.31 (p. 362) is about a semisimple Lie group, which in Knapp is connected. §9.2 is stated for a reductive matrix-cover model that may have several components; its first step is the polar decomposition inside a closed transpose-stable `H`, and its own Check `GL_n(ℝ)` falls outside Thm. 6.31. Knapp proves that step in two places. Prop. 7.14 (p. 443) covers a connected closed linear group stable under transpose-inverse. Prop. 1.143 (p. 116) covers a group cut out by real polynomial equations and closed under adjoints. Citing them beside Ch. VI §3 would cover the matrix-model step.

## N01 — §9.2 now cites CotangentLagrangian in two forms

The edited *Needs:* line (line 2018) says §§2.0–2.1. The four sentences above it in the same section (lines 2004–2013) still say C2.0 and C2.1. So do Layer 9's Dependencies (line 2162), §7.5 (lines 1495, 1506), Layer 7's Dependencies (line 1736), the scope section (line 2277) and the supplier contract (line 2535). CotangentLagrangian's paragraph on its former numbering still resolves them, so nothing points to the wrong place. Writing §2.0 and §2.1 throughout would make the citations consistent.

## Verified sound

| Statement | Instances tried | Values on each side | Result |
| --- | --- | --- | --- |
| §5.5 criterion (lines 958–961) | `G = G' = Circle`, `f = ×c`, `p = Circle.exp`, `ker p = 2πℤ` | `ψ(t) = e^{ict}`, `ψ(2π) = e^{2πic}`: `c = 2` gives `1` (φ = `z ↦ z²`); `c = 1/2` gives `−1`, no φ | holds |
| §5.5, a negative case | `G = SO(3)`, `G' = SU(2)`, `f = (d Ad)⁻¹`, `G̃ = SU(2)` | `ψ = id`, `ψ(−1) = −1 ≠ 1`, so no φ; indeed the double cover has no homomorphic section | holds |
| §5.5, connectedness | `G = G' = ℤ/2`, `f = 0` | trivial map and identity both have Lie map `0`; uniqueness fails without connectedness, which the statement assumes | needed, present |
| §5.5, degenerate | `G` a point; `𝔤' = 0` | `G̃ = {1}`: `f = 0` integrates uniquely; `𝔤' = 0`: ψ trivial on connected `G̃`, kills `ker p`, φ trivial | holds |
| §5.5 Check (lines 965–966) | as in the first row | `Circle.exp(2πc) = 1 ⇔ c ∈ ℤ`; agrees with §4.3's Check; the variant "always integrates" fails it | true, discriminating |
| §5.1 Check, reduced (lines 838–839) | `Circle`; `SO(3)` | `ker(t ↦ e^{it}) = 2πℤ ≅ ℤ = π₁(S¹)`; `ker(SU(2) → SO(3)) = {±1}`, central, `π₁(SO(3)) = ℤ/2` | true |
| §5.1 "independent of … all of Layer 4"; build guide line 57 | *Needs:* of §§4.2, 4.3 (cite §5.1), §5.1 (Tau Ceti only), §5.5 (§§4.3, 5.1) | §5.1 cites nothing of Layer 4; dependency check reports 0 problems | true (was not on `main`) |
| §5.1 locator, Kirillov Thm. 2.5 | kirillov2008 line 216, p. 10 | source: connected `G`, cover a Lie group, `ker p = π₁(G)`, discrete and central; README states the same | supports |
| §9.2 *Needs:* line (line 2018) | CotangentLagrangian at head: §2.0 needs Tau Ceti; §2.1 needs §2.0; §2.4 needs §2.1 and LieGroups §§9.1–9.2 | no path from §2.0 or §2.1 back to Layer 9; `n = 1`: `Sp(2,ℝ) = SL₂(ℝ)`, `K_H = SO(2)` = realified `U(1)` | acyclic; content as cited |
| §9.2 locator, Knapp Ch. VI §3 (seeded) | knapp2002 line 15159 (Thm. 6.31, p. 362); `GL_n(ℝ)` | Thm. 6.31: connected semisimple `G`; `GL_n(ℝ)` has centre `ℝˣ` and two components, outside it; Prop. 7.14 (line 18482, p. 443) covers connected matrix groups | partial support, C03 |
| §9.2 matrix applications vs CotangentLagrangian §2.4 item 2 | LieGroups lines 2004–2011; CotangentLagrangian §2.4 (head), C2.1 item 6 (`main`) | both: `H = C_ℝ, Sp_{2n}(ℝ)`, `π = id`, closed, transpose-stable, connected, `K_H` = realified `U(n)` | same target, two owners, C02 |
| Suggested locator for §5.5 | kirillov2008 line 1113 (Thm. 3.38, p. 31), lines 1523–1526 (p. 40) | Thm. 3.38: `Hom(G₁, G₂) = Hom(𝔤₁, 𝔤₂)` for simply connected `G₁`; p. 40: representations of `G` are those of `G̃` trivial on `Z` | supports §5.5 with Thm. 2.5 |

- Source locators read at their text: 8 (kirillov2008 Thm. 2.5, Thm. 3.38, Ex. 3.36, remark after Thm. 4.3; knapp2002 Props. 1.97–1.101 in Ch. I §11, Thm. 6.31, Prop. 7.14, Prop. 1.143). The other seeded targets (§§0.1, 1.4, 2.3, 5.3, 5.4, 6.1, 6.3, 6.4, 6.8, 7.3, 7.7, 7.9, 8.7) lie in untouched, unaffected text and were not rechecked.
- Library declarations opened at the pin: Tau Ceti `TauCeti.UniversalCover.homEquivKerProjHom` (`TauCeti/AlgebraicTopology/UniversalCover/Descent.lean`) and `TauCeti.UniversalCover.lieMap_homEquivKerProjHom_symm` (`TauCeti/Geometry/Lie/UniversalCover/Descent.lean`): descent of continuous homomorphisms and its Lie-map form. Neither Tau Ceti's `Geometry/Lie` nor Mathlib integrates a Lie-algebra homomorphism, so §5.5 is not proved at the pin.
- Citations of §5.1 inside the roadmap (lines 57, 669, 672, 709, 714, 813, 874, 902, 914, 1437, 1452, 1470, 1506, 1581, 1989, 2183): each uses the cover or the descent equivalence, both still in §5.1; none uses the moved criterion.
- Cross-roadmap citations resolved: BridgelandStability's three citations of LieGroups §5.1 (for the universal covering group, which stays); CotangentLagrangian §§2.0, 2.1, 2.4 and its former-numbering paragraph, on `main` and at this head; the consumer citations of CompactGroupsPartII (Layers 4–5), RealSemisimpleLieGroups (Layers 0–5) and LieGroupsPartII (Layer 9), all unaffected.
- Automatic checks: the worker's checks all pass. On my run of the gate, every check is clean except the check for changes outside the folder (see below). Dependency check output: `depcheck: 50 roadmaps, 252 edges, 0 problem(s)`.
- Elaboration of `Suggested.lean` (unchanged by the pull request): 26 warnings, each `declaration uses 'sorry'`, nothing else. Three declarations look to have dropped a section binder: `FiniteCartanMatrixModel` (`[T2Space G]`), and `CartanInvolution` and `IsRealReductive` (`[FiniteDimensional ℝ E]`). No field of these uses either binder, so they are more general, not false; they are also untouched.
- Other open pull requests changing LieGroups (#4186, #4189, #4349, #4355, #4396) merge cleanly with this one. #4186, #4355 and #4396 carry its §5.5 and §9.2 lines verbatim.
- Downstream use: not run (a review of a change).

Overlap check: read RealSemisimpleLieGroups (main), LieGroupsPartII (main), HamiltonianReduction (main), CompactGroupsPartII (open head) and CotangentLagrangian (main and this head). §5.5's criterion is owned here alone; the others cite Layers 4–5 as consumers. The matrix applications of §9.2 to `C_ℝ` and `Sp_{2n}(ℝ)` are also claimed by CotangentLagrangian §2.4 (C02). Nothing else is shared.

Source independence: 5 passages compared (changed passages only): the rewritten §5.1 sentence, the reduced §5.1 Check, the §5.5 statement, the §5.5 Check and the §9.2 *Needs:* line. They were set against 2 sources (kirillov2008 Thm. 2.5, Thm. 3.38, Ex. 3.36 and p. 40; knapp2002 Ch. I §11 and Thm. 6.31), and no wording is shared. The largest shares of the README's source mentions are kirillov2008 and knapp2002, 15 each of 72. No layer was added, removed or reordered, so the contents were not compared.

Research link: Layer 7's universal complexification with its period quotient is the construction Heins (2025, arXiv 2512.07479, Prop. 2.1) uses for entire functions on Lie groups. Layers 6–9 (maximal tori, Borel–Weil, Cartan, Iwasawa, `KAK`) are the structure theory of Knapp (2002) that the real-reductive and automorphic roadmaps consume. This rests on README §7.3 and Downstream consumers.

## Not verifiable

- none

Automatic checks set aside as false positives: the check for changes outside the roadmap folder, run on this folder alone, lists 48 files. All of them are in the other roadmap folders this pull request revises, which are the pull request's own; git shows no change outside those folders.

## Source issues

- none

## For the human reviewers

- none
