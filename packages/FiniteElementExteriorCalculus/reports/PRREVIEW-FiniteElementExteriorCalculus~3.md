# Review of FiniteElementExteriorCalculus (pull request #10629 at fd6e478)
**Verdict:** accepted

**Summary.** Accepted: the 26 changed lines since `d3aa788` are three passages of the README (the dimension-one paragraph of §6.4 and two entries of the References), each is true at this head, and no finding is open. The earlier small correction on the later Tau Ceti revision is repaired; the one on `exists_realizations` is not and is carried. There is one small correction and one format note, none blocking. The two facts left for the human reviewers in the previous review still stand.

## C01 — `exists_realizations` holds for every set `Ω`, so it does not test §3.2.

Unchanged since the previous review. In `TauCetiRoadmap/FiniteElementExteriorCalculus/Suggested.lean`, line 315, the theorem asks only for submodules `G k` whose members are the pairs satisfying `weakPair`, and for each mesh submodules `S k` whose members satisfy the condition of `realizesSpace`. Both conditions are closed under addition and scalar multiplication for any `Ω`, so the submodules exist without `hopen`, `hlip` or `[NeZero n]`, and the content of §3.2 (a broken polynomial field has a weak derivative exactly when it assembles; finite dimension; closedness) is not in the statement.

If it is kept as a well-definedness statement for the carriers the later theorems use, say so in its docstring and drop the unused hypotheses; or state one consequence of §3.2 on these carriers, for example that each `S k` is finite dimensional.

## N01 — The "Lean interfaces" entry of the References still describes Mathlib on one day.

`TauCetiRoadmap/FiniteElementExteriorCalculus/README.md`, lines 951–954: the three numbers are gone from the text and the links now name what each change contains (verified: all three are open, and contain `alternatizeUncurryFin_zero`/`_neg`, `extDerivWithin_zero`/`_neg`, and `Manifold.DifferentialForm` with a manifold exterior derivative). "The proposed Mathlib interfaces" and links to open pull requests will read as stale once they land or close; "Mathlib's interfaces for …" with the declaration names alone would not.

## Previous findings

- C01 (later Tau Ceti revision written as usable now) — repaired: "The links below point to Tau Ceti revision `38ecd6e11b53`. Some of these implementations postdate the revision pinned by this repository"; §6.4 now says "The interval pair at Tau Ceti revision `38ecd6e11b53` is an example".
- C02 (`exists_realizations` is unconditional) — not repaired: `Suggested.lean` is unchanged; written again as C01.
- N01 (three Mathlib pull requests cited by number) — partly repaired: "Follow the proposed Mathlib interfaces for zero and negation of alternating maps, `extDerivWithin_zero` and `extDerivWithin_neg` and `Manifold.DifferentialForm`", still as links to open pull requests; N01 above.

The previous review had no finding (R-numbered) open.

## Verified sound

| Statement | Instances tried | Left side / construction | Right side / comparison | Result | Change |
| --- | --- | --- | --- | --- | --- |
| §6.4, dimension one: "any such pair gives the whole cochain projection with the same bound" | n = 1, sequence `P_(k+1)^0 → P_k^1`; degrees 0, 1 and ≥ 2 | flux projection J onto continuous `P_(k+1)`, pressure projection J^b onto broken `P_k`, norms ≤ C, `(Ju)′ = J^b u′` | cochain projection: π⁰ = J, π¹ = J^b, π^k = 0 for k ≥ 2; dπ⁰ = π¹d; bound max(C, C) = C | agree | none |
| §6.4: "The interval pair at Tau Ceti revision `38ecd6e11b53` is an example" | `SimplicialMesh.exists_boundedCommutingProjection_div_one` read at that revision | one C for all meshes with cell diameters of touching cells within ratio τ; J, J^b projections onto `rtFamiliesL2 k`, `brokenPolyLp 2 k`, norms ≤ C | weak divergence pair (u, g) ↦ (Ju, J^b g) in the discrete divergence graph: the commuting pair under the adjacent-length bound | agree | none |
| References: "Some of these implementations postdate the revision pinned" | pinned Tau Ceti `f98bd9c3` against `38ecd6e1` | `RaviartThomas/Interval.lean` present at `38ecd6e1` | `exists_boundedCommutingProjection_div_one`, `W1p.equivWpForm` absent from the pinned sources | agree | none |
| References: "`Suggested.lean` uses no declarations that require the newer revision" | elaboration at the pins | seven `TauCeti.*` imports, all resolved at `f98bd9c3` | eight `sorry` warnings, no error | agree | none |
| `exists_realizations` | arbitrary Ω | carriers closed under + and · | no use of openness or the Lipschitz hypothesis | unconditional | C01 |

The rows for the untouched statements stand as in the previous review, of `d3aa788`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 6.4 | MixedAndNonconformingFiniteElements §6.2 | yes, on main | yes | cited in prose (not on the *Needs* line) for the projection property recovered for `n ≥ 2`; the citing sentence is unchanged |

- The diff: 13 lines added and 13 removed in `README.md`; no section, target, source, layer or Lean statement added, removed or renumbered. The *Needs* line of §6.4 is unchanged.
- Seeded sample: of the 15 sampled sections only §6.4 is touched; the changed sentences carry no source locator, and the section's locators (AFW06 Lemmas 5.4–5.5, Theorem 5.6; AFW10 Theorem 5.9; EG Lemma 6.1) are unchanged from the previous review, which read them.
- Library and outside declarations opened: 1 Tau Ceti declaration at the linked revision (`TauCeti/NumericalAnalysis/FiniteElement/RaviartThomas/Interval.lean`); the three linked Mathlib changes, by their added declarations.
- Lean: `Suggested.lean` is byte-identical to `d3aa788` and elaborates at the pins with eight `sorry` warnings and nothing else.
- Automatic checks: the dependency check and the section check pass (outputs below); no supplier gap; no unit of this folder changes fingerprint; `metadata.toml` has `topic = "math.NA"` and `core = true`; outside the three roadmap folders and the fingerprint record the pull request changes nothing.
- Pull request text: title and description agree with this head (the later revision under References, the dimension-one paragraph, the two supplier sections, eight `sorry` warnings, Lean files unchanged by the last commit); no correction.
- Filed text: none found.

Dependency check: `depcheck: 165 roadmaps, 1140 edges, 0 problem(s)`.

Section check: `sections: 0 finding(s) against ece7efb6978e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.

Overlap check: read MixedAndNonconformingFiniteElements, GalerkinMethodsAndLagrangeFiniteElements, EigenvalueApproximationAndAdaptiveFiniteElements and SobolevDifferentialForms as in the previous review; the change adds no object, so ownership is as stated there: the first owns the vector elements and the standalone divergence projection, the second meshes and scalar interpolation, the third the gap, the fourth weak forms and Hilbert complexes; this roadmap owns the form families, their assembly, the Whitney comparison and the simultaneous projections. Nothing newly shared.

Source independence: changed passages only; 3 passages compared with 3 sources (AFW10, AFW06, EG), none shared (they are the roadmap's own commentary on library revisions); largest share AFW10, 22 of 50 source mentions in the layers; no layer added, removed or reordered, so the contents comparison with AFW10 stands: independent.

Research link: the headline targets are the stability, quasi-optimality and cohomology results of Arnold–Falk–Winther (2006, Theorems 5.6, 7.4; 2010, Theorems 3.4, 3.9, 5.9, §5.6), read in the sources; Christiansen–Winther (2008) and Arnold–Guzmán (2021) continue the bounded-projection line, by the README.

Scope: mainstream mathematics — numerical analysis; AFW06, Acta Numerica 15 (2006), verified from its title page, and AFW10, Bulletin of the AMS 47 (2010), by its AMS DOI, carry the headline targets; no cited author matches the pull request's author; the lowest layer rests on pinned covectors, polynomials and meshes.

## Filed text

Filed text: none found.

## Not verifiable

- Nothing new. As in the previous review: CW §§3–5 and Corollary 5.3, Arnold (SIAM 2018) Theorems 5.3–5.4 and Dupont's lecture notes are not openly readable and were not read; the sentences citing them are unchanged.

Automatic checks set aside as false positives: the warning that `whitney` is defined by choice; `exists_whitney` fixes every value of the chosen form by an explicit formula, so the choice selects a uniquely determined element, and a direct definition would need a sorried membership proof inside a definition.

## Source issues

- none

## For the human reviewers

- The README links Tau Ceti at revision `38ecd6e1`, later than the pinned `f98bd9c3`, and now says so; there the library already has declarations for parts of §§5.1–5.2 and 6.4 (`TauCeti/NumericalAnalysis/Galerkin/Mixed/HodgeLaplacian.lean`, `.../RaviartThomas/Interval.lean`). At the pin they are absent.
- The Check of §6.4 (verified in the previous review) shows that no uniformly bounded commuting pair exists on graded interval meshes; MixedAndNonconformingFiniteElements §6.2 on main states such a pair for shape-regular families in every dimension, its own Check using `d = 1`.
