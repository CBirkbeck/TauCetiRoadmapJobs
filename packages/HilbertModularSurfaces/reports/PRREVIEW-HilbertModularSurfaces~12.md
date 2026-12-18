# Review of HilbertModularSurfaces (pull request #7139 at 7db45d1)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 39 changed lines since `84200f8`. Checked: Convention 10, §§5.1–5.2, the Layer 5 dependencies, the supplier table row and the supplier contract, each against EllipticSurfacesAndUniruledness Convention 4, §0.3 and §§1.2–1.4 (README and `Suggested.lean`), plus Convention 11 and §§4.6 and 4.8, which the new reading of the invariants affects. Every new citation resolves and states what is used for `k = ℂ`, `n = 2`. The change removes no layer or item and creates no cycle. Accepted: no finding. Three small corrections, none blocking: the analytic–algebraic comparison is not named; `q` is used both for `h^{1,0}` and for `h¹(𝒪)`; Convention 11's `P_m = 0` needs `m ≥ 1`. One format note. Nothing is left for a human to decide.

## C01 — Convention 10 now reads the invariants as scheme-theoretic ones, but nothing names the comparison with the holomorphic forms that 4.6 and 4.8 count

An implementer of 4.6 or 4.8 is not told how those routes reach the numbers Convention 10 now defines. The new sentence of Convention 10 (lines 119–123) reads `h^{1,0}` and `p_g` as EllipticSurfacesAndUniruledness's `hodgeOneZero` and `geometricGenus`, which are Zariski cohomology of the scheme `X(Γ)` over `ℂ`. But 4.6 (line 1236) counts Γ-invariant holomorphic 1-forms on `ℍ²`, and 4.8 (lines 1280–1282) identifies `H⁰(X, K_X)` with cusp forms. The bridge between the two is projective coherent GAGA, ComplexComparisonPartII §C1.9 on main. EllipticSurfacesAndUniruledness §0.3 cites §C1.9 for the same comparison. This README has no occurrence of GAGA or of ComplexComparisonPartII. The gap was implicit before the change (4.7 already combines Noether's formula from SchemeAndStackFoundations §5.10 with the analytic computation); the new sentence makes the algebraic reading explicit.

The smallest change would be a clause at the end of the new sentence: "for the analytic surface of 4.1 these are the dimensions of holomorphic forms and of analytic coherent cohomology, by projective GAGA (ComplexComparisonPartII §C1.9)". It would also need a matching clause in the supplier table and contract.

## C02 — The change uses `q` both for `h^{1,0}` and for `h¹(𝒪)`: §5.1 cites `irregularity_eq_of_partialIso`, a statement about `h¹(𝒪)`, for the invariance of `q`

Convention 10 keeps `q = h^{1,0}` (line 119). The declaration that §5.1 names for `q` (line 1344) is EllipticSurfacesAndUniruledness §1.4's invariance of `irregularity`, which is `h¹(𝒪)`. A reader who follows the names therefore reaches this roadmap's `q` only through §0.3 of that roadmap, which §5.1's *Needs:* line (line 1348) does not list. The supplier-table row (line 1940) likewise lists "`q`, `h^{1,0}`" as two invariants, in the supplier's sense. Nothing is false over `ℂ`. §1.2 of the supplier already states the invariance of `h^{1,0}` directly, as `hodgeOneZero_eq_of_partialIso`, and §1.2 is on the *Needs:* line. A fix would be to add `hodgeOneZero_eq_of_partialIso` to the §1.2 parenthesis of §5.1, or §0.3 to its *Needs:* line, and to write "`q = h^{1,0}`, `h¹(𝒪)`" in the table row.

## C03 — Now that `P_m` is defined for every `m ≥ 0`, so that `P_0 = 1`, Convention 11's "−1 is the value for `P_m = 0` for all `m`" fits no surface

Convention 10 now defines `P_m = dim H⁰(X, ω_X^{⊗m})` with no range on `m`. It identifies `P_m` with EllipticSurfacesAndUniruledness's `plurigenus`, for which that roadmap's Convention 4 records `P_0 = 1`. Under that definition the condition in Convention 11 (line 127) never holds. Yet §5.2 (line 1362) needs `κ = −1` for rational surfaces, and its new clause (line 1368) says `P_m = 0` for `m ≥ 1`. The fix is "for all `m ≥ 1`" in Convention 11.

## N01 — §5.1's new paragraph (line 1341) begins "The plurigenera `P_m`, `p_g`, `q` and `χ`", which calls `q` and `χ` plurigenera. "The plurigenera `P_m` (so `p_g = P_1`), the irregularity `q` and `χ`" would say what is meant.

## Previous findings

- The previous review of this folder (pull request #3391 at `30bbd1b`) had no finding, small correction or format note to repair.

## Verified sound

| Statement | Instances and values computed on each side | Result |
|---|---|---|
| Conv. 10: `P_m = h⁰(ω^{⊗m})` = supplier's `plurigenus` | `ℙ²`: `ω = O(−3)`, `P_1 = h⁰(O(−3)) = 0`, `P_2 = h⁰(O(−6)) = 0`; `P_0 = h⁰(O) = 1` (supplier's `canonicalPower 0 = O`) | Agrees for `m ≥ 1`; `m = 0` gives C03 |
| Conv. 10: `χ = h^{0,0} − h^{0,1} + h^{0,2}` = `eulerCharStructureSheaf` (`eulerCharBelow … 3`) | `D = 5`: `1 − 0 + 0 = 1` (4.7 Check `χ = 1`); `D = 29`: `p_g = 1`, `1 − 0 + 1 = 2` (4.7 `χ = 2`); truncation at 2 would give `1` | Agrees |
| Conv. 10: `irregularity` `h¹(𝒪) = h^{1,0}` by supplier §0.3 | Abelian surface: `2 = 2`; `ℙ¹ × E`: `1 = 1`; `X(Γ)`: `0 = 0` (4.6); supplier theorem needs `CharZero`, true for `ℂ` | Agrees |
| §5.1: `P_m, p_g, q, χ` birational invariants (supplier §§1.2, 1.4) | Blow-up of `ℙ²`: `(P_{m≥1}, p_g, q, χ) = (0,0,0,1)` both sides, `K²` 8 vs 9 (not claimed); blown-up quartic K3: `(1,1,0,2)` both sides, `K²` −1 vs 0 | Agrees |
| §5.1 against `D = 5` | `(e, K², χ) = (14, −2, 1)`; to `ℙ²`: 11 contractions, `e = 14 − 11 = 3`, `χ = 1`; to `F_n`: 10, `e = 4`, `χ = 1` | Consistent |
| §5.1: `κ` birational invariant | Blown-up K3 `κ = 0 = κ(K3)`; blow-up of `ℙ²` `κ = −1 = κ(ℙ²)` | Agrees |
| §5.1 citation for `q` | Here `q = h^{1,0}` (`hodgeOneZero`); cited `irregularity_eq_of_partialIso` is about `h¹(𝒪)`; equal over `ℂ` only via supplier §0.3 | C02 |
| §5.2: rational ⇒ `P_m = 0` (`m ≥ 1`), `q = 0` (supplier §§1.3–1.4) | `ℙ²`, `F_1`: `P_1 = P_2 = 0`, `q = 0`; `m = 0`: `P_0 = 1`, so `m ≥ 1` is needed and stated; Enriques `q = p_g = 0`, `P_2 = 1`, not rational | Agrees |
| §5.2 table against Assaf et al. Table 1 (printed p. 21) | `κ = −1`: `(1, 8/9)`; Enriques `(1,0)`; K3 `(2,0)`; `κ = 1`: `χ ≥ 1`, `K² = 0`; `κ = 2`: `χ ≥ 1`, `K² ≥ 1`; same in both | Agrees |
| Table row and contract: `h^{1,0} = h¹(𝒪)` in characteristic zero; §1.4 gives `q, p_g, χ` | Supplier §1.4: `h^i(O)`, `i = 0,1,2` invariant, so `q`, `p_g = h²(O)`, `χ`; §0.3 `CharZero` | Agrees |
| C01: 4.6 and 4.8 against Conv. 10 | 4.6 computes analytic `H⁰(X^an, Ω¹) = 0`; `hodgeOneZero` is Zariski `H⁰(X, Ω¹_{X/ℂ})`; equality is GAGA, cited nowhere here | C01 |
| Conv. 11 against Conv. 10 | `P_0 = 1` for every connected projective `X`, so "`P_m = 0` for all `m`" never holds | C03 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conv. 10 | EllipticSurfacesAndUniruledness Convention 4 | yes; `plurigenus`, `geometricGenus`, `hodgeOneZero`, `eulerCharStructureSheaf`, `irregularity` in its `Suggested.lean` | yes | algebraically closed `k`; `ℂ` fits |
| Conv. 10 | EllipticSurfacesAndUniruledness §0.3 | yes, `hodgeOneZero_eq_irregularity` | yes | needs `CharZero` |
| §5.1 | EllipticSurfacesAndUniruledness §1.2 | yes, `plurigenus_eq_of_partialIso` (every `n`), `hodgeOneZero_eq_of_partialIso` | yes | `IsAlgClosed ℂ` |
| §5.1 | EllipticSurfacesAndUniruledness §1.4 | yes, `irregularity_eq_of_partialIso`, `eulerCharStructureSheaf_eq_of_partialIso` | yes for `h¹(𝒪)`, `χ` | `q = h^{1,0}`: C02 |
| §5.1 | SchemeAndStackFoundations §§5.9–5.10 | yes (main) | yes, intersection pairing, adjunction | citation unchanged |
| §5.2 | SchemeAndStackFoundations §5.10 | yes (main), `surface_riemann_roch`, `hodge_index` | yes, surface Riemann–Roch and Hodge index for smooth projective surfaces over algebraically closed `k` | `ℂ` fits; citation unchanged |
| §5.2 | EllipticSurfacesAndUniruledness §§1.3–1.4 | yes; §1.3 surface corollaries: rational ⇒ `P_n = 0`, `q = h^{1,0} = 0` | yes | |
| §5.2 | NeronModelsAndSemistableAbelianVarietiesPartII §6.1 | yes (main), criterion stated in its body | yes, rational ⇔ `H¹(O) = H⁰(ω²) = 0` over algebraically closed fields | already used in the text; now listed |
| Layer 5 Dependencies | EllipticSurfacesAndUniruledness §§1.2–1.4 | yes | yes | |
| Supplier table, contract | EllipticSurfacesAndUniruledness Conv. 4, §§0.3, 1.2–1.4 | yes | yes | |

- Downstream use: `κ(X) ∈ kodairaDims(χ(X), K²(X))` for a smooth projective complex surface with `q = 0` (5.2). 6 clauses:
  - smooth projective surface over `ℂ` → Layer 5 standing hypothesis (4.1 for `X(Γ)`);
  - `q = 0` on `X` and its minimal model → 4.6, then the supplier's §1.2 `hodgeOneZero_eq_of_partialIso`;
  - `χ(X) = χ(X_min)` → the supplier's §1.4;
  - `K²(X) ≤ K²_min` → 5.1;
  - `κ(X) = κ(X_min)` → 5.1, via the supplier's §1.2;
  - the table → 5.2, with rational ⇔ `κ = −1` by the supplier's §1.3 and NeronModelsAndSemistableAbelianVarietiesPartII §6.1.
- Record: the merge-base README and the head have the same 8 layers and headings. No item is removed. 5.1 keeps its statement: the invariance of the plurigenera and of `κ` is now cited. The API sentence drops "plurigenera and χ", and those now stand in the cited paragraph.
- Source locators checked against the text: 3 (Assaf et al. Table 1, p. 21; Propositions 6.4.1–6.4.2, p. 22, running head read). The change adds no locator. No README locator is flagged unverified, and the seeded targets lie in untouched, unaffected text.
- Declarations opened: the 12 the change uses or that bear on it, in `TauCetiRoadmap/EllipticSurfacesAndUniruledness/Suggested.lean`. At the pinned Tau Ceti, no plurigenus or Kodaira dimension exists, so §5.1 needs no record line.
- Cross-roadmap citations resolved:
  - EllipticSurfacesAndUniruledness: Convention 4, §§0.3, 1.2, 1.3, 1.4;
  - SchemeAndStackFoundations §§5.9, 5.10;
  - NeronModelsAndSemistableAbelianVarietiesPartII §6.1;
  - ComplexComparisonPartII §C1.9 (for C01).
  - All are on main.
- Automatic checks: all passed. Dependency check output: `depcheck: 41 roadmaps, 141 edges, 0 problem(s)`, with no UPWARD, CYCLE or `moved:` line. EllipticSurfacesAndUniruledness names §§5.1–5.2 of this roadmap only under "Not owned here", not as a supplier.
- Elaboration: `lake env lean` on `TauCetiRoadmap/HilbertModularSurfaces/Suggested.lean` gives four `declaration uses sorry` warnings (lines 86, 146, 154, 178) and nothing else. The file and the pins are unchanged since the merge base, so the signatures and the one-tactic probe were not redone.
- Changes outside the folder: only `TauCetiRoadmap/EllipticSurfacesAndUniruledness/README.md`, the folder the pull request names as its own (a downstream-consumer bullet and the rewritten "Corollaries elsewhere" paragraph; both agree with this head). The other open pull request that changes this roadmap only adds a line to `metadata.toml` here and in EllipticSurfacesAndUniruledness, and it merges cleanly.
- Pull request text: every sentence about this folder agrees with the head (the §5.1 and §5.2 citations, Convention 10, the table, the contract, the Layer 5 dependencies, `Suggested.lean` unchanged, and the cycle reason for leaving NeronModelsAndSemistableAbelianVarietiesPartII §6.1 alone).

Overlap check: read HilbertModularForms, EllipticSurfacesAndUniruledness and BianchiModularForms (closest on main; the open copies differ only in `metadata.toml`). Owners of the shared objects:
- birational invariance of `P_m`, `h^{1,0}`, `q` and `χ`: EllipticSurfacesAndUniruledness §§1.2, 1.4, cited here;
- minimal models, the Kodaira dimension and the Enriques–Kodaira table over `ℂ`: this roadmap §§5.1–5.2, which EllipticSurfacesAndUniruledness disclaims;
- Castelnuovo–Zariski: NeronModelsAndSemistableAbelianVarietiesPartII §6.1, cited by both;
- groups, cusps and forms: HilbertModularForms.

Bianchi shares nothing.

Source independence: changed passages only. 7 changed passages compared with 1 source (Assaf et al. §6.4, pp. 21–22, the only cached text on their subject): no shared wording. Largest share: Assaf et al., 44 of about 116 source mentions in the README (counted as mentions, not locator by locator). The arrangement was not compared: no layer was added, removed or reordered.

Research link: the roadmap states Hirzebruch's cusp resolution and proportionality (Hirzebruch 1973), van der Geer's invariants and level-one classification (van der Geer 1988), and the invariants Assaf, Babei, Breen, Costa, Duque-Rosero, Horawa, Kieffer, Kulkarni, Molnar, Schiavone and Voight (2023) tabulate for the LMFDB. This rests on the README's summary and references.

Scope: mainstream mathematics — the change adds no section, target or source, only citations of EllipticSurfacesAndUniruledness. The headline targets rest on Hirzebruch, L'Enseignement Math. 19 (1973); van der Geer, Springer Ergebnisse 16 (1988); and Zagier, L'Enseignement Math. 22 (1976). Zagier's venue was verified from its cached copy; the other venues are as the README cites them.

## Not verifiable

- Beauville, Theorem II.17 and Chapters V–VIII, and Hartshorne V.3, cited in §§5.1–5.2 (untouched locators): Hartshorne is settled as uncertified, and Beauville is not in the sources cache. Not opened.
- The published venue of Assaf et al. (Contemp. Math. 796, 2024): the cached arXiv v2 does not state it.

## Source issues

- **Misprint** in assaf at §6.4, printed p. 21: the list of exceptional cases puts Enriques surfaces among the possibilities for `χ = 2`, `K² = 0`; it should read K3 or honestly elliptic, since Table 1 just above gives Enriques `χ = 1`; affects nothing.

## For the human reviewers

- none
