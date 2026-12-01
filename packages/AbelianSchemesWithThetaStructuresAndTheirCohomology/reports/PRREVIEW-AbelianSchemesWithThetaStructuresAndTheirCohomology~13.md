# Review of AbelianSchemesWithThetaStructuresAndTheirCohomology (pull request #3298 at 11fa869)
Folder: `TauCetiRoadmap/ShortGRH/AbelianSchemesWithThetaStructuresAndTheirCohomology/`
**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `2ff7e36` (0 lines), so this round read the pull request's title and description against the head. Their statements about this roadmap hold: the counts (22 roadmaps, 122 comparison sections, 243 paragraphs *In standard terms*), the six bullets on Layer 10, and the paragraph on its suppliers, section by section. No finding, so this folder is accepted; one small correction (the description omits one section of this pull request that 10.12 cites) and one format note (carried over), neither blocking. For the humans: the scope of [ShortProof], as before.

## C01 — The description's list of the layers of this pull request that this roadmap cites omits GaloisRepresentationsOfUnitaryEigenforms §10.3

The description says, of this roadmap: "Its Conventions and its Layer 10 also cite the layers this pull request adds to CohomologyOfFunctorsOnTestRings (Layer 8; …) and CrystallineRepresentationsAndKisinModules (Layer 7; …)". A reader takes the list as complete, as the parallel sentences for the other roadmaps are. At this head 10.12 (b) also cites a section this pull request adds, GaloisRepresentationsOfUnitaryEigenforms §10.3 (The local conditions of 1.3 and the standard local conditions), for the convention on characteristic polynomials on one component (`README.md` line 2700); that roadmap's README on main has no §10.3.

The text that would be right adds one sentence after it: "Its 10.12 (b) also cites §10.3 of the layer this pull request adds to GaloisRepresentationsOfUnitaryEigenforms, a supplier already through §§1.1, 1.3, for the convention on characteristic polynomials; it is not on a *Needs:* line."

## N01 — Ragged line breaks remain in untouched passages: "integral lattice whose dual" alone on line 531, "this section give the / unitary data of" on lines 697–698, "is," alone on line 2225, and "`X_β` be the set of reflections" on line 2278

## Previous findings

The previous review, of `2ff7e36`, had no finding and no small correction; its format note is accounted for here.

- N01 — not repaired: the four ragged passages stand at lines 531, 697–698, 2225 and 2278 (N01 above).

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| 10.5 (a), (b), which the description's bullet cites ("maps onto the double-coset ring, compatibly with the actions on invariants") | `G = S₃`, `K = {1, s}`, `t` a 3-cycle; `a = [t] + [st]`, `a′ = [t] + [sts]` | `KtK = tK ⊔ stK` (4 elements); coset function of `a`: `tK + stK`, fixed by `s`; `h(a) = h(a′) = KtK`; on `v ∈ π^K`: `π(t)v + π(st)v` both sides; `a − a′ = [st] − [sts]` acts by `0` | holds; `h` onto, not injective, as (b) says | none |
| Description: "22 roadmaps", "122 sections in all", "243 in all" | the 25 folders of the family at this head | 22 READMEs have a layer "Comparison with the standard theory"; its sections sum to 122 (this roadmap: 12, 10.1–10.12); 243 lines begin `**In standard terms.**` | agrees | none |
| Description: the supplier paragraph for this roadmap | each named supplier, README at the merge base against the head, and each *Needs:* line of Layer 10 | five suppliers: 0 mentions at the base, sections at the head as listed; PELModuli at the base: Summary and "Relation to" remarks only; *Needs:* of 10.1, 10.2, 10.3, 10.4, 10.6, 10.10, 10.11 name the sections the description gives | agrees, except the omission of C01 | C01 |
| 10.12 (b) against GaloisRepresentationsOfUnitaryEigenforms §10.3 at this head (sibling README changed since `2ff7e36`) | title and convention of §10.3 | §10.3 keeps its number and title; lines 1793–1794: operators on the component at one embedding `L_0 → ℚ̄_ℓ`, dimension `n`; here dimension `m`, `f_w` components | agrees | none |

The rows of the previous reviews for the untouched statements stand as in the previous review, of `2ff7e36`.

- Change since the previous review: none in the folder; ten files of sibling roadmaps of the family and the family's index changed, all the pull request's own; nothing outside the family changed.
- Sibling changes read where this roadmap depends on them: the renaming to "`ℤ`-adically profinite" in GaloisRepresentationsOfUnitaryEigenforms touches no section this roadmap cites (§§1.1, 1.3, 10.3 keep number and subject); the one "profinite" of this README (line 2347, a profinite geometric fibre) is the standard sense. PadicComparisonForFunctorCohomology §§6.5, 7.6 are untouched.
- Seeded sample: no sampled section changed; 10.5 and 10.12 were read again (rows above). Source locators checked this round: 0 (no changed passage cites a source).
- Cross-roadmap citations resolved this round: 14 (the *Needs:* lines of Layer 10 against the description; GaloisRepresentationsOfUnitaryEigenforms §10.3 at this head and its absence on main).
- Pull request's text: title, opening paragraph, the bullets on this roadmap and its supplier paragraph read against the head and the change against the base (a revision: 0 headings removed, 13 added, 0 Lean declarations changed, which the text states as "gains a last layer"). The description is cut after the paragraph on AdelicUnitaryGroupsAndAlgebraicModularForms; what follows was not read.
- Dependency check: `depcheck: 42 roadmaps, 353 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` gives one warning, `declaration uses 'sorry'` at line 46; the file and the elaborated type of its one theorem are unchanged.
- Automatic checks: all passed in the worker's run.

Overlap check: read ProjectiveModelsAndPeriodBoundsOnShimuraVarieties, ArithmeticVolumesAndIntegralFormsOnUnitaryShimuraVarieties, GaloisRepresentationsOfUnitaryEigenforms; nothing shared: the convention for characteristic polynomials on a component is owned by GaloisRepresentationsOfUnitaryEigenforms §10.3 and cited by 10.12 (b); local data and jumps by its §1.3.

Source independence: changed passages only. The folder has no changed passage, so no passage was compared this round (0 passages, 0 sources); largest share [ShortProof], one closing line per route section, none in Layer 10; arrangement not compared again (no layer added, removed or reordered).

Research link: Layers 8–10 state, for a moduli-free construction, the Eichler–Shimura congruence relation and Galois representations in the cohomology of Kuga–Sato varieties over unitary Shimura varieties, the subject of Harris–Taylor (2001), and Layer 10 compares them with PEL moduli and étale cohomology. This rests on the README's Origins of 8.3 and 9.8.

## Not verifiable

- The description's statements about the 21 other folders were read only where they name this roadmap, and its text after the cut was not read.
- Mumford (1966) and Shimura (1971), as in the previous reviews: not read; no changed passage cites them.

## Source issues

- none

## For the human reviewers

- Scope: Layers 1–9 follow [ShortProof] (References), a Lean repository presenting a formal proof of GRH for Dirichlet L-functions, not a refereed publication. Layer 10 rests on published theory through the general roadmaps.
- Licence: the copy of [ShortProof] read in the earlier reviews carries an Apache 2.0 licence file at its root; whether that covers the declaration names and file paths that close every route section is for a human to read.
- Not tested: [ShortProof], the source with the largest share of locators, was read in earlier rounds only at the locators of 7.3 and 9.8; no passage changed this round, and none of its closing lines occurs in Layer 10.
