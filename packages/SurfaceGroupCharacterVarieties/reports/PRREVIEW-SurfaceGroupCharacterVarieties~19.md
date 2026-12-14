# Review of SurfaceGroupCharacterVarieties (pull request #4629 at 279a23c)

**Verdict:** accepted

**Summary.** An incremental re-review of the 47 lines changed since `0c812c7`. They lie only in the two generated progress files of the folder (`STATUS.md` and `PROGRESS.md`), which arrived by merging `main` and are identical to `main`'s; `README.md` and `Suggested.lean` are unchanged since the previous review, and the folder still differs from `main` by the same three citations of ReductiveGroups §5.1 and §5.3, which resolve at this head. Accepted, with no finding, one small correction (two supplier gaps inherited from `main`, in text the change does not touch) and no format notes. Nothing is left for a human to decide.

## C01 — Untouched text: README, §6.3 (lines 1826, 1844), the end of §6.4 (line 1887), Layer 6's Examples and Dependencies (lines 2019, 2027) and the ReductiveGroups contracts (lines 2889–2898, 2927): two supplier gaps inherited from `main` remain

The converse in §6.3 and Layer 6's `Γ = ℤ` Example rest on `ker(Ad) = Z(G)` for a connected affine group of finite type in characteristic zero, and no roadmap states it: ReductiveGroups at this head has no statement of the adjoint kernel and no Borel–Tits statement (a search of its README for either finds nothing). This pull request neither introduced these two requests nor changes them.

This pull request already changes ReductiveGroups, so the adjoint kernel could be stated there as a new section at the end of Layer 2, with the `O₂` Check of §6.3 as its negative control, and lines 1826, 1844, 2019, 2027 and 2895–2898 would then cite it. The contract at line 2892 says §6.4 does not depend on Borel–Tits, so the smallest repair there is to drop the "must provide" paragraph (lines 2889–2893) and the token at lines 1887 and 2927 and name the theorem in words in the remark on how ArithmeticGaloisRepresentations §1.17 can be proved; the alternative is a new section at the end of ReductiveGroups Layer 7, cited from here.

## Previous findings

The previous review of this folder (at head `0c812c7`) had no finding (no R01) and one small correction, the inherited supplier gaps. It is not repaired: the text is the same at this head ("`R_u(Z⁰) ⊆ ker(Ad) = Z(G)` (gap:adjoint-kernel, …" at line 1826), it lies in untouched text, and it is C01 again above.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| §0.3 sum relation `t + t' = xv + yw + zu − xyz` (cited by the changed status text) | `A=[[1,1],[0,1]]`, `B=[[1,0],[1,1]]`, `C=[[2,1],[1,1]]`; `A=B=C=1` | `x,y,z,u,v,w = 2,2,3,3,4,4`; `t=7`, `t'=6`; right side `8+8+9−12 = 13`. Identity: `2+2 = 12−8`. | holds | none |
| §0.3 product relation `t t' = x²+…+uvw − 4` | same two triples | Left `42`; right `58 − 12 − 24 − 24 + 48 − 4 = 42`. Identity: `4 = 24 − 24 + 8 − 4`. | holds; status text's "two roots of a monic quadratic" agrees with README | none |
| §0.1 `A + A⁻¹ = tr A · 1`, `tr(A⁻¹B) = tr A tr B − tr AB` (cited by the changed progress text) | `A`, `B` as above | `A + A⁻¹ = [[2,0],[0,2]]`; `A⁻¹B = [[0,−1],[1,1]]`, trace `1 = 4 − 3`. | holds | none |
| §0.4 powers through `S_n` (cited by the changed status text) | `n = 2`, `n = 0`, `n = −1` | `A² = tA − 1` (`S₁ = t`, `S₀ = 1`); `A⁰ = 1` (`S₋₁ = 0`, `S₋₂ = −1`); `A⁻¹ = t − A` (`S₋₂ = −1`, `S₋₃ = −t`). | consistent with §0.1 | none |

No statement changed since `0c812c7`; the rows of the previous review for untouched statements (§§6.3, 6.4, 6.7) stand as in the previous review, of `0c812c7`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §6.3 sketch (line 1825) | ReductiveGroups §5.1 | yes, heading 5.1 (line 2463) | yes: unipotent ⇔ every nonzero representation has a nonzero fixed vector (Milne 6.45, 14.3) | resolved again at this head |
| §6.3 sketch (line 1828) | ReductiveGroups §5.1 | yes | yes: homomorphisms from unipotent to multiplicative type are trivial (Cor. 14.18) | resolved again |
| §6.4 sketch (line 1869) | ReductiveGroups §5.3 | yes, heading 5.3 (line 2519) | yes: over `k̄`, `G = G_u ⋊ T` (Milne 16.33(d)) | resolved again |

- Change since `0c812c7`: `STATUS.md` (38 lines) and `PROGRESS.md` (9 lines) only, both generated and equal to `main`'s; `README.md`, `Suggested.lean` and `metadata.toml` unchanged. Against `main` the folder differs by 6 README lines (the three citations above).
- Source locators: the changed text cites none; the seeded sample (§§0.1, 0.2, 0.5, 0.6, 0.8, 3.1, 4.1, 6.1–6.4, 6.7, 7.1, 7.2, 7.5) falls in no changed passage, and the README flags no locator as unverified.
- Cross-roadmap citations resolved at this head: ReductiveGroups §5.1 (lines 2463–2492) and §5.3 (lines 2519–2539); the READMEs of ReductiveGroups, ArithmeticGaloisRepresentations, MordellLawrenceVenkatesh and TeichmullerGeometry are unchanged since `0c812c7` (only their generated progress files moved).
- Record: 8 layers (0–7) at the merge base and at this head; no heading, item or Lean declaration removed, added or retitled.
- Automatic checks: all passed (one note of form, the bare `import Mathlib`). Dependency check, rerun: `depcheck: 24 roadmaps, 110 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean`: 32 warnings, all ``declaration uses `sorry` ``, no error.
- Other open pull request changing this roadmap: the core-roadmap marking pull request; the two merge cleanly.
- Pull request's text: for this folder it says only that citations naming a single section's object now name that section and "ReductiveGroups: 5 → 3"; both hold at this head. The generated progress files came from `main` and need no mention.

Overlap check: read MappingClassGroupsAndCanonicalRepresentations, TeichmullerGeometry, SurfaceBundlesAndMappingClassGroupsOfSpheres, MordellLawrenceVenkatesh (on `main`), GeometricTopologyPartII (open); nothing shared with the change, which adds no object.

Source independence: changed passages only; the changed passages are generated progress text that cites no source, so 0 passages compared with 0 sources; largest share BCGGO2024 and Sikora2012, 14 of 83 source mentions each as counted in an earlier review; no layer added, removed or reordered, so the arrangement was not compared.

Research link: Layer 6 characterises reductive surface-group representations (closed orbits, complete reducibility, reductive Zariski closure), the basis of the character varieties in Bradlow–Collier–García-Prada–Gothen–Oliveira 2021, resting on Richardson 1988, Bate–Martin–Röhrle 2005 and Sikora 2009; Layers 1–3 and 7 give the mapping class action Landesman–Litt 2022 study. Rests on the README and its sources.

## Not verifiable

- RichardsonSlodowy1990 (waived) and Richardson1988 (uncertified), cited in §§6.5–6.7 by locator alone; the change touches neither citation.

## Source issues

- none

## For the human reviewers

- none
