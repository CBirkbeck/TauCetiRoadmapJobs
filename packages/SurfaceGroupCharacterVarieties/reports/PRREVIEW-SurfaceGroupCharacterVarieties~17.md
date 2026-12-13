# Review of SurfaceGroupCharacterVarieties (pull request #4629 at ff785d3)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 6 changed lines since `66d1f26`. The change replaces three citations of ReductiveGroups Layer 5 in the proof sketches of §6.3 and §6.4 with the sections the same pull request cuts that layer into (§5.1 twice, §5.3 once). I checked each against ReductiveGroups at this head, and each cited section states what the sketch uses there. Accepted, with no finding, one small correction (two supplier gaps inherited from `main`, in text the change does not touch) and no format notes. The previous review's two small corrections are already repaired on `main`, and nothing is left for a human to decide.

## C01 — Untouched text: README, §6.3 (line 1826), the end of §6.4 (line 1887), Layer 6's Examples and Dependencies (lines 2019, 2027) and the ReductiveGroups contracts (lines 2889–2898): two supplier gaps inherited from `main` remain

The adjoint-kernel gap holds up §6.3's converse and Layer 6's `Γ = ℤ` Example, because nothing in the repository states that the kernel of `Ad` is the centre. ReductiveGroups at this head has no Borel–Tits statement and no statement that `ker(Ad) = Z(G)`. Its Layer 2 (lines 1624–1662) defines `Ad` and its naturality and nothing more. This pull request did not introduce either gap and does not change them.

This pull request already changes ReductiveGroups, so the adjoint kernel could be stated there as a new section at the end of Layer 2: for a connected affine group of finite type over a field of characteristic zero, `ker(Ad) = Z(G)`. That section would carry the `O₂` Check of §6.3 as its negative control, and lines 1826, 2019, 2027 and 2895–2898 would then cite it. The contract at line 2892 says that §6.4 does not depend on Borel–Tits. So the smallest repair for that gap is to drop its "must provide" paragraph (lines 2889–2893) and the token at lines 1887 and 2927, and to name the Borel–Tits theorem in words in the remark on how ArithmeticGaloisRepresentations §1.17 can be proved. The alternative is to state it as a new section at the end of ReductiveGroups Layer 7 and cite that section.

## Previous findings

The previous AI review of this folder (at an earlier head of another pull request) had no finding and two small corrections. Both are repaired in the text this pull request inherits from `main`:

- C01 (gap:borel-tits on §6.4's `*Needs:*` line): repaired. Lines 1917–1919 now end "ReductiveGroups Layer 7; ArithmeticGaloisRepresentations §1.17". Layer 6's Dependencies (line 2027) name only gap:adjoint-kernel. The contract (line 2892) says the gap is "Used only in the route to ArithmeticGaloisRepresentations §1.17 … §6.4 cites §1.17 and does not depend on it".
- C02 (scope list omits §1.17): repaired. Lines 2493–2495 name "ArithmeticGaloisRepresentations §1.17, **Reductive identity components**".

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| §6.3 sketch, line 1825: `R_u(Z⁰)` has nonzero fixed vectors on each simple summand (ReductiveGroups §5.1) | `Z = U ⊂ SL₂` on `𝔰𝔩₂`; `Z = N(T)` | `Ad(u_a)`: `E↦E`, `H↦H−2aE`, `F↦F+aH−a²E`; fixed space `kE ≠ 0`, not a summand. `N(T)`: `R_u = 1`, vacuous. | §5.1 (unipotent ⇔ fixed vector) gives it | none |
| §6.3 sketch, line 1828: `Z(G)` contains no nontrivial unipotent subgroup (ReductiveGroups §5.1) | `Z(SL₂) = μ₂`, `Z(GL₂) = 𝔾_m`; char `p`: `α_p → μ_p` | `(−1 − 1)² = 4 ≠ 0`, so `−1` is not unipotent; `𝔾_m` has unipotent point only `1`. §5.1's Cor. 14.18 kills `U ↪ M`, so `U = 1`. | holds | none |
| §6.4 sketch, line 1869: `B = B_u ⋊ T`, so `B_u = 1` gives a torus (ReductiveGroups §5.3) | `B₂ ⊂ GL₂`; `Z⁰/C = 𝔾_m` | `[[a,b],[0,d]] = [[1,b/d],[0,1]]·diag(a,d)`; `B_u = U₂`. For `𝔾_m`: `B = 𝔾_m`, point `2` of infinite order in char 0. | §5.3 (Milne 16.33(d)) gives it | none |
| §6.3 statement: `Ad` on `𝔤` semisimple ⇔ `Z⁰` reductive (`G` connected, char 0) | `T`, `U`, `N(T)` in `SL₂`; `G = O₂` | `T`: weights `2, 0, −2`, semisimple. `U`: not. `N(T)`: `kH ⊕ (kE ⊕ kF)`, semisimple. `O₂`: `Ad(r) = −1` on `𝔰𝔬₂`, `ker = SO₂ ≠ {±1}`. | holds; connectedness needed | none |
| BMR2005 Cor. 3.42, cited in §6.3's statement | text at locator | BateMartinRohrle2005 lines 814–815: `Lie G` semisimple `H`-module ⇔ `G`-cr, for `p > 2h − 2`; char 0 by §2.2. | matches | none |
| §6.4 finite generation (sketch around the changed line) | `𝔾_m`, `𝔾_a^n` over `ℂ`; `𝔾_a` over `𝔽̄_p` | `⟨2⟩` dense in `𝔾_m`; `ℤv` infinite, closure `kv`; over `𝔽̄_p` finitely generated subgroups are finite. | char 0 used, as stated | none |
| Headline `isReductiveRep_tfae` (§6.7), fed by §§6.3–6.4 | `Γ = ℤ`, `SL₂(ℝ)`: `ρ(1) = [[1,1],[0,1]]`; rotation by 90° | Unipotent: `(Ad−1)H = −2E ≠ 0`, not semisimple; `diag(t,1/t)` conjugates to `[[1,t²],[0,1]] → 1`, orbit not closed: all four false. Rotation: `Ad` eigenvalues `1, −1, −1`; orbit `{tr = 0}` sheet, closed: all true. | consistent | none |
| Headline `exists_outAction_iff_commute` (Layer 1) | `Γ = H = S₃`, `ρ = id`; `H` abelian | `ρ∘c_{(12)} ≠ ρ` (image noncommutative): no descent. Abelian `H`: `ρ∘c_g = ρ`: descends. | consistent | none |
| Headline real Kempf–Ness (Layer 5) | `ℝ_{>0}` on `ℝ²` by `diag(t, 1/t)` | `v = (1,1)`: `⟨Av,v⟩ = 1 − 1 = 0`, orbit `xy = 1` closed. `v = (1,0)`: `⟨Av,v⟩ = 1`, orbit a ray, closure adds minimal `0`. | consistent | none |
| Headline complex comparison and Hausdorff `𝒳` (Layer 7) | `Γ = ℤ`, `G = SL₂(ℂ)` | `Hom//G = 𝔸¹` by trace; each `c ∈ ℂ` has one semisimple class (`c = ±2`: `±1`). `𝒳 → ℂ` bijective, Hausdorff. | consistent | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §6.3 sketch (line 1825) | ReductiveGroups §5.1 | yes, heading 5.1 | yes: unipotent ⇔ every nonzero representation has a nonzero fixed vector (Milne 6.45, 14.3) | changed |
| §6.3 sketch (line 1828) | ReductiveGroups §5.1 | yes | yes: homomorphisms unipotent → multiplicative type trivial (Cor. 14.18), subgroups of unipotent | changed |
| §6.4 sketch (line 1869) | ReductiveGroups §5.3 | yes, heading 5.3 | yes: over `k̄`, `G = G_u ⋊ T` for smooth connected solvable `G` (Milne 16.33(d)) | changed |
| §6.3 `*Needs:*` | ReductiveGroups Layer 2 | yes | `Ad` yes; `ker(Ad) = Z(G)` no, declared as gap:adjoint-kernel | C01 |
| §6.3 `*Needs:*` | ReductiveGroups Layer 5 | yes (§§5.1–5.3) | yes | layer citation reaches §5.1 |
| §6.3 `*Needs:*` | ReductiveGroups Layer 6 | yes | yes: `Z(G)` of multiplicative type (§6.1); char-0 linear reductivity of `G` ⇔ of `G°` (§6.2) | unchanged |
| §6.4 `*Needs:*` | ArithmeticGaloisRepresentations §1.11 | yes | yes: paragraphs on complete reducibility and closed tuples, cocharacter limit | unchanged |
| §6.4 `*Needs:*` | ReductiveGroups Layers 2, 3, 3A, 4 | yes | yes: `Ad`; identity components and quotients; 3A.3 boundary dimension; Jordan decomposition | unchanged |
| §6.4 `*Needs:*` | ReductiveGroups Layer 5 | yes | yes: §5.3 decomposition, §5.1 | unchanged |
| §6.4 `*Needs:*` | ReductiveGroups Layer 5P | yes | yes: polynomial exp/log of unipotent points, char 0 | unchanged |
| §6.4 `*Needs:*` | ReductiveGroups Layer 7 | yes | yes: §7.1, `G/B` complete (Milne 17.9) | unchanged |
| §6.4 `*Needs:*` | ArithmeticGaloisRepresentations §1.17 | yes | yes: `G`-cr closed `H` has reductive `H⁰` (BMR §2.4) | unchanged |

- The changed text cites no source locator. One locator in the affected statement was checked against its text (BateMartinRohrle2005 Corollary 3.42, line 814). The seeded sample (§§0.4, 0.7, 0.8, 1.3, 2.2, 2.3, 2.5, 3.3, 4.3, 5.2, 6.1, 6.2, 7.1, 7.4, 7.5) falls outside the changed and affected text: none cites ReductiveGroups Layer 5 or depends on §6.3's or §6.4's sketches. The README flags no locator as unverified.
- Cross-roadmap citations resolved at this head: ReductiveGroups §§5.1, 5.3, Layers 2, 3, 3A, 4, 5, 5P, 6, 7 and §3A.5c; ArithmeticGaloisRepresentations §§1.7, 1.11 (both paragraphs), 1.17. ArithmeticGaloisRepresentations is unchanged by this pull request. Every other ReductiveGroups Layer 5 citation in this README (lines 1843, 1918, 2026, 2484 and the contract) stays a layer citation, which still covers §§5.1–5.3.
- Record: 8 layers at the merge base and at this head; no heading, item or Lean declaration removed, added or retitled. `Suggested.lean` is unchanged since the merge base.
- Automatic checks: all passed. The one note, the bare `import Mathlib`, is about form. Dependency check, rerun: `depcheck: 35 roadmaps, 155 edges, 0 problem(s)`, with no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` gives 32 warnings, all ``declaration uses `sorry` ``, and no error.
- Other open pull request changing this roadmap: the core-roadmap marking pull request, which merges cleanly with this one. No file outside the folders the brief names as this pull request's own is changed.
- Pull request's text: "Citations elsewhere that name a single section's title or object now name that section; the rest stay layer citations" and "ReductiveGroups: 5 → 3" describe this folder's change exactly. Nothing in the text is contradicted for this folder.
- Downstream-use check not run: this is an incremental review, and the change alters no statement.

Overlap check: read MappingClassGroupsAndCanonicalRepresentations, TeichmullerGeometry and MordellLawrenceVenkatesh on `main`, and SurfaceBundlesAndMappingClassGroupsOfSpheres and GeometricTopologyPartII at their open heads. Nothing is shared with the change: the unipotent radical and the solvable decomposition are owned by ReductiveGroups Layer 5 and cited here. The two open roadmaps consume this roadmap's Layers 2, 3 and §7.2 and own nothing of Layer 6.

Source independence: changed passages only; 3 passages compared (the two changed sentences of §6.3's sketch, the changed sentence of §6.4's) with 1 source (BateMartinRohrle2005 around Corollary 3.42 and §2.4). None is shared: the fixed-vector route is the roadmap's own. Largest share BCGGO2024 and Sikora2012 (14 of 83 source mentions each, as counted in the previous review). No layer added, removed or reordered, so the arrangement was not compared.

Research link: Layer 6 characterises reductive surface-group representations (closed orbits, `G`-complete reducibility, reductive Zariski closure), the basis of the character varieties in Bradlow–Collier–García-Prada–Gothen–Oliveira 2021, resting on Richardson 1988, Bate–Martin–Röhrle 2005 and Sikora 2009. Layers 1–3 and 7 give the mapping class action that Landesman–Litt 2022 study. Rests on the README and its sources.

## Not verifiable

- RichardsonSlodowy1990 (waived) and Richardson1988 (uncertified) are cited in §§6.5–6.7 by locator alone. The change touches neither citation.

## Source issues

- none

## For the human reviewers

- none
