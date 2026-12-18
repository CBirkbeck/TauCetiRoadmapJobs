# Review of HilbertModularSurfaces (pull request #7139 at d8b9ce3)
**Verdict:** accepted

**Summary.** An incremental re-review of the 28 lines changed since `7db45d1`, with the pull request's title and description read against this head. The three small corrections of the previous review are repaired, and each repair is true of its supplier: ComplexComparisonPartII §§C1.9 and C5.5 state the comparisons Convention 10 now names, and EllipticSurfacesAndUniruledness §§1.2–1.4 state what §5.1, the supplier table and the supplier contract now say of them. Accepted: no finding. One small correction and one format note, neither blocking; the title and description agree with the head. Nothing is left for a human to decide.

## C01 — The new supplier ComplexComparisonPartII is named in Convention 10 and in the supplier lists, but on no `*Needs:*` line and in no Dependencies paragraph

Convention 10 (lines 123–127) says the comparison gives "the holomorphic forms that 4.6 and 4.8 count", so the routes of 4.6 and 4.8 pass through ComplexComparisonPartII §§C1.9 and C5.5 to reach `h^{1,0}` and `p_g` as Convention 10 defines them. The `*Needs:*` lines of 4.6 (line 1254) and 4.8 (line 1295) and the Dependencies paragraph of Layer 4 (line 1328) do not list it, so an implementer reading 4.6 alone is not sent to the comparison, and a reader of the layer's dependencies does not see the supplier. The dependency check counts the same 157 edges as at `7db45d1`, so it does not see it either. Nothing breaks, since ComplexComparisonPartII is on main and does not cite this roadmap.

Adding "ComplexComparisonPartII §§C1.9 and C5.5" to the `*Needs:*` lines of 4.6 and 4.8, and to the Dependencies paragraph of Layer 4, would close it.

## N01 — §5.1's paragraph (line 1346) still begins "The plurigenera `P_m`, `p_g`, `q` and `χ`", which calls `q` and `χ` plurigenera. "The plurigenera `P_m` (so `p_g = P_1`), the irregularity `q` and `χ`" would say what is meant.

## Previous findings

The previous review had no finding; its small corrections and format note are accounted for here.

- C01 (previous) — repaired: "by projective coherent GAGA (ComplexComparisonPartII §C1.9) and the comparison `(Ω¹_{X/ℂ})^an ≅ Ω¹_hol` (ComplexComparisonPartII §C5.5); these are the holomorphic forms that 4.6 and 4.8 count", with a table row and a contract sentence. What remains is C01 above.
- C02 (previous) — repaired: §5.1 now names "`plurigenus_eq_of_partialIso`, `hodgeOneZero_eq_of_partialIso`" for §1.2; the table row reads "`q = h^{1,0}`, `h¹(𝒪)`"; the contract gives §1.2 for `q = h^{1,0}` and §1.4 for `h¹(𝒪)`.
- C03 (previous) — repaired: Convention 11 reads "`−1` is the value for `P_m = 0` for all `m ≥ 1`".
- N01 (previous) — not repaired: the sentence of §5.1 is unchanged; written again as N01.

## Verified sound

| Statement | Instances and values computed on each side | Result |
|---|---|---|
| Conv. 10: `h^{p,q} = dim H^q(X^an, Ω^p_hol)` by C1.9(ii) and C5.5 | `ℙ²`: `h^{0,0} = 1`, `h^{2,0} = h⁰(O(−3)) = 0`, no holomorphic 2-form; abelian surface `ℂ²/Λ`: `dz₁, dz₂` give 2 = `h^{1,0}` | Agrees |
| Conv. 10: `P_m` = holomorphic sections of `(Ω²_hol)^{⊗m}` | Abelian surface: `(dz₁∧dz₂)^{⊗m}` spans, `P_m = 1`; `ℙ²`: `O(−3m)`, 0 for `m ≥ 1`, 1 for `m = 0`; supplier `ω = det Ω¹ = Ω²` | Agrees |
| Conv. 10: projectivity is what C1.9(ii) needs | `A¹`: algebraic `H⁰(O) = ℂ[z]`, analytic contains `exp z`; comparison fails without properness; `X(Γ)` is projective (4.1), a closed subscheme of `ℙ^r_ℂ` | Hypothesis met |
| Conv. 11: `κ = −1` iff `P_m = 0` for all `m ≥ 1` | `ℙ²`: `P_0 = 1`, `P_{m≥1} = 0`, `κ = −1`; K3: `P_m = 1`, `κ = 0`; old wording (all `m`) held for no surface | Agrees |
| §5.1: `h^{1,0}` invariant by supplier §1.2 `hodgeOneZero_eq_of_partialIso` | Blow-up of `ℙ²`: 0 and 0; blow-up of `ℙ¹ × E`: 1 and 1; `K²` 8 against 9, 7 against 8 | Agrees |
| Contract: §1.4 for `h¹(𝒪)`, `p_g`, `χ(𝒪)` | Blown-up K3 against K3: `(h¹(𝒪), h²(𝒪), χ) = (0, 1, 2)` on both; supplier §1.4 states `h^i(𝒪)`, `i = 0, 1, 2` | Agrees |
| Table row and contract: rational ⇒ `P_m = 0` (`m ≥ 1`), `q = 0` by §1.3 | `F_e`: `P_n = 0`, `q = h^{1,0} = 0`; `ℙ¹ × E`: `P_n = 0`, `q = 1`, ruled and not rational | Agrees |

The rows of the previous review for untouched statements stand as in the previous review, of `7db45d1`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conv. 10 | ComplexComparisonPartII §C1.9 | yes (main), `projectiveComplexGaga` | yes: clause (ii), `H^q(X,F) ≅ H^q(X^an,F^an)` for closed `X ⊂ ℙ^r_ℂ`, coherent `F` | nilpotents allowed; smooth `X(Γ)` covered |
| Conv. 10 | ComplexComparisonPartII §C5.5 | yes (main), cotangent isomorphism of `logAnalytification` | yes: `(Ω¹_{X/S})^an ≅ Ω¹_hol(X^an/S^an)` for locally finite type over `ℂ`; exterior powers there | `S = Spec ℂ` used |
| Conv. 10 | EllipticSurfacesAndUniruledness Convention 4, §0.3 | yes | yes | unchanged citation |
| §5.1 | EllipticSurfacesAndUniruledness §1.2 | yes; `plurigenus_eq_of_partialIso`, `hodgeOneZero_eq_of_partialIso` in its README and `Suggested.lean` | yes: `P_n`, `p_g`, `h^{1,0}` birational invariants of surfaces | every characteristic |
| §5.1 | EllipticSurfacesAndUniruledness §1.4 | yes; `irregularity_eq_of_partialIso`, `eulerCharStructureSheaf_eq_of_partialIso` | yes: `h^i(𝒪)`, `i = 0, 1, 2`, and `χ` | unchanged |
| Supplier table, contract | EllipticSurfacesAndUniruledness Convention 4, §§0.3, 1.2–1.4 | yes | yes; §1.3 surface corollaries: rational ⇒ `P_n = 0` (`n ≥ 1`), `q = h^{1,0} = 0` | |
| Supplier table, contract | ComplexComparisonPartII §§C1.9, C5.5 | yes (main) | yes, as above | not on a `*Needs:*` line: C01 |

- Record: the diff adds, removes and renumbers no heading, layer or item; `Suggested.lean` is unchanged.
- Source locators checked against the text: none this round; the diff adds no source locator, and no seeded target lies in a changed passage.
- Declarations opened: 3 in `TauCetiRoadmap/EllipticSurfacesAndUniruledness/Suggested.lean` (`plurigenus_eq_of_partialIso`, `hodgeOneZero_eq_of_partialIso`, `irregularity_eq_of_partialIso`).
- Cross-roadmap citations resolved: 7 (ComplexComparisonPartII §§C1.9, C5.5 on main; EllipticSurfacesAndUniruledness Convention 4, §§0.3, 1.2, 1.3, 1.4 at this head).
- Automatic checks: all passed. Dependency check: `depcheck: 45 roadmaps, 157 edges, 0 problem(s)`, no UPWARD, CYCLE or `moved:` line. ComplexComparisonPartII does not name this roadmap.
- Elaboration: `lake env lean` on `TauCetiRoadmap/HilbertModularSurfaces/Suggested.lean` gives four `declaration uses sorry` warnings (lines 86, 146, 154, 178) and nothing else.
- Outside the folder: only `TauCetiRoadmap/EllipticSurfacesAndUniruledness/README.md`, the pull request's own; since `7db45d1` its consumer bullet says "P_m = 0 for m ≥ 1 on rational surfaces", which agrees with its §1.3.
- Pull request text: title and description read sentence by sentence against the head. Each holds: the citations of §§5.1–5.2 and Convention 10, the new supplier ComplexComparisonPartII (absent from the README on main, 0 mentions), Convention 11's `m ≥ 1`, both `Suggested.lean` files unchanged, EllipticSurfacesAndUniruledness consuming NeronModelsAndSemistableAbelianVarietiesPartII §§4.0 and 6.1. No section, headline or declaration is removed, so nothing is left unstated.

Overlap check: read HilbertModularForms, EllipticSurfacesAndUniruledness, SiegelModularForms; birational invariance of `P_m`, `h^{1,0}`, `h¹(𝒪)`, `χ` is owned by EllipticSurfacesAndUniruledness §§1.2, 1.4 and cited here; projective GAGA and the cotangent comparison by ComplexComparisonPartII §§C1.9, C5.5, cited here; groups, cusps and forms by HilbertModularForms; SiegelModularForms shares nothing with the changed passages.

Source independence: changed passages only; 6 changed passages compared, none carries a source locator, so the comparison was with the two supplier sections they cite (ComplexComparisonPartII §§C1.9, C5.5), none shared beyond formulas; largest share Assaf et al., 44 of about 116 source mentions, as counted in the previous review; arrangement not compared, since no layer is added, removed or reordered.

Research link: the roadmap states Hirzebruch's cusp resolution and proportionality (Hirzebruch 1973), van der Geer's invariants and level-one classification (van der Geer 1988), and the invariants Assaf, Babei, Breen, Costa, Duque-Rosero, Horawa, Kieffer, Kulkarni, Molnar, Schiavone and Voight (2023) tabulate for the LMFDB; from the README's summary and references.

Scope: mainstream mathematics — the change adds no section, target or source, only citations of EllipticSurfacesAndUniruledness. The headline targets rest on Hirzebruch, L'Enseignement Math. 19 (1973); van der Geer, Springer Ergebnisse 16 (1988); and Zagier, L'Enseignement Math. 22 (1976). Zagier's venue was verified from its cached copy; the other venues are as the README cites them.

## Not verifiable

- Beauville, Theorem II.17 and Chapters V–VIII, and Hartshorne V.3, cited in §§5.1–5.2 (untouched locators): Hartshorne is settled as uncertified and Beauville is not among the cached texts; not opened.

## Source issues

- none

## For the human reviewers

- none
