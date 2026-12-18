# Review of HilbertModularSurfaces (pull request #7139 at 7db45d1)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 39 changed lines since `84200f8`. Checked: Convention 10, §§5.1–5.2, the Layer 5 dependencies, the supplier table row and the supplier contract, each against EllipticSurfacesAndUniruledness Convention 4, §0.3 and §§1.2–1.4 (README and `Suggested.lean`), and Convention 11 and §§4.6, 4.8, which the new reading of the invariants affects. Every new citation resolves and states what is used for `n = 2`, `k = ℂ`; no layer or item is removed and no cycle arises. Accepted: no finding. Three small corrections and one format note, none blocking; the head is the one the previous review read, so they are the same ones. Nothing is left for a human to decide.

## C01 — Convention 10 now reads the invariants as scheme-theoretic ones, but nothing names the comparison with the holomorphic forms that 4.6 and 4.8 count

An implementer of 4.6 or 4.8 is not told how those routes reach the numbers Convention 10 now defines. The new sentence of Convention 10 (lines 119–123) reads `h^{1,0}` and `p_g` as EllipticSurfacesAndUniruledness's `hodgeOneZero` and `geometricGenus`, which are dimensions of Zariski cohomology of the scheme `X(Γ)` over `ℂ`. But 4.6 (line 1236) counts Γ-invariant holomorphic 1-forms on `ℍ²`, and 4.8 (lines 1280–1282) identifies `H⁰(X, K_X)` with cusp forms. The bridge is projective coherent GAGA, ComplexComparisonPartII §C1.9 on main, which EllipticSurfacesAndUniruledness §0.3 cites for the same comparison; this README mentions neither GAGA nor ComplexComparisonPartII.

The smallest change is a clause at the end of the new sentence, such as "for the analytic surface of 4.1 these are the dimensions of holomorphic forms and of analytic coherent cohomology, by projective GAGA (ComplexComparisonPartII §C1.9)", with a matching entry in the supplier table and contract.

## C02 — §5.1 cites `irregularity_eq_of_partialIso`, a statement about `h¹(𝒪)`, for the invariance of `q`, which Convention 10 defines as `h^{1,0}`

Convention 10 keeps `q = h^{1,0}` (line 119). The declaration §5.1 names for `q` (line 1344) is the invariance of `irregularity`, that is of `h¹(𝒪)`, so a reader following the names reaches this roadmap's `q` only through §0.3 of the supplier, which §5.1's *Needs:* line (line 1348) does not list. The supplier-table row (line 1940) lists "`q`, `h^{1,0}`" as two invariants, in the supplier's sense. Nothing is false over `ℂ`. The supplier's §1.2, already on the *Needs:* line, states the invariance of `h^{1,0}` directly as `hodgeOneZero_eq_of_partialIso`: adding that name to the §1.2 parenthesis of §5.1 (or §0.3 to its *Needs:* line), and writing "`q = h^{1,0}`, `h¹(𝒪)`" in the table row, would close it.

## C03 — With `P_m` now defined for every `m`, so that `P_0 = 1`, Convention 11's "`−1` is the value for `P_m = 0` for all `m`" fits no surface

Convention 10 now defines `P_m = dim H⁰(X, ω_X^{⊗m})` with no range on `m` and identifies it with the supplier's `plurigenus`, whose Convention 4 records `P_0 = 1`. The condition of Convention 11 (line 127) then never holds, while §5.2 needs `κ = −1` for rational surfaces and its new clause (line 1368) rightly says `m ≥ 1`. Write "for all `m ≥ 1`" in Convention 11.

## N01 — §5.1's new paragraph (line 1341) begins "The plurigenera `P_m`, `p_g`, `q` and `χ`", which calls `q` and `χ` plurigenera. "The plurigenera `P_m` (so `p_g = P_1`), the irregularity `q` and `χ`" would say what is meant.

## Previous findings

- The previous review read this same head and had no finding. Its three small corrections and one format note are not repaired (the text is unchanged) and stand above as C01–C03 and N01, each checked again against the head.

## Verified sound

| Statement | Instances and values computed on each side | Result |
|---|---|---|
| Conv. 10: `P_m = h⁰(ω^{⊗m})` is the supplier's `plurigenus` | `ℙ²`, `ω = O(−3)`: `P_1 = h⁰(O(−3)) = 0`, `P_2 = h⁰(O(−6)) = 0`; `P_0 = h⁰(O) = 1`; abelian surface `P_m = 1` | Agrees for `m ≥ 1`; `m = 0` is C03 |
| Conv. 10: `χ = h^{0,0} − h^{0,1} + h^{0,2}` is `eulerCharStructureSheaf` (three terms) | `ℙ²`: `1 − 0 + 0 = 1`; K3: `1 − 0 + 1 = 2`; abelian surface: `1 − 2 + 1 = 0` | Agrees |
| Conv. 10: `h¹(𝒪) = h^{1,0}` by supplier §0.3 | Abelian surface `2 = 2`; `ℙ¹ × E`: `1 = 1`; supplier needs `CharZero`, true for `ℂ` | Agrees |
| §5.1: `P_m`, `p_g`, `q`, `χ` birational invariants | Blow-up of `ℙ²`: `(P_{m≥1}, p_g, q, χ) = (0,0,0,1)` on both, `K²` 8 against 9; blown-up K3: `(1,1,0,2)` on both, `K²` −1 against 0 | Agrees |
| §5.1 Checks against the new paragraph | `(K², e, χ)`: `(8,4,1) → (9,3,1)`, `(−1,25,2) → (0,24,2)`; `χ` fixed, `K² + e = 12χ`: 12, 12, 24, 24 | Consistent |
| §5.1: `κ` birational invariant | Blown-up K3: `P_m = 1` all `m`, `κ = 0` on both; blow-up of `ℙ²`: `P_{m≥1} = 0`, `κ = −1` on both | Agrees |
| §5.1 citation for `q` | Here `q = h^{1,0}`; cited declaration is about `h¹(𝒪)`; equal over `ℂ` only through supplier §0.3 | C02 |
| §5.2: rational ⇒ `P_m = 0` (`m ≥ 1`), `q = 0` | `ℙ²`, `F_e`: `P_1 = P_2 = 0`, `q = 0`; `m = 0` gives 1, so `m ≥ 1` needed and stated; Enriques `q = p_g = 0`, `P_2 = 1`: not rational | Agrees |
| §5.2 table against Assaf et al., Table 1 | `κ = −1`: `(1; 8, 9)`; Enriques `(1, 0)`; K3 `(2, 0)`; `κ = 1`: `χ ≥ 1`, `K² = 0`; `κ = 2`: `χ ≥ 1`, `K² ≥ 1`; identical | Agrees |
| §5.2 values of kodairaDims | `(1,−2)`: union over `K²′ ∈ {0, 1..7, 8, 9}` = `{0,1} ∪ {2} ∪ {−1,2}` = `{−1,0,1,2}`; `(1,8)`: `{−1,2}`; `(2,−4)`: `{0,1,2}` | Agrees |
| C01: 4.6, 4.8 against Conv. 10 | 4.6 computes analytic `H⁰(X^an, Ω¹) = 0`; `hodgeOneZero` is Zariski `H⁰(X, Ω¹_{X/ℂ})`; equality is GAGA, cited nowhere here | C01 |
| Conv. 11 against Conv. 10 | `P_0 = 1` for every connected projective `X`, so "`P_m = 0` for all `m`" never holds | C03 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conv. 10 | EllipticSurfacesAndUniruledness Convention 4 | yes; `plurigenus`, `geometricGenus`, `hodgeOneZero`, `eulerCharStructureSheaf`, `irregularity` declared in its `Suggested.lean` | yes | algebraically closed `k`; `ℂ` fits |
| Conv. 10 | EllipticSurfacesAndUniruledness §0.3 | yes, `hodgeOneZero_eq_irregularity` | yes | characteristic zero |
| §5.1 | EllipticSurfacesAndUniruledness §1.2 | yes, `plurigenus_eq_of_partialIso`, `hodgeOneZero_eq_of_partialIso` | yes | every dimension, every characteristic |
| §5.1 | EllipticSurfacesAndUniruledness §1.4 | yes, `irregularity_eq_of_partialIso`, `eulerCharStructureSheaf_eq_of_partialIso` | yes for `h¹(𝒪)`, `h²(𝒪)`, `χ` | `q = h^{1,0}`: C02 |
| §5.1 | SchemeAndStackFoundations §§5.9–5.10 | yes (main) | yes: intersection pairing, adjunction | citation unchanged |
| §5.2 | SchemeAndStackFoundations §5.10 | yes (main) | yes: surface Riemann–Roch, Hodge index | citation unchanged |
| §5.2 | EllipticSurfacesAndUniruledness §§1.3–1.4 | yes; §1.3 surface corollaries: rational ⇒ `P_n = 0` (`n ≥ 1`), `q = h^{1,0} = 0` | yes | |
| §5.2 | NeronModelsAndSemistableAbelianVarietiesPartII §6.1 | yes (main); the criterion is stated in the body of §6.1 | yes: rational ⇔ `H¹(O) = H⁰(ω²) = 0`, smooth projective surfaces over algebraically closed fields | used in the text before; now listed |
| Layer 5 Dependencies | EllipticSurfacesAndUniruledness §§1.2–1.4 | yes | yes | |
| Supplier table, contract | EllipticSurfacesAndUniruledness Convention 4, §§0.3, 1.2–1.4 | yes | yes | |

- Downstream use: `κ(X) ∈ kodairaDims(χ(X), K²(X))` for a smooth projective complex surface with `q = 0` (5.2), 6 clauses: smooth projective surface over `ℂ` → Layer 5 standing hypothesis (4.1 for `X(Γ)`); `q = 0` on `X` and on its minimal model → 4.6 and supplier §1.2; `χ(X) = χ(X_min)` → supplier §1.4; `K²(X) ≤ K²_min` → 5.1; `κ(X) = κ(X_min)` → 5.1 through supplier §1.2; the table → 5.2 with supplier §1.3 and NeronModelsAndSemistableAbelianVarietiesPartII §6.1.
- Record: merge base and head have the same 8 layers and the same headings; no item removed. 5.1 keeps its statement, the invariance now cited; the API sentence drops "plurigenera and χ", which stand in the cited paragraph.
- Source locators checked against the text: 2 (Assaf et al., Table 1 and the list after it, §6.4; assaf lines 1057–1067). The change adds no locator; no README locator is flagged unverified; the seeded targets all lie in untouched text the change does not affect.
- Declarations opened: 11 in `TauCetiRoadmap/EllipticSurfacesAndUniruledness/Suggested.lean` (the five invariants, the four invariance theorems, `hodgeOneZero_eq_irregularity`, `plurigenus_eq_zero_of_isSeparablyUniruled`).
- Cross-roadmap citations resolved: 9 (EllipticSurfacesAndUniruledness Convention 4, §§0.3, 1.2, 1.3, 1.4 at this head; SchemeAndStackFoundations §§5.9, 5.10, NeronModelsAndSemistableAbelianVarietiesPartII §6.1, ComplexComparisonPartII §C1.9 on main).
- Automatic checks: all passed. Dependency check: `depcheck: 45 roadmaps, 157 edges, 0 problem(s)`, no UPWARD, CYCLE or `moved:` line. EllipticSurfacesAndUniruledness names this roadmap only as a consumer and under "Not owned here", never on a *Needs:* line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/HilbertModularSurfaces/Suggested.lean` gives four `declaration uses sorry` warnings (lines 86, 146, 154, 178) and nothing else. The file and the pins are unchanged since the merge base, so the signature comparison and the one-tactic probe were not redone.
- Outside the folder: only `TauCetiRoadmap/EllipticSurfacesAndUniruledness/README.md`, the pull request's own (a consumer bullet and the "Corollaries elsewhere" paragraph, both true of this head). The other open pull request changing this roadmap merges cleanly with this one. The pull request's title and description agree with the head sentence by sentence.

Overlap check: read HilbertModularForms, EllipticSurfacesAndUniruledness, BianchiModularForms; birational invariance of `P_m`, `h^{1,0}`, `q`, `χ` is owned by EllipticSurfacesAndUniruledness §§1.2, 1.4 and cited here; minimal models, the Kodaira dimension and the Enriques–Kodaira table over `ℂ` by this roadmap §§5.1–5.2, which EllipticSurfacesAndUniruledness disclaims; Castelnuovo–Zariski by NeronModelsAndSemistableAbelianVarietiesPartII §6.1, cited by both; groups, cusps and forms by HilbertModularForms; BianchiModularForms shares nothing.

Source independence: changed passages only; 7 changed passages compared with 1 source (Assaf et al., §6.4, the only cached text on their subject), none shared; largest share Assaf et al., 44 of about 116 source mentions; arrangement not compared, since no layer is added, removed or reordered.

Research link: the roadmap states Hirzebruch's cusp resolution and proportionality (Hirzebruch 1973), van der Geer's invariants and level-one classification (van der Geer 1988), and the invariants Assaf, Babei, Breen, Costa, Duque-Rosero, Horawa, Kieffer, Kulkarni, Molnar, Schiavone and Voight (2023) tabulate for the LMFDB; from the README's summary and references.

Scope: mainstream mathematics — the change adds no section, target or source, only citations of EllipticSurfacesAndUniruledness. The headline targets rest on Hirzebruch, L'Enseignement Math. 19 (1973); van der Geer, Springer Ergebnisse 16 (1988); and Zagier, L'Enseignement Math. 22 (1976). Zagier's venue was verified from its cached copy; the other venues are as the README cites them.

## Not verifiable

- Beauville, Theorem II.17 and Chapters V–VIII, and Hartshorne V.3, cited in §§5.1–5.2 (untouched locators): Hartshorne is settled as uncertified and Beauville is not among the cached texts; not opened.

## Source issues

- **Misprint** in assaf at §6.4, the list after Table 1, printed p. 21: the source says that for `χ = 2`, `K² = 0` the possibilities include Enriques surfaces; it should be K3 or honestly elliptic only, since Table 1 gives Enriques `χ = 1`; affects nothing.

## For the human reviewers

- none
