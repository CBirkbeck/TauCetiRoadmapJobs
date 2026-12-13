# Review of SurfaceGroupCharacterVarieties (pull request #4629 at 0c812c7)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 6 changed lines since `66d1f26`. The change replaces three citations of ReductiveGroups Layer 5 in the proof sketches of §6.3 and §6.4 with the sections this pull request cuts that layer into (§5.1 twice, §5.3 once); I read each cited section at this head and each states what the sketch uses there. Accepted, with no finding, one small correction (two supplier gaps inherited from `main`, in text the change does not touch) and no format notes. Nothing is left for a human to decide.

## C01 — Untouched text: README, §6.3 (lines 1826, 1844), the end of §6.4 (line 1887), Layer 6's Examples and Dependencies (lines 2019, 2027) and the ReductiveGroups contracts (lines 2889–2898, 2927): two supplier gaps inherited from `main` remain

The converse in §6.3 and Layer 6's `Γ = ℤ` Example rest on `ker(Ad) = Z(G)` for a connected affine group of finite type in characteristic zero, and no roadmap states it: ReductiveGroups Layer 2 at this head (lines 1624–1661) defines `Ad` and its naturality and nothing more, and has no Borel–Tits statement either. This pull request neither introduced these two requests nor changes them.

This pull request already changes ReductiveGroups, so the adjoint kernel could be stated there as a new section at the end of Layer 2, with the `O₂` Check of §6.3 as its negative control, and lines 1826, 1844, 2019, 2027 and 2895–2898 would then cite it; AdmissiblePairsAndPadicHodgeStructures (its contract at line 2056) asks ReductiveGroups for the same statement, so one section serves both. The contract at line 2892 says §6.4 does not depend on Borel–Tits, so the smallest repair there is to drop the "must provide" paragraph (lines 2889–2893) and the token at lines 1887 and 2927 and name the theorem in words in the remark on how ArithmeticGaloisRepresentations §1.17 can be proved; the alternative is a new section at the end of ReductiveGroups Layer 7, cited from here.

## Previous findings

The previous review of this folder (at head `ff785d3` of this pull request) had no finding and one small correction, the inherited supplier gaps. It is not repaired: the folder's text is the same at this head ("`R_u(Z⁰) ⊆ ker(Ad) = Z(G)` (gap:adjoint-kernel, …" at line 1826), it lies in untouched text, and it is C01 again above.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| §6.3 sketch, line 1825: `R_u(Z⁰)` has nonzero fixed vectors on each simple summand (ReductiveGroups §5.1) | `Z = U ⊂ SL₂` on `𝔰𝔩₂`; `Z = N(T)` | `Ad(u_a)`: `E↦E`, `H↦H−2aE`, `F↦F+aH−a²E`; fixed space `kE ≠ 0`, no complement. `N(T)`: `R_u = 1`, vacuous. | §5.1 (unipotent ⇔ nonzero fixed vector in every nonzero representation) gives it | none |
| §6.3 sketch, line 1828: `Z(G)` has no nontrivial unipotent subgroup (ReductiveGroups §5.1) | `Z(SL₂) = μ₂`, `Z(GL₂) = 𝔾_m` | `(−1 − 1)² = 4 ≠ 0`: `−1` not unipotent; `𝔾_m`: only unipotent point `1`. §5.1 (Milne 14.18): unipotent → multiplicative type is trivial. | holds | none |
| §6.4 sketch, line 1869: `B = B_u ⋊ T`, `B_u = 1` gives a torus (ReductiveGroups §5.3) | `B₂ ⊂ GL₂`; `Z⁰/C = 𝔾_m` | `[[a,b],[0,d]] = [[1,b/d],[0,1]]·diag(a,d)`, `B_u = U₂`. `𝔾_m`: `B = T = 𝔾_m`, `2ⁿ ≠ 1` for `n ≠ 0` in char 0. | §5.3 (Milne 16.33(d), over `k̄`) gives it | none |
| §6.3 statement: `𝔤` semisimple under `Z` ⇔ `Z⁰` reductive (`G` connected, char 0) | `T`, `U`, `N(T)` in `SL₂`; `G = O₂` | `T`: weights `2, 0, −2`, semisimple. `U`: not. `N(T)`: `kH ⊕ (kE ⊕ kF)`. `O₂`: reflection acts by `−1` on `𝔰𝔬₂`, `ker Ad = SO₂ ≠ {±1}`. | holds; connectedness needed | none |
| §6.4 finite generation (sketch around the changed line) | `𝔾_m` over `ℂ`; `𝔾_a` over `𝔽̄_p` | `⟨2⟩` infinite, dense in `𝔾_m`; over `𝔽̄_p` every finitely generated subgroup of `𝔾_a` is finite. | char 0 used, as stated | none |
| Headline `isReductiveRep_tfae` (§6.7), fed by §§6.3–6.4 | `Γ = ℤ`, `SL₂(ℝ)`: `ρ(1) = [[1,1],[0,1]]`; rotation by 90° | Unipotent: `(Ad−1)H = −2E ≠ 0`; `diag(t,1/t)` conjugates to `[[1,t²],[0,1]] → 1`, orbit not closed: all false. Rotation: `Ad` eigenvalues `1, −1, −1`, orbit closed: all true. | consistent | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §6.3 sketch (line 1825) | ReductiveGroups §5.1 | yes, heading 5.1 (line 2463) | yes: unipotent ⇔ every nonzero representation has a nonzero fixed vector (Milne 6.45, 14.3) | changed |
| §6.3 sketch (line 1828) | ReductiveGroups §5.1 | yes | yes: every homomorphism from a unipotent group to one of multiplicative type is trivial (Cor. 14.18); stability under subgroups | changed |
| §6.4 sketch (line 1869) | ReductiveGroups §5.3 | yes, heading 5.3 (line 2519) | yes: over `k̄`, `G = G_u ⋊ T` (Milne 16.33(d)) | changed |
| §6.3 `*Needs:*` | ReductiveGroups Layers 2, 5, 6 | yes | `Ad`, §§5.1–5.3, §§6.1–6.2 yes; `ker(Ad) = Z(G)` no, inherited from `main` | C01; unchanged |
| §6.4 `*Needs:*` | ReductiveGroups Layers 2, 3, 3A, 4, 5, 5P, 7 | yes | yes; the layer citation of 5 reaches §§5.1–5.3 | unchanged |
| §6.4 `*Needs:*` | ArithmeticGaloisRepresentations §§1.11, 1.17 | yes | yes (unchanged by this pull request since the previous review) | unchanged |

- Source locators: the changed text cites none. The seeded sample (§§0.2, 0.4, 0.5, 1.2, 2.1, 2.2, 2.3, 3.4, 3.5, 5.3, 6.1, 6.2, 6.6, 6.7, 7.3) falls outside the changed and affected text: none of these cites ReductiveGroups Layer 5 or the sketches of §§6.3–6.4, and no statement changed. The README flags no locator as unverified.
- Cross-roadmap citations resolved at this head: ReductiveGroups §5.1 (lines 2463–2492), §5.3 (lines 2519–2539), and the headings of Layers 2, 3, 3A, 4, 5, 5P, 6, 7. ReductiveGroups and ArithmeticGaloisRepresentations are unchanged between `ff785d3` and this head.
- Record: 8 layers at the merge base and at this head; no heading, item or Lean declaration removed, added or retitled; `Suggested.lean` unchanged since the merge base.
- Automatic checks: all passed (one note of form, the bare `import Mathlib`). Dependency check, rerun: `depcheck: 35 roadmaps, 155 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean`: 32 warnings, all ``declaration uses `sorry` ``, no error.
- Other open pull request changing this roadmap: the core-roadmap marking pull request; the two merge cleanly.
- Pull request's text: "Citations elsewhere that name a single section's title or object now name that section; the rest stay layer citations" and "ReductiveGroups: 5 → 3" describe this folder's change; nothing in the text is contradicted for this folder.
- Downstream-use check not run: a review of a change that alters no statement.

Overlap check: read MappingClassGroupsAndCanonicalRepresentations, TeichmullerGeometry, MordellLawrenceVenkatesh (on `main`), SurfaceBundlesAndMappingClassGroupsOfSpheres, GeometricTopologyPartII (open); nothing shared with the change: unipotent groups and the solvable decomposition are owned by ReductiveGroups Layer 5 and cited here.

Source independence: changed passages only; 3 passages compared (the two changed sentences of §6.3's sketch, the changed sentence of §6.4's) with 1 source (BateMartinRohrle2005, Corollary 3.42 and §2.4), none shared; largest share BCGGO2024 and Sikora2012, 14 of 83 source mentions each as counted in an earlier review; no layer added, removed or reordered, so the arrangement was not compared.

Research link: Layer 6 characterises reductive surface-group representations (closed orbits, complete reducibility, reductive Zariski closure), the basis of the character varieties in Bradlow–Collier–García-Prada–Gothen–Oliveira 2021, resting on Richardson 1988, Bate–Martin–Röhrle 2005 and Sikora 2009; Layers 1–3 and 7 give the mapping class action Landesman–Litt 2022 study. Rests on the README and its sources.

## Not verifiable

- RichardsonSlodowy1990 (waived) and Richardson1988 (uncertified), cited in §§6.5–6.7 by locator alone; the change touches neither citation.

## Source issues

- none

## For the human reviewers

- none
