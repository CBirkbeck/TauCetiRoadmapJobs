# Review of CompletedCohomologyAndLocalGlobalCompatibilityPartII (pull request #5277 at 3d2f4bb)

**Verdict:** accepted

**Summary.** An incremental re-review of one changed line: in the proof route of §4.1 the citation for "R and A are equidimensional" now separates LocalGaloisDeformationRings §1.26 from this roadmap's own §2.1, and both sections state what the sentence uses, so the change is correct. There is no finding and no small correction; one format note is carried over and one question for the author. Nothing is left for a human to decide.

## N01 — The Mathlib and Tau Ceti contracts give line numbers of library files

The contracts "From Mathlib" and "From Tau Ceti" (lines 525–534) give line numbers after declaration names, for example "`FaithfulSMul` in `Mathlib/Algebra/Group/Action/Faithful.lean`, line 47". These drift with the next library commit; the declaration's name and file alone suffice.

## Questions for the author

- In §3.6(b) and §6.4 the tame clause says `ψ|U_E^{m+1}=θ|U_E^{m+1}`. Under which reciprocity map is `W_E^ab` identified with `E^×` there: the geometric one of the Conventions? EP Proposition 3.19 does not say, and Bushnell–Henniart's paper, which its proof cites, is not among the texts available here. The point sets of §§6.4–6.5 do not depend on the answer.

## Deferred findings

- D01 — stands

## Previous findings

- The previous report had no finding (no R item).
- N01 (line numbers of library files) — not repaired: "`FaithfulSMul` in `Mathlib/Algebra/Group/Action/Faithful.lean`, line 47" stands. Written again as N01.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §4.1 route, line 290: "R and A are equidimensional (LocalGaloisDeformationRings §1.26; §2.1)" | the two citations opened; before the change "§1.26, §2.1" read as LocalGaloisDeformationRings §2.1 | §1.26(1): `R□` a complete intersection, "hence equidimensional"; own §2.1: A "O-flat, reduced and equidimensional"; LocalGaloisDeformationRings §2.1 is the tame quotient away from p, silent on A | The new reading is the true one | none |
| §4.1 route: `dim R∞/𝔮=dim R+dim A−1` for minimal 𝔮, hence `dim R/𝔭=dim R` | the Check's R=O[[u]], A=O[[x]]/(x(x−ϖ)); the non-minimal prime (x,u) | dim R=2, dim A=1; R∞/(x)≅O[[u]] of dimension 2=2+1−1, contraction 0; R∞/(x,u)≅O of dimension 1, contraction (u), dim R/(u)=1<2 | Holds for minimal primes only, as stated | none |
| §4.1 route: the image x of y contains exactly one minimal prime | LocalGaloisDeformationRings §1.26(3); p=2, K=ℚ_2, d=1 (its Check) | `R□[1/p]≅∏_χ R^{□,χ}[1/p]`; `ℤ_2[T]/(T²−1)[[X,Y]]`: (T−1), (T+1) meet only mod 2, disjoint after inverting 2 | Holds at characteristic-zero points | none |

The rows for untouched statements stand as in the previous review, of `dee488e`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.1 | LocalGaloisDeformationRings §1.26 | yes, at this head | yes: `R□` equidimensional; `R□[1/p]` the product of the domains `R^{□,χ}[1/p]`; minimal primes indexed by χ | the citation the change separates |
| §4.1 | LocalGaloisDeformationRings §F.0.1 | yes, on `main` and at this head | yes: `dim T=1+Σd_i` for completed products of O-flat coefficient rings | untouched since the previous review |
| §4.1 | DeformationAndDerivedPatchingAlgebra §1.12, §§4.4, 4.7 | yes, at this head | yes: the complete-local tensor comparison; generic fibres; valued points | untouched |
| §4.1 | PadicHodgeTheory §3.6 | yes, on `main` | yes, as the earlier reviews record: characters with labelled weights | untouched |
| §4.1 | CompletedCohomologyAndLocalGlobalCompatibility §5.3 | yes, at this head | yes: the support of the patched module is a union of components | untouched |

- Folder diff since `dee488e`: 1 line of `README.md` (one comma becomes a semicolon in §4.1); no heading, layer, `*Needs:*` line or Lean declaration changed. The `*Needs:*` line of §4.1 already lists §2.1 and LocalGaloisDeformationRings §1.26.
- Supplier headings changed since `dee488e` by the merge of `main` (AdicSpacesPartIII, EndoscopicTransferAndUnitaryTraceComparison, ReductiveGroups): none is an id this README cites; the citation resolver finds every cross-roadmap citation of the README.
- The pull request's text: the title and what the description says of this roadmap recomputed at this head: 13 distinct slugs at the merge base, 0 at the head; the ten supplier units it names (§§5.13–5.15, §§4.8–4.9, §1.26, §2.54, §0.18, §SR.5.4, §R2.14) each present; 24 README files and 4 Lean files changed. No sentence is contradicted.
- Source locators read this round: 0 (the changed passage alters no locator; the seeded sample stands as in the earlier full review).
- Automatic checks: all passed on this folder. Dependency check output: `depcheck: 35 roadmaps, 157 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `TauCetiRoadmap/CompletedCohomologyAndLocalGlobalCompatibilityPartII/Suggested.lean` (no declaration; the docstring names the headlines as not statable): exit 0, no messages.
- Changes outside the roadmap folders the pull request names as its own: none (the three-dot diff against `main`, those folders excluded, is empty).

Overlap check: read CompletedCohomologyAndLocalGlobalCompatibility, HilbertModularVarietiesAndShimuraCurvesPartII, PotentialAutomorphyInfrastructurePartII; nothing shared beyond what the previous reviews record (the component comparison of `(Spf A)^rig` is stated only here, §2.3). The other open pull request changing this folder merges cleanly with this one. SmoothRepresentationsOfLocalGroups §SR.5.4 is added by two open pull requests: the second to merge renumbers its addition and its citations (D01).

Source independence: changed passages only; 1 passage compared (the changed sentence of §4.1 cites roadmap sections, no source), none shared; largest share EP, roughly 55 of 140 locators, as in the previous review; no layer added, removed or reordered, so contents not compared again.

Research link: Layers 4–6 state the local faithfulness and density theorems of Böckle–Iyengar–Paškūnas (2023) and Emerton–Paškūnas (2020), and the all-prime crystalline density of Böckle–Iyengar–Paškūnas (2022); §3.6 is the pair of capture families of Emerton–Paškūnas §§3.3–3.4. Rests on the README summary and EP §§2–3.

## Not verifiable

- The tame clause of EP Proposition 3.19 rests on Bushnell–Henniart's paper on the essentially tame correspondence, which is not among the cached texts (see the question above).
- The description was read as supplied, which is cut inside "Notes for review"; what follows the cut was not read this round.
- The description's statements about other roadmap folders were not recomputed this round beyond the file counts; each folder has its own review.

## Source issues

- none

## For the human reviewers

- none
