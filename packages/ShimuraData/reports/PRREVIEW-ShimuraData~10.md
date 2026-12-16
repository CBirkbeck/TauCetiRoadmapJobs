# Review of ShimuraData (pull request #4856 at 86a2d65)

**Verdict:** accepted

**Summary.** An incremental re-review of the 62 lines changed since `49e29ba`: the new route to `boundedNormHodgeClasses` in §3.19 with its *Needs:* line, list lines and reference entry, and the valuation suppliers of §§5.19–5.21. The previous review had no finding; its two small corrections are repaired, and the new route was read against Cattani–Deligne–Kaplan, p.3, and against each of the seven supplier sections it cites. No finding; one small correction on the new route (the passage back from the finite étale cover names no input) and two format notes carried over on untouched text, none blocking. Nothing is left for a human to decide beyond the final approval.

## C01 — §3.19: "It suffices to prove it after a finite étale cover of `S`" names no input for the way back from the cover to `S`

In the route added to §3.19 (line 700), the cover `S′→S` is made algebraic by ComplexComparisonPartII §C6.2, and the rest of the route produces a variety `Z′_K` finite over `S′`. To get `Z_K` over `S` an implementer must still descend: `S′^{(K)}→S^{(K)}` is a finite covering, and the identification of the two pullbacks of `Z′_K` to `S′×_S S′` (or the action of the group of a Galois cover on `Z′_K^an`) is an analytic isomorphism of finite, not étale, spaces over a base that is not proper, so neither §C6.2 (finite étale covers only) nor §C1.9 (proper schemes only) makes it algebraic. The source asserts the reduction in one clause (CDK, p.3, "Proof of 1.5 ⇒ 1.1") and gives no argument either. The reduction is true; the route would say how. Two options: (a) take the cover Galois with group `Γ`, note that the resolution of §5.5 is compatible with isomorphisms, so that `Γ` acts on a compactification `S̄′`, on the extended finite space and hence, by the full faithfulness in §C1.9, algebraically, and put `Z_K=Z′_K/Γ`; (b) drop the global cover and get the local statement at quasi-unipotent monodromy from the local power cover that ShimuraVarieties §3.5b.1 already provides, pushing the closed analytic subsets forward along that finite map. No stated result changes.

## N01 — Untouched text: "How to read the build" (line 21) places §§4.10–4.11 but not §3.19 or §§4.12–4.13

A clause such as "§4.12 follows §§4.7 and 4.10, and §4.13 follows §4.12" would complete the guide.

## N02 — Untouched text: in Scope and ownership (line 1572), "uniqueness (§4.12)" means ShimuraVarieties §4.12, and this README has a §4.12 of its own

Writing "ShimuraVarieties §4.12" there would prevent the misreading.

## Previous findings

The previous report (of `49e29ba`) had no finding (R); its small corrections and format notes, at this head:

- C01 (§3.19 names no route or supplier) — repaired: "Prove `boundedNormHodgeClasses` by the route of Cattani, Deligne and Kaplan (CDK, Theorem 1.5 and the proof that it implies Theorem 1.1, p.3)", with seven supplier sections in *Needs:*. One step is C01 above.
- C02 (§§5.19–5.21 cite LocalFieldsRamification Layer 0 for the valuation on an algebraic closure) — repaired: "LocalFieldsRamification, Conventions (the normalized valuation …); `TauCeti.absoluteRamificationIndex_eq_natCastValuation`; `spectralNorm`; `spectralNorm_unique_field_norm_ext`", in the three *Needs:* lines, the Layer 5 Dependencies and the contract.
- N01, N02 (untouched text) — not repaired: repeated above.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| §3.19 route: monodromy trivial mod `k≥3` and quasi-unipotent ⇒ unipotent | eigenvalue `ζ≠1` of order `n`, `(ζ−1)/k` an algebraic integer | `n` not a prime power: `ζ−1` a unit, impossible for `k>1`; `n=p^a`: `k^{φ(n)}` divides `N(ζ−1)=p`, so `n=2`, `k=2` | holds for `k≥3`; fails at `k=2` (`−1≡1`), as the text's bound says |
| §3.19 route: compactification with normal-crossings boundary | `S` dense in the reduced Nagata closure; §5.5 iso over `Reg ⊇ S`; §5.1 on ideal of complement | ideal nonzero at each generic point since `S` dense (unit ideal on a proper component); blowups iso off `V(J)`; total transform monomial in SNC divisors | hypotheses of §§G.2, 5.5, 5.1 met; `S` disconnected allowed |
| §3.19 route: algebraization over `S̄` | `S̄` smooth proper, not assumed projective | ComplexComparisonPartII §C1.9 has `properSchemeGagaEquivalence` for proper finite-type schemes, not only closed subschemes of `P^r` | cited section covers the use |
| §3.19 route: local statement | CDK Theorem 1.5, p.3 | source: weight 0, polarized, on `D*^r×D^m`, unipotent monodromy; finite disjoint sum of traces of closed analytic subspaces of `U` | as restated; unipotence hypothesis supplied by the cover |
| §3.19 route: reduction to a cover | `S′→S` finite étale, `Z′_K` finite over `S′` | descent datum lives over `S′×_S S′`, not proper, finite non-étale: outside §C6.2 and §C1.9 | true, input unnamed: C01 |
| §3.19 (seeded): Theorem 1.1, Corollary 1.3 | CDK p.2 | 1.1: `S^{(K)}` algebraic, finite over `S`; 1.3: locus where some determination of `u` is `(0,0)` is algebraic | supports `boundedNormHodgeClasses`, `orbitHodgeLocus` |
| §§5.19–5.21 contract: `v_K(ℓ)=e(K/ℚ_ℓ)` | `K=ℚ_ℓ`; `K=ℚ_3(√3)` | pin: `absoluteRamificationIndex K p = natCastValuation K p …`; values 1 and 2 | as stated; `v(ℓ)=1` iff absolutely unramified |
| §§5.19–5.21 contract: extension to `ℚ̄_ℓ` unique | `spectralNorm_unique_field_norm_ext` at the pin | hypotheses: `K` nontrivially normed, ultrametric, complete; `L/K` algebraic; any absolute value on `L` extending the norm equals `spectralNorm K L` | covers `F_v ⊂ F̄_v` with norm `ℓ^{−v}` |

The rows of the previous reviews for untouched statements stand as in the previous review, of `49e29ba`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.19 | ShimuraVarieties §§3.5b.1–3.5b.2 | yes, `main` | yes | §3.5b.1: unipotent after a finite power cover (quasi-unipotence), nilpotent-orbit factorization, Schmid's estimate, limiting mixed Hodge structures; §3.5b.2: Hodge norms on ordered sectors |
| §3.19 | ComplexComparisonPartII §C1.9 | yes, `main` | yes | proper coherent GAGA, proper schemes included |
| §3.19 | ComplexComparisonPartII §C6.2 | yes, `main` | yes | finite étale covers ↔ finite topological covers, any scheme locally of finite type; not the descent of C01 |
| §3.19 | ComplexComparisonPartII §C4.5, §C−1.1 | yes, `main` | yes | unchanged citations |
| §3.19 | EtaleCohomologyFoundations §G.2 | yes, `main` | yes | Nagata compactification over a qcqs base, dense form |
| §3.19 | ResolutionOfSingularitiesCharacteristicZero §5.5 | yes, `main` | yes | proper resolution of a reduced finite-type scheme, isomorphism over the regular locus |
| §3.19 | ResolutionOfSingularitiesCharacteristicZero §5.1 | yes, `main` | yes | principalization on a smooth scheme, isomorphism off the zero locus, SNC exceptional boundary |
| §3.19 | HodgeStructures, L1 | yes, `main` | yes | unchanged citation |
| §§5.19–5.21 | LocalFieldsRamification, Conventions | yes, `main` (under `Completed/`) | yes | `v_K` additive, 1 on a uniformizer; finite extensions with canonical `ValuativeExtension` |
| §5.19, §5.21 | AdelicAlgebraicGroups §4.3, §§1.3–1.4; ReductiveGroupsPartII §RG2.3; ReductiveGroups, Layer 1 | yes | yes | unchanged citations, as in the previous review |

- Source locators checked against the text: 4, in CDK (Theorem 1.1 and Corollary 1.3, printed p.2; Theorem 1.5 and the proof of 1.5 ⇒ 1.1, printed p.3; §2.2 and §3 for the nilpotent-orbit and `SL(2)^r` inputs). Of the seeded targets only §3.19 lies in the changed passages; the README flags no locator as unverified.
- Library declarations opened at the pins: `TauCeti.absoluteRamificationIndex_eq_natCastValuation` (TauCeti/NumberTheory/LocalField/AbsoluteRamificationIndex.lean), `spectralNorm` and `spectralNorm_unique_field_norm_ext` (Mathlib/Analysis/Normed/Unbundled/SpectralNorm.lean).
- Record: the change removes, renumbers or retitles nothing in the README; `Suggested.lean` is unchanged; `STATUS.md` and `PROGRESS.md` are the generated files of `main`.
- Cross-roadmap citations resolved: 10 rows above; EtaleCohomologyFoundations and ResolutionOfSingularitiesCharacteristicZero are new suppliers of this roadmap, both on `main`, and the description names them.
- Dependency check: `depcheck: 38 roadmaps, 153 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks on this head: all pass for the folder. Elaboration of `TauCetiRoadmap/ShimuraData/Suggested.lean` gives the single warning `declaration uses sorry` at 50:8.
- The pull request's text, read in full on the pull request's page: its sentence on ShimuraData ("§3.19 names the route of Cattani, Deligne and Kaplan … §§5.19–5.21 cite LocalFieldsRamification's Conventions and Mathlib's `spectralNorm` in place of its Layer 0") and its list of roadmaps cited for the first time agree with this head.
- Overlap check: read ShimuraVarieties, PerfectoidShimuraVarieties, ReductiveGroupsPartIII; nothing shared. No id of this roadmap is dropped or defined only by an open revision; the other open pull request that changes this roadmap merges cleanly with this one; the four ids added twice to suppliers are not cited by this README.
- Source independence: changed passages only; 2 passages compared with 1 source (CDK Theorem 1.5 and the proof of 1.5 ⇒ 1.1, p.3), none shared beyond the statement of Theorem 1.5 (longest run 4 words); largest share Milne, *Introduction to Shimura varieties*; contents not compared, since the diff adds, removes or reorders no layer.
- Research link: §4.12 states Deligne's Hodge-type liftings of abelian-type data (Deligne 1979, Proposition 2.3.10) in the form Kisin–Pappas (2018, Lemma 4.6.22) and Kisin–Pappas–Zhou (2026, §7.2) use, and §4.13 their Lemma 7.2.8; ShimuraVarietiesPartII uses both for integral models of abelian-type Shimura varieties at parahoric level. Rests on the README and the sources read.

## Not verifiable

- CDK §§2–4 (the proof of Theorem 1.5) were not read step by step: only that they rest on Schmid's nilpotent-orbit theorem and the `SL(2)^r`-orbit theorem of Cattani–Kaplan–Schmid, as the README says. Whether ShimuraVarieties §§3.5b.1–3.5b.2 contain every statement of that theory which CDK §3 recalls was not checked; the README does not claim it.

## Source issues

- **Gap** in CDK at the proof that Theorem 1.5 implies Theorem 1.1, p.3: the source says one may replace `S` by a finite étale covering, without argument; it should say how the finite variety over the covering descends to `S`; affects the proof.

## For the human reviewers

- none
