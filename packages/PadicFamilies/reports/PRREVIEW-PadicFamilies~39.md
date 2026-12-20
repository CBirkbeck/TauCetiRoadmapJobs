# Review of PadicFamilies (pull request #7285 at c60d14a)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 14 changed lines since `d021023`. The seven changed lines replace whole-layer citations of `LocallyAnalyticDistributions` by section lists; each new citation was read against that roadmap's sections at this head, and against the `*Needs:*` lines of the sections the summaries describe. Accepted with no finding; three small corrections (one pointer to the wrong section, three summaries that now list fewer sections than the `*Needs:*` lines use, and one remark on untouched text in another roadmap), no format note, nothing for the human reviewers.

## C01 — The route of §2a.17 sends "Riesz decompositions commute with specialisation" to LocallyAnalyticDistributions §4.15, which does not state it

A reader who follows the pointer finds no operator there. The sentence (line 1663) now reads "Riesz decompositions commute with specialisation (LocallyAnalyticDistributions §4.15, completed base change)". §4.15 of that roadmap is about analytic stages and distribution families: its base-change statement, *Specialization of distribution families*, constructs `S_η : c₀(I,A) → c₀(I,B)` and proves `sp_η(μ)(S_η f) = η(μ(f))`; no compact operator, Fredholm determinant or slope summand occurs in it, and §2a.17 works with an arbitrary linked `(Pr)` module, not a distribution module. The completed base change the sentence uses is §4.2, *Completed scalar extension of ON modules and determinants* (`P_(u_B) = η(P_u)`, with transport to `(Pr)` modules), and the base change of the finite-slope summand is §4.16, *Derived base change of a finite slope complex*. The `*Needs:*` line of §2a.17 already lists §§4.2 and 4.14–4.16, so no dependency is lost; only the parenthesis is wrong. Smallest change: "(LocallyAnalyticDistributions §4.2, completed scalar extension of determinants, and §4.16, base change of the finite slope complex)".

## C02 — Three narrowed summaries list fewer sections than the `*Needs:*` lines of the sections they summarise

On `main` each said "Layer 4", which covered everything; the lists that replace it leave out sections that this README's own `*Needs:*` lines cite, so a reader of a summary underestimates what the layer takes. The Dependencies of Layer 2a (line 1692) give §§4.1–4.2, 4.7–4.8 and 4.14–4.16, while §2a.7 needs §4.4 and §§2a.1, 2a.8 and 2a.13 need §§4.8–4.9. The Dependencies of Layer 2 (line 1963) give §§4.1–4.2 and 4.14–4.16 of that layer, while §2.1 needs §4.9. The first *Uses.* paragraph of the supplier contracts (line 3017) gives §§4.1–4.2, 4.4, 4.7–4.8 and 4.14–4.16, without §4.9, whereas the scope paragraph (line 2976) gives §§4.7–4.9. Smallest change: add §4.4 and §4.9 to the first list, §4.9 to the second, and §4.9 to the third, so that the contract list and the scope paragraph agree.

## C03 — Untouched text: `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/LengthBoundsInPadicFamilies/README.md`, ownership paragraph (line 560), still claims the congruence module along a central idempotent

This is the one finding of the earlier review of this folder; it lies in another roadmap, this pull request does not touch or affect it, and it is not asked of this pull request. That paragraph says "This roadmap owns congruence modules along a central idempotent …", while PadicFamilies §1.7a states that object for a commutative finite free algebra over a discrete valuation ring. A separate change would narrow the sentence there to congruence modules of modules and cite PadicFamilies §1.7a for the case `M = A`.

## Previous findings

- R01 of the earlier review (a second owner of the congruence module along an idempotent, in LengthBoundsInPadicFamilies): not repaired; it lies in untouched text outside this folder that the change does not affect (C03).

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| LocallyAnalyticDistributions §4.2, determinant base change, which §2a.17's route uses | `A = K⟨S⟩`, `M = A`, `U = S`; `η : S ↦ s`, `|s| ≤ 1`; `s = 0` | `P_U = 1 − ST`; `η(P_U) = 1 − sT = P_(U_B)`; `s = 0`: `1`, slope summand `0` on both sides | holds; stated in §4.2, not §4.15 | C01 |
| LocallyAnalyticDistributions §4.15, *Specialization of distribution families* | `A → A` identity; `μ = aδ_x` | identity on functions and duals; `aδ_x ↦ η(a)δ_(η(x))`; no operator in the statement | holds; not a Riesz statement | C01 |
| LocallyAnalyticDistributions §4.16, contractible-complex test, cited by §2a.15 and the Layer 2a example | `A → A`, `d = 1`, `U = a`; `a = 1` | raw product `(1 − aT)²`; zero model `1`; `a = 1`: `(1 − T)²` against `1`, cohomology `0` | holds; agrees with the README's example | none |
| §2a.15 route: finite-slope subcomplex is finite projective (now cited to §4.16) | one degree; `U = 0` on `c_A(ℕ)` | one degree: selected summand, perfect in degree 0; `U = 0`: `Q = 1`, summand `0`, complement not perfect | holds; §4.16 states both lemmas | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2a.15 (route) | LocallyAnalyticDistributions §4.16 | yes | yes: *The finite-slope subcomplex*, *A finite perfect model on a slope window* | — |
| §2a.17 (route) | LocallyAnalyticDistributions §4.15 | yes | no: base change of determinants is §4.2, of the slope complex §4.16 | C01; the `*Needs:*` line has both |
| §2a.17 (`*Needs:*`, unchanged line) | AdicSpacesPartIII §§R3.1–R3.3 | yes, on main | yes: the sheaf of a finite module on a strongly noetherian Tate affinoid and its acyclicity (R3.1), Kiehl glueing of finite modules (R3.2), coherent pullback and finite algebras (R3.3) | the chart `Sp T(Y)` is affinoid over a field, so type (II) holds; citation untouched by the change |
| Layer 2a Dependencies | LocallyAnalyticDistributions §§4.1–4.2, 4.7–4.8, 4.14–4.16 | yes | yes for the four things named; §§4.4, 4.9 of the `*Needs:*` lines absent | C02 |
| §2.1 (route) | LocallyAnalyticDistributions §§4.1–4.2, 4.14–4.16 | yes | yes: (Pr) modules, determinants, Riesz projectors (§4.14), slope decompositions (§4.16) | — |
| Layer 2 Dependencies | LocallyAnalyticDistributions §§0.1, 0.3, 2.1, 4.1–4.2, 4.14–4.16 | yes | yes: discs and distributions, charts, order `r`, Fredholm and slope theory; §4.9 absent | C02 |
| Scope and ownership | LocallyAnalyticDistributions §§4.1–4.2, 4.4, 4.7–4.9, 4.14–4.16 | yes | yes | — |
| Supplier contracts, first *Uses.* | LocallyAnalyticDistributions §§4.1–4.2, 4.4, 4.7–4.8, 4.14–4.16 | yes | yes for each listed item (below); §4.9 absent | C02 |

- Contract items located: orthonormalisable and (Pr) modules, compact-matrix criterion §4.1; Fredholm determinants, completed scalar extension, cyclic identity §4.2 (the last two through its CompactOperators contracts, §§1.4 and 1.7); entire resultants §4.4; root projectors and kernels §§4.7–4.8; Riesz summands §4.14; common radius for the universal character §4.15; complexes, uniqueness, functoriality, slope parts, homotopy invariance §4.16.
- Cross-roadmap citations resolved: 7 changed citations, against LocallyAnalyticDistributions at this head (its Layer 4 headings and labelled units read; §§4.2, 4.15, 4.16 read in the passages used); 22 `*Needs:*` citations of that roadmap in this README compared with the three summaries.
- Record: no heading, layer, item or Lean declaration removed, added or retitled; `Suggested.lean` unchanged.
- Seeded sample: none of the fifteen targets lies in a changed or affected passage; not re-read.
- Dependency check: `depcheck: 52 roadmaps, 197 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against d02102314ffe (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `TauCetiRoadmap/PadicFamilies/Suggested.lean`: three `sorry` warnings (lines 58, 94, 120) and nothing else. The automatic checks all passed; the note on `import Mathlib` is not a remark.
- The pull request's text: the sentences on the families roadmaps ("the Fredholm and finite-slope citations", "updates the supplier summaries") agree with the head; it adds no section, target or supplier here. `metadata.toml` has `core = true`.
- Downstream use: not repeated (a review of a change that alters no statement).

Overlap check: read ModularSymbolsPadicLFunctions, AutomorphicGaloisRepresentations, OrdinaryAutomorphicFormsAndModularityLifting; nothing shared is changed by this pull request. The other open pull request that changes files of this one (the RiemannHypothesisForDirichletLFunctions one) conflicts in other folders, not in this folder.

Source independence: changed passages only: the 7 changed passages replace layer names by section numbers and add no prose taken from a source, so 0 passages were compared with 0 sources; largest share not recounted; contents not compared, since no layer is added, removed or reordered.

Research link: Layer 2a is the eigenvariety construction of Buzzard (2007) and Coleman's Fredholm theory, applied in Layer 2 to the modular-symbol eigencurve after Stevens and Bellaïche; Layer 1 is Hida theory with Hida's congruence modules (1986). Rests on the README's sources and purpose statement.

Scope: mainstream mathematics — the change adds no section, target or source; the roadmap's subject (Hida families, eigenvarieties, p-adic L-functions; number theory) is stated in refereed literature, e.g. H. Hida, Ann. Sci. École Norm. Sup. (4) 19 (1986), 231–273, venue read from the Numdam scan in an earlier round; no cited work is by the pull request's author.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
