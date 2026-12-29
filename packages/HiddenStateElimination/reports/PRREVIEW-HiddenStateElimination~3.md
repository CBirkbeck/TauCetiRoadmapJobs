# Review of HiddenStateElimination (pull request #5418 at 9a7e1b0)

**Verdict:** accepted

**Summary.** Accepted: no blocking finding remains in this incremental review of an unchanged folder. The revised description fixes the earlier claims about completed proofs, but still promises a CSLib reference absent from the README. There are five small corrections (four carried forward) and three carried format notes, none blocking. Source-access and provenance limitations remain for human review.

## C01 — The description promises a CSLib reference that the README does not contain

A reader cannot find the promised related work. The description ends, “The README gives the exact hypotheses and links related Tau Ceti, Mathlib, and CSLib work.” `TauCetiRoadmap/HiddenStateElimination/README.md`, including its ownership, supplier and reference sections at lines 215–258, contains no CSLib reference. Replace that sentence with: “The README states the exact hypotheses and cites related Tau Ceti and Mathlib APIs and roadmap suppliers.”

## C02 — The continuous elimination route omits the existing variation-of-constants theorem

The route in `TauCetiRoadmap/HiddenStateElimination/README.md` §2.1, lines 94–109, leaves an implementer unaware of a reusable proof. At the pin, `TauCeti.eq_propagator_apply_add_integral` in `TauCeti/Analysis/ODE/VariationOfConstants.lean`, line 198, supplies the integral-solution formula, and `TauCeti.propagator_const` in `TauCeti/Analysis/ODE/Propagator.lean`, line 394, identifies its constant-coefficient propagator with the exponential. Taking the coefficient d and forcing cx gives the hidden formula after converting its derivative hypothesis to the integral equation. Cite these two declarations in the route and contracts; the derivative-form target can stay. This carries previous C02.

## C03 — The continuity sentence conflates the two continuous statements

The sentence “Continuity of x follows from its differentiability and is not assumed” in `TauCetiRoadmap/HiddenStateElimination/README.md`, line 94, does not distinguish the signatures it introduces. In `Suggested.lean`, line 130, `hidden_continuous_elimination` explicitly assumes `Continuous x`; the visible equation at line 138 assumes the two differential equations instead. Write: “The hidden formula needs only continuous x; in the visible equation continuity follows from differentiability.” This carries previous C03.

## C04 — Only the interpretation of the decomposition needs the environment marginal

The condition on ρ_E in `TauCetiRoadmap/HiddenStateElimination/README.md`, line 181, obscures the more general identity already stated in `Suggested.lean`, line 230. For any ρ_E, the two terms sum to ρ₀ − ρ_W ⊗ τ when ρ_W = Rρ₀. State the identity for arbitrary ρ_E, then explain that the first term is the initial correlation when ρ_E is the actual environment marginal. This carries previous C04.

## C05 — The algebraic transformed equation is a one-tactic sanity check

`transformed_visible_equation` in `TauCetiRoadmap/HiddenStateElimination/Suggested.lean`, line 112, asks for no additional theory: on a copy, `simp [← hx, ← hy, ← LinearMap.comp_apply k d, hk]` proves it. Mark its docstring as a sanity check for the Schur-complement shape, or retain the identity as prose in README §2.2. This carries previous C05.

## N01 — Three wording slips remain

In `TauCetiRoadmap/HiddenStateElimination/README.md`, join “over any ring” to the preceding sentence at lines 113–114; “continuous prototype” at line 21 and “proposed roadmap” at line 47 would read timelessly as “continuous formula” and “roadmap”. This carries previous N01.

## N02 — The second orientation Check would benefit from computed values

In `TauCetiRoadmap/HiddenStateElimination/README.md`, line 106, the d = −1 Check supplies no values: with the same initial data, x′(0) = 0, x″(0) = −1, x‴(0) = 1; the reversed kernel gives x‴(0) = −1. These values would make the Check usable. This carries previous N02.

## N03 — The names and supplier list still omit pointers present elsewhere

In `TauCetiRoadmap/HiddenStateElimination/README.md`, name `traceEnv`, `attachRef`, `irrelevantProj`, `liouvillian` and `realCLM` beside their mathematical notation; the module docstring promises this correspondence. The Check at line 151 would read mathematically as Tr_E(σ ⊗ τ) = (Tr τ)σ = σ, and the supplier list at line 238 would include ArithmeticDirichletSeriesPartII §0.1a, already cited at line 143. This carries previous N03.

## Previous findings

- R01 — repaired: README §3.1 specifies the four generator blocks, matrix norms, arbitrary complex H, the continuous density equation and the fixed-linear-update discrete equation; both equations have Lean targets.
- R02 — repaired: README §2.2 and `transformed_trajectory_equation` require complex Banach spaces, bounded blocks and Re z > ‖G‖; the derivative-transform supplier is named.
- R03 — repaired: §3.1 retains Breuer–Petruccione §9.1.1, equations (9.4)–(9.9), and §9.1.2; other sections give their derivations. Exact source text remains unverified, as before.
- R04 — repaired: `Suggested.lean` retains twelve admitted theorems and eight definitions with bodies, including the trajectory and density equations.
- Previous C01 — repaired: the description now gives the correct declaration counts, admission status, hash and transformed-trajectory claim; it describes the scalar control as README content.
- Previous C02–C05 and N01–N03 — not repaired: the folder has no changed lines; they remain the nonblocking remarks above.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| §2.2 scalar control cited by the revised description | d = 1, b = c = 1; z = 1/2 and 3 | z=1/2: resolvent −2, truncated integral 2(exp(T/2)−1) → ∞; z=3: integral = resolvent = 1/2 | negative and positive controls agree | none |
| §2.1 hidden formula, C02–C03 | c=2, d=0, x(s)=s, y(0)=3, t=2 | y(2)=7; 3 + ∫₀² 2s ds = 7 | holds | cite existing route; distinguish hypotheses |
| §2.1 orientation, N02 | a=0, b=1, c=d=−1, x(0)=2, y(0)=3 | x′=3, x″=−5, x‴=2 at zero; correct kernel gives 2, reversed kernel gives −2 | detects reversal | supply values |
| §2.2 algebraic target, C05 | a=5, b=2, c=3, d=4, k=1/4, x=2, y=3, x₀=4, y₀=6 | (5−2·(1/4)·3)·2=7; 4+2·(1/4)·6=7 | holds; tactic succeeds | label sanity check |
| §3.1 decomposition, C04 | one-dimensional matrices, ρ=2, ρ_E=7, τ=1 | Qρ=2−2=0; (2−14)+2(7−1)=0 | holds for a non-marginal ρ_E | clarify interpretation |
| §3.1 RJ identity, N03 | σ=[[2,1],[0,3]], τ=diag(1/4,3/4) | R(Jσ)=(1/4)σ+(3/4)σ=[[2,1],[0,3]]=σ | holds | mathematical wording |

The rows for other untouched statements stand as in the previous review of `9a7e1b0`; the six seeded sections have no changed passage to resample.

- PR text: checked title, addition of a new folder, 526 added lines against the base, all 20 declarations, both pins and SHA-256 `75c6fc17b49e132930fabeaf50ecedf46148f85aed6b199b7f00c87a1be12cc2`; no changes outside the folder.
- Automatic checks: every worker check passed at this head, including the targeted build and supplier-gap check; no failed check was set aside.
- Dependency check rerun: `depcheck: 168 roadmaps, 1148 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration rerun: exit 0, exactly twelve `sorry` warnings; a separate copy proves C05 by the displayed tactic and checks all 20 fully qualified signatures with `#check @name`.
- Signatures: no needed hypothesis disappeared; the three flagged definitions omit only unused finiteness/decidable-equality instances. The continuity distinction remains C03.
- Pinned declarations reopened: 2, `TauCeti.eq_propagator_apply_add_integral` (`TauCeti/Analysis/ODE/VariationOfConstants.lean:198`) and `TauCeti.propagator_const` (`TauCeti/Analysis/ODE/Propagator.lean:394`).
- Cross-roadmap references resolved: all 6 occurrences, covering LinearSystemsAndControl §1.3 and §§2.1–2.2, MinimalRealizationsOfLinearSystems, and ArithmeticDirichletSeriesPartII §§0.1 and 0.1a; no changed supplier citation.
- Filed text: none found.

Overlap check: read LinearSystemsAndControl and MinimalRealizationsOfLinearSystems, the two names in the current closest-roadmap lists, and ArithmeticDirichletSeriesPartII; observability and its matrix cutoff belong to LinearSystemsAndControl, Markov-parameter realization theory to MinimalRealizationsOfLinearSystems, Laplace transforms to ArithmeticDirichletSeriesPartII. The unchanged ownership assessment stands.

Source independence: changed passages only; 0 roadmap passages changed, 0 source-text comparisons required. Largest share remains Breuer–Petruccione, 2 of 2 section locators. No layer was added, removed or reordered, so arrangement was not re-reviewed; the earlier full-text limitation remains, although Oxford's public contents are now accessible.

Research link: Layer 3 is the finite-dimensional, time-independent case of the projection-operator equation of Nakajima (1958) and Zwanzig (1960), as presented in Breuer and Petruccione (2002), §9.1; this rests on the README's reference list only, since none of the three could be read.

Scope: mainstream mathematics — Linear-systems and projection-operator mathematics: Nakajima, Progress of Theoretical Physics 20 (1958); Zwanzig, Journal of Chemical Physics 33 (1960); Breuer–Petruccione, Oxford University Press (2007 edition verified). Publisher records confirm venues and the projection framework; the unrefereed motivation supplies no target.

The missing earlier Scope line required a fresh check. The targets are identities for modules, bounded operators and finite matrices; physical-clock claims are explicitly excluded at README lines 220–221. Publisher evidence establishes the published projection framework: [Nakajima's article record](https://academic.oup.com/ptp/article/20/6/948/1930693), [Zwanzig's article record](https://pubs.aip.org/aip/jcp/article-abstract/33/5/1338/206419/Ensemble-Method-in-the-Theory-of-Irreversibility?redirectedFrom=fulltext), and [Breuer–Petruccione, Chapter 9 abstract](https://academic.oup.com/book/27757/chapter/197982853). The last identifies memory-kernel equations as foundations of non-Markovian dynamics. None of those authors matches the contributor handle `dicipler-pixel`; the PR separately credits Beasley for motivation, and no target depends on his manuscript. The lowest layer uses existing linear maps and finite sums, and the continuous layer has the pinned variation-of-constants theorem. No maintainers' exception is needed. Exact locator verification is separate and remains limited below.

## Not verifiable

- The section check is unavailable: this checkout has no `.github/scripts/check_sections.py`.
- Breuer–Petruccione §9.1.1, equations (9.4)–(9.9), and §9.1.2: full text remains inaccessible; Oxford's public metadata, chapter abstract and contents do not certify these exact locators or the cited 2002 edition.
- Nakajima (1958) and Zwanzig (1960): publisher metadata and abstracts were readable for scope; their full-text locator checks remain as in the previous review.
- Beasley's Zenodo manuscript §10, §11.4 and Appendix C: the previous source-service licence/access limitation remains; no changed target requires it.
- An additional scope corroboration attempt for Sontag's control textbook returned HTTP 404 at the attempted author-page URL; no conclusion here relies on its text.
- The description's account of the earlier integration and independent review lanes cannot be verified from the present files.

## Source issues

- none

## For the human reviewers

- **Provenance.** Layers 1–2 are standard linear-systems and Duhamel formulas; Layer 3 is their specialisation to finite matrices. The description credits the research direction to an unrefereed Zenodo manuscript (README References, last entry), cited for motivation only.
- **Licence.** The Zenodo manuscript's host could not be classified in the previous review; the README links it by DOI and copies nothing from it that could be checked.
- **Not tested.** Breuer–Petruccione remains unavailable in full text: wording and exact equation locators are unconfirmed. Oxford's public contents and chapter abstract are now accessible; no arrangement changed in this round.
