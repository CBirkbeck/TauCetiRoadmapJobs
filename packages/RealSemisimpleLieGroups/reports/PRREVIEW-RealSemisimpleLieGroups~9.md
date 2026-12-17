# Review of RealSemisimpleLieGroups (pull request #6774 at dcb1c3c)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 91 changed lines since `8cfa2e6`. The change is the supplier addition §5.8 (quaternionic hyperbolic space) with seven added list lines; this head repairs the previous review's one finding by giving §5.8 a route for the connectedness and centre of `Sp(m, 1)` and for the simplicity and Killing form of `𝔰𝔭(m, 1)`, each step resting on a declaration I opened at the pins and recomputed. No finding remains; there is one small correction, on untouched text, and no format note. The only point for a human is that the README's most-cited source could not be read.

## C01 — Untouched text: three old passages of `README.md` still end Layer 5 at §5.7

The overview says "Layer 5 is the geometry of G/K, ending with complex hyperbolic space" (line 53); Layer 5's Examples say "worked through §§5.2–5.7" (line 1213); and the Layer 5 entry of Scope and ownership (lines 1276–1278) lists complex but not quaternionic hyperbolic space among what this roadmap owns. A reader of those passages does not learn that §5.8 exists. A supplier addition leaves old lines as they are, so this belongs in a separate pull request: "ending with complex and quaternionic hyperbolic space", "§§5.2–5.8", and a clause for §5.8 in the scope entry.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §5.8 connectedness of `Sp(m)`, `K̃`, `Sp(m, 1)` | `m = 1`; induction step; hypotheses of the two cited declarations | `Sp(1) = S³`; `Sp(m)/Sp(m−1) ≅ S^{4m−1}`; `Sp(m,1)/K̃ ≅` ball; σ-compact group, Baire space, transitive: open orbit map | holds | none |
| §5.8 centre `{±1}` | commutant of `K̃`; `−1 ∈ Sp(m)`; `Y_v` | `Ab = ba` with `A = −1`, `a = 1` gives `b = 0`; `r v* = v* s` gives `r = s`; `r² = 1` | holds | none |
| §5.8 embedding onto `TauCeti.quaternionicUnitaryLieAlgebra` | `X = A + Bj ↦ M = [[A, B], [−B̄, Ā]]`, `Ω = [[0, 1], [−1, 0]]`, `P = diag(1, J)` | `MᴴK + KM = 0`; `M` preserves `ΩK`, not `Ω`; `PᵀΩP = [[0, J], [−J, 0]] = ΩK`; `PKP = K`; both real dimensions `(m+1)(2m+3)` | holds; the conjugation by `diag(1, J)` is needed and is stated | none |
| §5.8 simplicity and Killing form | `n = m + 1`; `m = 1` | pin: `(2n + 2) tr = (2m + 4) tr`; `tr_ℂ = 2 Re tr_ℍ`; product `4(m + 2) Re tr`; `m = 1`: `12 Re tr`, Killing curvature `−4/24 = −1/6` | holds | none |
| §5.8 Killing metric `8(m + 2)·g_ℍ𝔹` | `Y_v` at `o` | `Re tr(Y_v²) = 2|v|²`; `B(Y_v, Y_v) = 8(m + 2)|v|²`; `g_ℍ𝔹(v, v) = |v|²` | holds | none |
| §5.8 curvature `−1 − 3|v*w|²` and Ricci | `m = 2`: `(e₁, e₂)`, `(e₁, e₁i)`; `m = 1, 2` | `−1`, `−4`; `3·(−4) + (4m − 4)(−1)`: `−12`, `−16`; `−4(m + 2)`: `−12`, `−16` | holds | none |
| §5.8 third Check (reworded) | `c·g_ℍ𝔹`, `m = 2`, `x = (½, 0)` | curvatures `−4/c` and `−1/c`, distinct for every `c`; conformally flat metric constant `−4`; length factors `16/9` and `4/3` | holds | none |
| §5.8 metric normalisation | `x = 0`; `m = 1`; `ℂ^m` | `|dx|²`; `|dx|²/(1 − |x|²)²`; `½ g_𝔹`, complex lines `−4` against `−2` | holds | none |
| Ordering clause "§5.8 needs §5.3 and §5.7" | §5.8's Needs line | §5.3 (curvature, uniqueness), §5.7 (`g_𝔹`) both used; no forward reference | true | none |
| Consumer line (HyperkahlerAndQuaternionKahlerGeometryDictionary §6.2) | that README at this head | its §6.2 Needs: "RealSemisimpleLieGroups §5.6 and §5.8" | true | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §5.8 | LieGroups Layer 9 (matrix model) | yes, on main | yes: polar decomposition and maximal compact for a closed transpose-stable subgroup with finitely many components | connectedness is now proved first, so the hypothesis is met |

- Previous review (of `4c4ca03`): R01 (four group facts with no route) repaired by the paragraph "Route for the group and its Killing form" and the extended Needs line; C01 (reason in the third Check) repaired: "every positive multiple `c·g_ℍ𝔹` has planes of curvature `−4/c` and planes of curvature `−1/c`"; C02 (consumer not named) repaired by the added consumer sentence; C03 (old passages end at §5.7) repaired in the Ordering paragraph only, the rest is C01 above; N01 and N02 repaired (basis named in the Ricci sentence; `x*dx` replaces the second use of `⟨·,·⟩`).
- Library declarations opened at the pin (8): `isOpenMap_smul_of_sigmaCompact` (`Mathlib/Topology/Algebra/Group/OpenMapping.lean`); `Subgroup.connectedSpace_of_quotient` (`TauCeti/Topology/Algebra/Group/Connected.lean`); `Quaternion.toComplexMatrix`, `Quaternion.trace_toComplexMatrix` (`TauCeti/Algebra/Quaternion/ComplexMatrix.lean`); `TauCeti.quaternionicUnitaryLieAlgebra`, `TauCeti.quaternionicUnitaryGram` (`TauCeti/Algebra/Lie/Symplectic/QuaternionicUnitary.lean`); `LieAlgebra.Symplectic.isSimple_sp` (`.../Symplectic/IsSimple.lean`); `LieAlgebra.Symplectic.killingForm_apply` (`.../Symplectic/Killing.lean`). Each states what the route uses.
- Added list lines (7 entries read): the Ordering clause, the consumer sentence, the Mathlib entry and the Tau Ceti entry name only what §5.8 needs or who uses it; file paths in the Tau Ceti entry exist at the pin; no statement, instruction, gap or hidden text.
- Duplication: the pinned Tau Ceti has the Lie algebra `𝔰𝔭(p, q)`, its Cartan involution and the restricted roots of `𝔰𝔭(1, n)`, which §5.8 cites or does not restate; neither pin nor any roadmap on main or open states the group `Sp(m, 1)`, the ball model, its metric or curvature. Record check: no layer or item of the merge-base README is removed or retitled; the only deleted line is the Ordering line, regrown with its old text intact.
- Seeded sample: none of its targets (§§0.1–5.4) lies in changed or affected text; §5.3, which §5.8 cites, was recomputed on `SL₂(ℝ)` (`−½`) and `SO₀(4, 1)` (`−1/6`) in the previous round and is unchanged.
- Elaboration of `Suggested.lean` (unchanged by the diff): exit 0, 12 `sorry` warnings, no other message; no declaration added, so no signature to compare.
- Dependency check: `depcheck: 41 roadmaps, 147 edges, 0 problem(s)`; no UPWARD or CYCLE line. No file changes outside the two roadmap folders of the pull request.
- Pull request text: its paragraph on this folder (§5.8 at the end of Layer 5; a clause in the Ordering paragraph, the consumer, the Mathlib and Tau Ceti declarations in the supplier contracts; no other line or file) agrees with the diff.

Overlap check: read LieGroupsPartII, LieGroups, BallQuotientsAndComplexHyperbolicLattices; nothing shared. Quaternionic hyperbolic space is owned here and consumed by HyperkahlerAndQuaternionKahlerGeometryDictionary §6.2; the open revision that marks the core roadmaps merges cleanly with this head.

Source independence: changed passages only. The route paragraph, the reworded Check and Ricci sentence and the four list entries were compared with 2 texts (Eschenburg's notes; the module docstring of `TauCeti/Algebra/Lie/Symplectic/QuaternionicUnitary.lean`): nothing shared beyond formulas and declaration names. §5.8 carries no source locator. Largest share Knapp2002, 18 of 55 named-source citations, unreadable. No layer added, removed or reordered, so the arrangement was not compared.

Research link: §5.8 fixes the ball model and the `[−4, −1]` curvature normalisation of quaternionic hyperbolic space, which HyperkahlerAndQuaternionKahlerGeometryDictionary §6.2 uses for quaternion-Kähler quotients and entropy rigidity (Humbert, arXiv:2409.11197). This rests on that README and on the Humbert text read in the previous round.

Scope: mainstream mathematics — the rank-one symmetric space `Sp(m, 1)/(Sp(1) × Sp(m))` belongs to the roadmap's subject; its references are Knapp (Birkhäuser, 2002) and Helgason (Academic Press, 1978), venues as the README gives them and not opened, and Kostant, Ann. Sci. ÉNS (4) 6 (1973), verified on its Numdam title page. No cited work is the pull request author's.

## Not verifiable

- Knapp2002, Warner1972, BorelJi2006, BourbakiLieIV and Borel1991 are settled as uncertified, and Helgason has no legal copy; §5.8 cites none of them and derives its statements from §§0.4, 5.2, 5.3, 5.7 and pinned declarations.

## Source issues

- none

## For the human reviewers

- **Not tested:** Knapp2002, the README's most-cited source (18 of 55 named-source citations), is uncertified and its text was not compared; §5.8 itself cites no source.
