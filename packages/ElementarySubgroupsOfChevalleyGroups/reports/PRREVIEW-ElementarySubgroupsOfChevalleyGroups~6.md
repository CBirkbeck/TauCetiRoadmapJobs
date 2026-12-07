# Review of ElementarySubgroupsOfChevalleyGroups (pull request #3795 at eef0f5e)

**Verdict:** accepted

**Summary.** Accepted. The rewritten 2.5 repairs both small corrections of the previous review: it is now stated as a remark with no target, and its sentence on general root systems says only what ChevalleyGroups §3.6 proves over a field. The title and description were read against this head and nothing in them is contradicted. There are no findings and no small corrections; three format notes of the previous review stand, none blocking. The two unread sources and the licence question remain with the human reviewers.

## N01 — Two phrases and three links describe the state of Mathlib rather than the mathematics

"when that proposal lands" (Convention 7, line 128, and the module docstring of `Suggested.lean`, line 27) and the three mathlib4 pull-request links in the supplier contracts (lines 1331–1335) go stale when those pull requests merge or close. Naming the declarations and saying that the roadmap builds them in that shape would not.

## N02 — The disjunct `t = .C 2` in the B₂/G₂ hypotheses never holds for a valid type

Tau Ceti's `TauCeti.DynkinType.Valid` asks 3 ≤ n for type C, so in `commutator_scElementary_self`, `scSandwich_classification` and `scNormalized_of_le_fullCongruence` the case `t = .C 2` is excluded by the validity hypothesis. It is harmless; dropping it, or a word in the docstring, would spare a reader the check.

## N03 — The jet bullet of 5.3 leaves its stability hypothesis implicit

"The same for a subgroup Γ ⊆ G(R[u]/(uᴺ)), with τ acting on the root subgroups by the same formula" (line 944) does not say what Γ is assumed stable under. The general bullet could state the analogue of the SL₂ jet form below it: `x_α(f) ∈ Γ` implies `x_α(c_α u^(ht α) f) ∈ Γ` for the simple roots α. The remark 2.5 keeps a `*Needs:*` line although it states no target; that is harmless and could stay or go.

## Previous findings

The previous review, of `9601024`, had no finding (no R-numbered remark). Its small corrections and format notes, at this head:

- C01 — repaired: "Over a field k, ChevalleyGroups §3.6 presents E(k) of G_sc(t) … the Steinberg group of a general root system over a ring is outside this roadmap."
- C02 — repaired: "This subsection is a remark and states no target. AlgebraicKTheory 5.1 states that the map Stₙ(R) → Eₙ(R) is surjective"; the target bullet is gone.
- C03 — repaired: the description now reads "elementary generation over local rings, with the determinant quotient it gives, is available to HomologicalStabilityOfGeneralLinearGroups".
- N01 — not repaired: "when that proposal lands" and the three links are unchanged (N01 above).
- N02 — not repaired: `t = .C 2` is still in the three hypotheses (N02 above).
- N03 — not repaired: the jet bullet of 5.3 is unchanged (N03 above).

## Verified sound

| Statement | Instances tried | Values computed (README side / check side) | Result | Change |
|---|---|---|---|---|
| 2.5 remark, type A: Stₙ(R) onto SLₙ(R) with kernel K₂(n, R) when Eₙ(R) = SLₙ(R), n ≥ 3 | R = 0; R = 𝔽₂, n = 3; n = 2 | zero ring: both groups trivial; 𝔽₂: image E₃ = SL₃(𝔽₂) of order 168, quotient by kernel is first isomorphism theorem; n = 2 excluded, no relation ⁅xᵢⱼ, xⱼₖ⁆ exists | holds; AlgebraicKTheory 5.1 bullet "Stₙ(R) … onto Eₙ(R)" | none |
| 2.5 remark, general type over a field: ChevalleyGroups §3.6 | A₁; rank ≥ 2; k = 𝔽₂ | §3.6 states additivity, commutator formula for α ≠ −β, h_α(st) = h_α(s)h_α(t), and in rank one the n_α conjugation relation; 𝔽₂: kˣ = 1, multiplicativity empty | matches "Steinberg's relations together with the multiplicativity of h_α" for every type | none |
| 2.5 remark, boundary: K2SymbolsBrauer 2.3 and Layer 13 | n ≥ 3 | 2.3: finite-rank kernel central if stabilization on it is injective; Layer 13: Dennis–Stein presentation, K₂(n, A) for local and semilocal A | cited as stated there | none |

The rows for the statements the diff does not touch stand as in the previous review, of `9601024`.

- Changed passage: one subsection (2.5), 19 lines, README only; `Suggested.lean` unchanged, and it names nothing of 2.5. No other passage of the README calls 2.5 a target: the Layer 2 dependencies, the scope paragraph and the K2SymbolsBrauer contract ("cited in 2.5 for the boundary only") agree with the remark.
- Cross-roadmap citations of the changed passage resolved on main: 5 (AlgebraicKTheory 5.1 and 5.2, ChevalleyGroups §3.6, K2SymbolsBrauer 2.3 and Layer 13). A search of the roadmaps for a Steinberg group of a general root system over a ring was not repeated; the head no longer asserts one.
- Source locators: the changed passage carries none. Seeded sample: only 2.5 falls in the change; its support is the three supplier sections above. WeibelKbookIII lines 1840 and 2017 (Definition 5.1 for n ≥ 3; the kernel named K₂(n, R)) agree with the notation.
- Pull request text: title (adds a roadmap) and description read against the head, sentence by sentence: the six headline groups, the hypotheses of the isotropic and split theorems, the two downstream consumers (README, Downstream consumers) and the Mathlib proposal of Convention 7 all match. Its list of roadmaps built on omits three the README cites for comparison or boundary only (SchemeKTheoryOperations §3.6, ClassicalArithmeticCompletion §7.27, K2SymbolsBrauer), all on main; not raised.
- Dependency check: `depcheck: 48 roadmaps, 211 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. `lake env lean` on `Suggested.lean`: 32 `sorry` warnings and nothing else. No change outside the roadmap folder.

Overlap check: read AlgebraicKTheory, ChevalleyGroups and K2SymbolsBrauer (on main; no open roadmap is close in results or headings); Stₙ(R), K₂ and its symbols: AlgebraicKTheory Layer 5, cited; the presentation of E(k) over a field: ChevalleyGroups §3.6, cited; finite-rank centrality and Dennis–Stein: K2SymbolsBrauer, cited; 2.5 now owns nothing. The other shared objects are as in the previous review.

Source independence: changed passages only; 1 passage (2.5) compared with 1 source (WeibelKbookIII §5) and with the three cited roadmap sections, no run of words shared beyond the notation; the arrangement was not compared again (no layer added, removed or reordered); largest share Vaserstein 1986, 10 of 69 locators, whose text could not be read in the previous round.

Research link: Layers 1, 2 and 6 state the normal-subgroup theory of Chevalley groups over rings of Abe–Suzuki (1976) and Vaserstein (1986); 0.6, 3.3, 6.1 and 6.2 state its extension to isotropic reductive groups by Petrov–Stavrova (2009), Stavrova (2014) and Stavrova–Stepanov (arXiv 2018). Rests on the README's references and the sources read.

## Not verifiable

- Nothing in the changed passage. For the untouched text the previous review's list stands: Vaserstein 1986 and Abe–Suzuki 1976 gave no readable copy in that round; Taddei 1986, Suslin 1977, Vaserstein 1981, Wilson 1972, Klingenberg 1961 and Mostow 1956 are paywalled; SGA 3 Exp. XXVI, Petrov–Stavrova and the others were read only as restated in Stavrova–Stepanov §4 and Stavrova 2014 §1.

## Source issues

- none

## For the human reviewers

- Licence: `elementary` and `elementary_eq_top_of_isLocalRing` in `TauCetiRoadmap/ElementarySubgroupsOfChevalleyGroups/Suggested.lean` carry the names of declarations in the open pull request 44314 of leanprover-community/mathlib4, which README Convention 7 says it follows. The pull request's files were not compared.
- Not tested: Vaserstein 1986 has the largest share of the README's locators (10 of 69). Its text could not be read in the previous round or this one, so wording and arrangement were last compared with it two reviews ago.
