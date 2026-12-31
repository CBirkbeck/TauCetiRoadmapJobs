# Review of PadicFamilies (pull request #10603 at fa9c406)
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of 0 changed lines in the folder since `2673cfe`, whose purpose is the pull request's title and description. Each sentence of the description was read against this head and against the change from the merge base `22d6af4`; none is contradicted and no change is left unstated. The sibling folder's change since `2673cfe` (the idele `p_p` defined in OrdinaryAutomorphicFormsAndModularityLifting §1.2 and a completed Needs line in its §1.5) agrees with the conventions of §5.2 here. There is one small correction, carried from the previous review and concerning untouched text of another roadmap; no format notes; nothing further for a human to decide beyond final approval.

## C01 — Untouched text: ClassicalSerreModularity §I.1 still forms both ordinary towers under plain traces

The ordinary-control paragraph of `TauCetiRoadmap/ClassicalSerreModularity/README.md` (line 307) defines `M_∞(U)` as the inverse limit “under trace” and adds that “the adjoint-action version has the same assertions”. With the conventions of §5.5 here, the plain traces on the images of `e` scale by `p^{d(b−a)}`, so that inverse limit is zero: for fixed `a` its coordinate lies in every `p^{dn}·eH⁰(X(U_a), 𝒪)`. The sentence should distinguish the two projectors and use the twisted traces of §5.5 for the adjoint tower. The description already says this is brought in line in a separate pull request once this one is on main; that is the right place, and no edit is asked of this pull request.

## Previous findings

- C01 (of the review of `2673cfe`) — not repaired: ClassicalSerreModularity §I.1, line 307, still reads “the inverse limit, under trace, of the ordinary integral function modules … the adjoint-action version has the same assertions”. Written again as C01 above; nonblocking, untouched text.

The review of `2673cfe` had no finding (R-numbered) open.

## Verified sound

Here `g = diag(1, p)`, `n_c(j) = (1 0; p^c j 1)`, at one place with `F_v = ℚ_p` unless said otherwise.

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §5.2 `T₀(p)` element and index, as now cited by OrdinaryAutomorphicFormsAndModularityLifting §1.2 (`p_p` = rational `p` at each `v ∣ p`) | `p=3`, `a=1`; ramified `e_v=2, f_v=1` | `g⁻¹(α β; γ δ)g = (α, pβ; γ/p, δ)`, in `U_a` iff `γ ≡ 0 mod p^{a+1}`: index 3 = number of §5.2 representatives; ramified: `#(𝒪_v/3) = 9` on both sides | Sibling's `N` equals §5.2's `#(𝒪_F/p𝒪_F)` | none |
| §5.2 Check on pulled-back forms, as restated in the sibling's §1.5 | `p=3`, `a=1`, `b=2`, `j=2` | `g⁻¹n_2(2)g = (1 0; 6 1) = n_1(2) ∈ U_1`; both texts give `N·f(xg)` | Agree | none |
| Description: failure of normality | `p=3`, `a=1`, `b=2`; general `a` | `k u k⁻¹ = (1−p^a, 1; −p^{2a}, 1+p^a)` = `(−2, 1; −9, 4)`; diagonal `−2 ≢ 1 mod 9` | Not in `U_b`; description's matrix is right | none |
| Description: §5.5 trace factor | `d=2`, `p=3`, `b−a = 0, 1, 2` | `[U_a : U_a ∩ U⁰_b] = 1, 9, 81 = p^{d(b−a)}` | Matches §5.5 at this head | none |

The rows for the untouched statements of the folder stand as in the previous review, of `2673cfe`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.2 | GL2AutomorphicRepresentationsAndTransfer §R17.3.8b | yes, line 1734 | yes | unchanged since `2673cfe`; heading re-resolved on main and at this head |
| 5.2 | HilbertModularVarietiesAndShimuraCurves §R18.5.16b | yes, line 2348 | yes | as above |
| 5.2 | HilbertModularVarietiesAndShimuraCurves §R18.5.16a | yes, line 2312 | yes | as above |
| 5.2 | HilbertModularVarietiesAndShimuraCurves §R18.3.1 | yes, line 2774 | yes | as above |
| 5.2 | HilbertModularVarietiesAndShimuraCurves §R18.3.6 | yes, line 2874 | yes | as above |
| 5.5 | GL2AutomorphicRepresentationsAndTransfer §R17.3.8b | yes, line 1734 | yes | as above |
| 5.5 | HilbertModularVarietiesAndShimuraCurves §R18.5.16b | yes, line 2348 | yes | as above |
| 5.5 | HilbertModularVarietiesAndShimuraCurves §R18.3.5 | yes, line 2862 | yes | as above |
| 5.5 | HilbertModularVarietiesAndShimuraCurves §R18.3.4 | yes, line 2850 | yes | as above |

- Description against the head: 22 claims checked (the three defects named, the changes to §§1.2 and 1.5 of the sibling and §§5.2 and 5.5 here, `README.md` only in both folders, both `Suggested.lean` untouched, four fingerprints all `strengthened` in the one record file, the deferred ClassicalSerreModularity sentence); 0 contradicted, 0 changes unstated. The title names §§1.5 and 5.2; the description names all four sections.
- Sibling change since `2673cfe`: 3 changed lines in OrdinaryAutomorphicFormsAndModularityLifting (`p_p` defined in §1.2, used in §1.5; §1.5 Needs gains §1.2 and PadicFamilies §§5.2–5.3). Both cited sections exist here and state the action formula, the level-free representatives and the transition maps that §1.5 uses; PadicFamilies names that roadmap only as a consumer (line 2962), so no cycle.
- Library: `levelTrace_adjointAlgEquiv_heckeTransition` is absent from the pinned Tau Ceti and from both READMEs, as the description says.
- Fingerprints: 4 transitions (PadicFamilies 5.2, 5.5; the sibling's 1.2, 1.5), 4 recorded and read as `strengthened`, 0 unclassified.
- Record: merge base `22d6af4`; 0 headings and 0 Lean declarations removed or added; 8 layers kept; `core = true` present.
- Checks: every automatic check passed at this head, the targeted build and the supplier-gap check included. Fresh dependency output: `depcheck: 163 roadmaps, 1139 edges, 0 problem(s)`. Fresh section output: `sections: 0 finding(s) against 22d6af4d4e29 (CYCLE, UNRESOLVED and HELD block)`. Direct elaboration of `Suggested.lean`: three `sorry` warnings, nothing else.
- Seeded sample: no seeded target lies in a changed passage (the folder did not change).
- Filed text: none found.

Overlap check: read ModularSymbolsPadicLFunctions, AutomorphicGaloisRepresentations and OrdinaryAutomorphicFormsAndModularityLifting as in the previous review; nothing shared has changed owner: single-weight symbols belong to ModularSymbolsPadicLFunctions, classical Galois comparisons to AutomorphicGaloisRepresentations, the ordinary quaternionic towers to PadicFamilies, the pairing and trace refinements to OrdinaryAutomorphicFormsAndModularityLifting. No cited id is dropped by an open pull request; the other open revision of shared folders does not touch §§5.2 or 5.5, and the description states that whichever merges second is rebased.

Source independence: changed passages only; the folder has no changed passage since `2673cfe`, so 0 new passages compared; the previous review's comparison (6 passages with 1 source, SW pp. 28–35, none shared) stands. No layer added, removed or reordered, so the arrangement is not compared again.

Research link: Layer 5 develops the nearly ordinary quaternionic towers behind Hida's freeness theorem and Skinner–Wiles' residually reducible modularity argument (1999). The README names this application, and SW §3.2, Proposition 3.3 and Corollary 3.4, supplies the freeness-to-Hecke-finiteness connection.

Scope: mainstream mathematics — the change corrects two sections and adds no section, target or source; Layer 5 rests on Skinner–Wiles, Publ. Math. IHÉS 89 (1999) 5–126 (venue read from the Numdam scan's title page) and Hida 1989; no cited work is by the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The description's computer checks (the listed triples `(p, a, b)`) are the author's own runs; they were not rerun. The identities they test were recomputed by hand at `(3, 1, 2)` in the table above and in the previous review.
- The description's account of where the error reports came from (a library commit and four board entries) was not opened; it bears on no statement of the roadmap.

## Source issues

- **Error** in SW at §3.2, p. 35: the source says the level trace is compatible with both the Hecke action and its adjoint; it should be restricted to the adjoint at `p`, since on all of `H⁰` the trace does not commute with `T₀(p)` when the ordinary part is nonzero at perfect-pairing levels; affects a stated result.

## For the human reviewers

- none
