# Review of AdicSpacesPartII (pull request #4629 at 38587d1)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 747 changed lines since `72435ad`. The previous review's finding is repaired (the second Check of R0.23 now asks for mixed characteristic and adds the equal-characteristic control), and so are its three small corrections and two format notes. I checked every declaration named on the new *In Tau Ceti:* lines of R0.1a and R0.1b at the pin, that R0.1a and R0.1b keep their statements, that each `Lean:` line and the table of Lean sections agree with what `Suggested.lean` now declares, the elaboration, the dependency order and the description. No finding and no small correction; three format notes, none blocking; nothing is left for a human to decide.

## N01 — Two comments of `Suggested.lean` still point at examples the file no longer has

The section header of R0.16–R0.17 (lines 970–973) lists *etale-standing-class-control*, whose only Lean content was the dropped ring-level example, and the comment on R0.9 (line 363) says "the disc Checks of R0.16–R0.17 use this general inclusion", which are now README Checks only. Drop the label from the header, and say "the disc Checks of R0.16–R0.17 in the README".

## N02 — Scope and ownership names two declarations for R0.1b where three are meant

The sentence (README, lines 11073–11074) says Tau Ceti's `Ideal.isNoetherianRing_of_isAdicComplete` and `TauCeti.IsAdicRing.adicCompletion` prove R0.1b. The first is (i); the second gives the adic-ring structure of the completion along a finitely generated ideal and says nothing of noetherianity; the noetherian half of (ii) is `Ideal.isNoetherianRing_adicCompletion`, which R0.1b's own *In Tau Ceti:* line does name. Adding it to the sentence would match that line. Optionally, R0.1a's line could also name `TauCeti.IsAdicRing.quotient` for its quotient clause.

## N03 — Untouched text: two Tau Ceti names carry a `TauCeti.` prefix the pin does not have

README lines 385–386 and the second module docstring of `Suggested.lean` (lines 49–50) give `TauCeti.IsAdic.isTopologicallyNilpotent_iff_mem_radical` and `TauCeti.IsAdic.continuous_of_map_le_radical` as fully qualified names. At the pin both are declared in the root namespace `IsAdic` (`TauCeti/Topology/Algebra/Nonarchimedean/AdicTopology/Basic.lean`), as the new *In Tau Ceti:* line of R0.1a writes its `IsAdic.*` names. A separate pull request could drop the prefix.

## Verified sound

Previous review (at `ce4bb71`), finding by finding:

- R01 (Check 2 of R0.23, "when `O` has characteristic zero, `A` contains no field"): repaired. Lines 8212–8214 now read "When `O` has mixed characteristic, `A` contains no field … For `O = k⟦π⟧`, `A` contains `k`."
- C01 (consumer D10.7 not recorded): repaired, line 11048 "DiamondsAndVStacksPartII D10.7 uses R0.23 (*pseudoaffinoid-jacobson*)."
- C02 (no order against #6292): repaired in the description ("#6292 also changes AdicSpacesPartII … the second to merge is rebased on the other and keeps both lines").
- C03 (87 admitted `example`s): repaired; the file has 9 `example`s, each with a proof.
- N01 (commit-pinned links): repaired, lines 11304–11306 link `../<Roadmap>/README.md`; the three files exist at this head.
- N02 (`Classical.choose`, `letI` in the adic-ring block): moot, the block is dropped in favour of the pinned Tau Ceti declarations.

| statement | instances tried | values computed on each side | result |
|---|---|---|---|
| R0.23 Check 2, last two sentences | `O = ℤ_p`; `O = 𝔽_p⟦π⟧`; `O = ℚ⟦π⟧` | `ℤ_p`: `A → ℚ_p` char 0, `A/πA = 𝔽_p((t))` char `p`, no subfield; `𝔽_p⟦π⟧`: `𝔽_p ⊆ O → A`, `A ≠ 0`; `ℚ⟦π⟧`: not mixed, `k = ℚ ⊆ A` | true in all three |
| R0.1a *In Tau Ceti:* line, definition | `TauCeti.IsAdicRing` at the pin | field `exists_isAdic : ∃ I, I.FG ∧ IsAdic I ∧ IsAdicComplete I A`; README: finitely generated `I`, `IsAdic I`, `IsAdicComplete I A` | same object; names exist |
| R0.1a, ideals of definition | `IsAdic.isAdic_iff_isOpen_and_exists_pow_le`, `IsAdic.isAdicComplete`, `IsAdic.radical`, `IsAdic.le_radical` | `IsAdic J ↔ IsOpen J ∧ ∃ n, J^n ≤ I`; complete for every `J`; `radical` needs `I.radical.FG` (README: `A` noetherian); `I ≤ J.radical` | each covers the README clause |
| R0.1a, continuity | `IsAdic.continuous_iff_map_le_radical`, `…_forall_isTopologicallyNilpotent` | `Continuous f ↔ I.map f ≤ J.radical ↔ ∀ a ∈ I, f a` top. nilpotent, given a finitely generated ideal of definition of the source | covers the clause; no completeness needed |
| R0.1a Checks named on the line | `ℤ_[p]`; discrete ring; field; complete noetherian local | `TauCeti.IsAdicRing.padicInt` (ideal the maximal ideal `= (p)`), `.of_discreteTopology` (ideal `⊥`), `TauCeti.isAdicRing_iff_discreteTopology`, `.of_isAdicComplete_maximalIdeal` | all four exist with these statements |
| R0.1b (i) | `R = k[X₀, X₁, …]`, `I = 0`; `R = ℤ_p`, `I = (p)` | first: `R/I = R` not noetherian, hypothesis of `Ideal.isNoetherianRing_of_isAdicComplete` fails, `R` not noetherian; second: `R/I = 𝔽_p`, `R` noetherian | agrees with the README Check |
| R0.1b (ii) | `R = ℤ`, `I = (p)`; `I = ⊤` | `Ideal.isNoetherianRing_adicCompletion`: `ℤ_p` noetherian; `TauCeti.IsAdicRing.adicCompletion` needs only `I.FG`; `I = ⊤`: completion `0`, discrete, adic | covers (ii); library form is more general |
| *noetherian-adic-completion* *Needs:* (lines 653–655) | the two Tau Ceti names | `Ideal.isNoetherianRing_of_isAdicComplete`, `TauCeti.IsAdicRing.adicCompletion` exist; no other roadmap cites the dropped `TauCetiRoadmap.AdicSpacesPartII.*` names | true |
| R0.22 `Lean:` line | (i), (iii) of the statement | finiteness of `k(x)^∧` over `k(y)^∧`; `k(x)⁺^∧ = B_𝔫`; no backticked proposed names remain | matches the statement |
| `Lean:` lines and table of Lean sections | the 9 remaining `example`s | discrete standing class (206), indiscrete `ℤ` (253), chart injective (558), chart square (563), identity fin. pres. (650), separated (819), zero section (877), centre (896), pullback exists (1047) | each remaining claim of an `example` has one; no line names a dropped one |
| Sample: *constructible-topology-profinite*, `Lean:` line | `WithConstructibleTopology.t2Space_totallyDisconnectedSpace` | declared at line 1123: `T2Space ∧ TotallyDisconnectedSpace` under `[SpectralSpace X]`, as the README says | true; statement untouched |
| Sample: *restricted-power-series-smooth*, `Lean:` line | "README target" | no declaration of `Suggested.lean` states it | true; statement untouched |
| Description, AdicSpacesPartII paragraph | this head against the merge base | 96 − 9 = 87 admitted examples dropped; 5 declarations and one instance of R0.1a–R0.1b dropped; R0.23 added; 0 headings removed | true |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| R0.23 | AdicSpacesPartII R0.1, R0.9 (internal); Tau Ceti `TauCeti.Excellence.IsExcellentRing` | this head; the pin | yes | unchanged since the previous review but for Check 2 |
| R0.8 | AdicSpaces §5.1 | `Completed/AdicSpaces/README.md`, "5.1 Open and closed subspaces", on main and unchanged by this pull request | yes | §5.1 defines closed immersions affinoid-locally by quotient Huber pairs of a closed ideal with sheafy quotient; R0.8's `IsClosedImmersion` is that predicate. Only the `Lean:` sentence of R0.8 changed (the admitted examples are no longer named); the citation is as before |
| "From the analytic suppliers" (links only) | RigidAnalyticGeometry, PadicFunctionalAnalysis, RestrictedPowerSeries | all three READMEs at this head | link targets only changed | contracts untouched |
| DiamondsAndVStacksPartII D10.7 (consumer) | AdicSpacesPartII R0.23 | line 8178 | yes | recorded at line 11048 |

- Downstream use: DiamondsAndVStacksPartII D10.7's "the pseudoaffinoid chart is Jacobson with dense maximal-support points", 3 clauses: chart pseudoaffinoid → R0.23 definition and (i); Jacobson and density → R0.23 (iii); a point with maximal support → Tau Ceti `TauCeti.ValuationSpectrum.exists_mem_spa_supp_eq_of_isMaximal`.
- The record: no layer or heading removed or retitled; one heading added (R0.23). R0.1a and R0.1b keep their full statements and Checks; only their `Lean:` sentences changed and each gained an *In Tau Ceti:* line.
- Library: 17 declarations opened at the pin, in `TauCeti/RingTheory/AdicRing/Basic.lean`, `…/AdicRing/Padic.lean`, `…/AdicRing/Quotient.lean`, `TauCeti/RingTheory/AdicCompletion/Noetherian.lean` and `TauCeti/Topology/Algebra/Nonarchimedean/AdicTopology/Basic.lean`; all 17 names on the two *In Tau Ceti:* lines exist as written.
- Sources: none of the 15 sampled statements is changed; two have only their `Lean:` line changed (rows above). No source locator is added or changed since the previous review, which read LOU17 at each locator of R0.23.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with 69 `sorry` warnings and no other message. The change adds and restates no declaration, so no signature changed; the remaining `example`s are all proved.
- Dependency check: `depcheck: 36 roadmaps, 137 edges, 0 problem(s)`; no UPWARD or CYCLE line. The automatic checks all passed on this head.
- Overlaps: #6292 conflicts in this README at the end of References only, and the description states the order; #2772 and #5417 merge cleanly; no id cited here is dropped by an open pull request and none is dropped here. The four doubly added ids listed for this pull request lie in IgusaVarietiesAndTorsionConcentrationPartII and ReductiveGroups, not in this folder.
- Overlap check: read AdicSpacesPartIII, AdicEtaleGeometry, AdicSpacesPartIV, PerfectoidSpaces, DiamondsAndVStacks; nothing shared by the change (AdicSpacesPartIII cites Tau Ceti `TauCeti.IsAdicRing` directly, and SchemeAndStackFoundations §4.7's `Formal.AdicRing` is named in R0.1a as the same data, untouched).

Source independence: changed passages only; 3 changed passages (Check 2 of R0.23, the R0.22 `Lean:` sentence, the Scope sentence on R0.1b) compared with 1 source, LOU17 Example 4.4; none shared; largest share of the README's locators Huber96, not cited by the change; contents not compared, the change adding, removing and reordering no layer.

Research link: R0.23 states Lourenço's 2017 results on pseudoaffinoid algebras (the pseudorigid spaces of Johansson–Newton), used by DiamondsAndVStacksPartII D10.7; the roadmap otherwise builds Huber's foundations of adic spaces (1994, 1996). Rests on the README's overview and its reference [LOU17].

## Not verifiable

- Huber96 (a book, not readable legally here): the locators of the sampled statements were not reread; those statements are untouched by the change.
- The description was read from the pull request's live body, whose head had moved past `38587d1` when it was read; the paragraph on AdicSpacesPartII describes this head.

## Source issues

- none

## For the human reviewers

- none
