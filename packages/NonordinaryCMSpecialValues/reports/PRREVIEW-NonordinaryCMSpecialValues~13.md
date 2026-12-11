# Review of NonordinaryCMSpecialValues (pull request #5337 at 1f9774c)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 2 changed lines since `45dc7df`. The one changed sentence, in §2.5, now derives the height-one reciprocity law from LocalExplicitReciprocity §LER.2.2 instead of from Kato's 1999 theorem directly; the formula, sign, power of `p` and factorial of the supplier's `h = 1` case agree with §2.5, but the sentence applies the supplier to every prime component, including the étale one of dimension zero at a split `p`, which the supplier's hypothesis (a one-dimensional `p`-divisible group) excludes: one finding. There are one small correction and one format note, neither blocking, and nothing is left for a human to decide.

## R01 (P2) — §2.5 applies LocalExplicitReciprocity §LER.2.2 to the étale prime component at a split `p`, which the supplier's hypotheses do not admit

An implementer of §2.5 at a split prime is told to apply the supplier's theorem to two triples and finds that one of them is not an instance of it, so the step for that component is unsupported as written. The changed sentence (README line 343) reads: "The proof applies the height `h = 1` case of LocalExplicitReciprocity §LER.2.2 … to the triples `(K′_v, G(v, 𝔭), O_𝔭)` for every place `v` of `K′` above `p` and every prime `𝔭` of `O_K` above `p`", and the next sentence says that at a split ordinary `p` one component is "étale of dimension zero". §LER.2.2 is stated "for the triple of §LER.2.1", and §LER.2.1 begins with a one-dimensional `p`-divisible group `G/O_K` whose endomorphism order acts on `Lie(G)` through its tangent embedding in `K`; its regulator has target `coLie(G)^(⊗(h+r))`, which is zero for an étale `G`. The Check of §2.5 on `y² = x³ − x`, `p = 5` gives the instance: dimensions `1` and `0`. Layer 2 is announced for every prime `p`, so the split case is in scope. Before this change the sentence cited the 1999 theorem with no hypotheses stated in the repository; now the hypotheses are stated, and they exclude the case.

The smallest change is in the sentence itself: apply §LER.2.2 only to the triples with `G(v, 𝔭)` connected, that is with `𝔭` the prime of `K` below `v` (the one through which `O_K` acts on `Lie(E) ⊗ K′_v`), and dispose of the other prime at a split `p` in a clause: there `V_𝔭E` is unramified at `v`, so `(V_𝔭E)^{⊗(−r)}(1)` is an unramified twist of `Q_p(1)` and has `Fil⁰ D_dR = 0`, the dual exponential (PadicHodgeRegulators §1.4) vanishes on that component, and `coLie(E)^{⊗ r} ⊗ Q_p`, the tensor power being over `K ⊗ K′`, has no such component either. At an inert or ramified `p` there is one prime and nothing changes.

## C01 — LocalExplicitReciprocity is a new supplier of §2.5 but the supplier contracts and the Dependencies of Layer 2 do not name it

The `*Needs:*` line of §2.5 now lists LocalExplicitReciprocity §LER.2.2, yet `## Exact supplier contracts` has no entry for that roadmap and the `### Dependencies` paragraph of Layer 2 (line 419) does not list it, so a reader of either list does not learn that Layer 2 now waits on it. Add a `### From TauCetiRoadmap.LocalExplicitReciprocity` entry saying what is used (§LER.2.2 at `h = 1`, with the hypotheses of §LER.2.1: a one-dimensional `p`-divisible group with an `O_𝔭`-action of relative height one, where the connection condition is empty and the residue field is perfect), and add `LocalExplicitReciprocity §LER.2.2` to the Dependencies of Layer 2.

## N01 — The indices of §2.5 and of §LER.2.2 differ by one

§LER.2.2 writes the formula with `r = Σ s_i`, a power `p^(−m(h+r))`, `1/r!` and derivative order `s_i + 1`; §2.5 writes `p^{−mr}`, `(r − 1)!⁻¹` and derivative order `r`. They agree for `h = 1`, `s_1 = r − 1`. Would a clause "with `s = r − 1` there" after the citation help the reader match the two?

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §2.5 formula against §LER.2.2 at `h = 1`, `s_1 = r − 1` | general `r ≥ 1`; `r = 1`; `r = 3` | supplier: sign `(−1)^0 = +1`, `p^(−m(1+(r−1))) = p^(−mr)`, `1/(r−1)!`, order `(r−1)+1 = r`, `ω^(⊗r)`; §2.5: `+`, `p^{−mr}`, `(r−1)!⁻¹`, order `r`, `ω^{⊗r}`. `r=1`: both `p^{−m}(dlog θ_m/ω)(ξ_m)·ω`; `r=3`: both `1/2` | agree | N01 |
| Coefficient class `ξ^{⊗(−r)}` against the supplier's cup | `h = 1` | supplier: symmetric monomial of degree `s_1 = r−1` in the dual frame times determinant of the dual frame (one more factor): degree `r`; §2.5: `ξ^{⊗(−r)}` | agree | none |
| Supplier hypothesis "one-dimensional" against the triples of §2.5 | inert `p`; split `p` (`y² = x³ − x`, `p = 5`) | inert: one prime, `G` connected, dimension 1, height 1 over `O_𝔭`: admitted. Split: dimensions 1 and 0; the 0 is excluded by §LER.2.1 | fails for the étale component | R01 |
| Étale component contributes zero (repair of R01) | `V` unramified, `r ≥ 1` | `D_dR(Q_p(1))` is spanned by `t⁻¹ ⊗ e` in `Fil^{−1}`, not `Fil⁰`: `Fil⁰ = 0`; unramified twist keeps this; target component of `coLie(E)^{⊗r}` over `K ⊗ K′`: 0 | both sides 0 | R01 |
| Supplier hypothesis `θ_n ∈ O(G)×` against `θ_n(z) = _aθ_E(z − ν_n)` | `f_0 = O_K`; `f_0 ≠ O_K` | `f_0 = O_K`: `ν_n = 0`, zero of order `N(a) − 1` at the origin, not a unit, but inertia at `p` then acts through all of `O_K×` (contains `−1`): good reduction fails, case excluded. `f_0 ≠ O_K`: `ν_n` of exact order `f_0`, prime to `p` and to `a`: unit | covered | none |
| Supplier's Check "relative height one: positive sign, one logarithmic derivative for `r = 0`" against §2.5 Check `r = 1` | `h = 1` | supplier `r = 0` ↔ §2.5 `r = 1`: both `+ p^{−m} dlog θ/ω` | agree | none |
| Locator "Kato 2004, proof of Proposition 15.9, pp. 258–259" for the changed sentence | KATO04 lines 5463–5527 | printed pages 258–259; `h = 1` case of the 1999 Theorem 4.3.1 applied to `(K′_v, G(v,𝔭), O_𝔭)` for all `v`, `𝔭`; result `p^{−mr}(r−1)!⁻¹…`; printed `θ_n` uses `+ν_n` (line 5490) as the README notes | supports the sentence | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.5 | LocalExplicitReciprocity §LER.2.2 | yes, in this pull request's own folder | yes for connected components; no for the étale one | R01 |
| §2.5 | PadicHodgeRegulators §§1.4, 1.7, 1.11 | yes, on main | yes: dual exponential, twists and corestriction, semilocal maps | unchanged citation |
| §2.5 | SelmerIwasawaCohomology §0.11 | yes, on main | yes: cup products and Shapiro under Kummer | unchanged citation |
| §2.5 | NeronModelsAndSemistableAbelianVarieties §5.1 | yes, on main | yes: Néron–Ogg–Shafarevich | unchanged citation |
| §2.5 | FiniteFlatGroupsAndIntegralPadicHodgeTheory R07.1.8, R07.1.9, R07.1.12–R07.1.14 | yes, on main | yes: Tate module, connected–étale sequence, formal Lie groups, dimension | unchanged citation |
| §2.5 | LubinTateFormalModulesAndQuasiCanonicalLifts §§2.1–2.2 | yes, on main | yes: finite-height torsion, π-adic Tate module | unchanged citation |

- Source locators checked against the text: 1 (KATO04, proof of Proposition 15.9, printed pp. 258–259), plus KATO04 Proposition 10.12 read for the supplier's `h = 2` shape. No target of the seeded sample lies in the changed or affected text.
- Library declarations opened: 0; the change touches no Lean declaration and `Suggested.lean` is unchanged from the merge base.
- Cross-roadmap citations resolved: 6 (table above), 5 on main and 1 in this pull request's new folder.
- Record: the head keeps all 7 layers of the README at the merge base, with no heading removed, retitled or added.
- Dependency check output: `depcheck: 28 roadmaps, 137 edges, 0 problem(s)`; no UPWARD or CYCLE line. LocalExplicitReciprocity is added by this pull request, and none of its suppliers consumes this roadmap.
- Automatic checks: all passed on this head, the targeted build of `Suggested.lean` included (run by the worker; not re-elaborated here, the file being unchanged).
- Pull request text: the sentence "`NonordinaryCMSpecialValues` uses the relative-height-one case" agrees with the head; nothing about this folder is left unstated.
- Other open pull requests: the reported conflicts are all in `TauCetiRoadmap/KatoEulerSystems/README.md`, none in this folder. Downstream use: not rerun (a review of the change).

Overlap check: read ModularIwasawaMainConjecturesPartII, InertAnticyclotomicCMMainConjecture, KatoEulerSystems; the one shared object the change touches is Kato's generalised explicit reciprocity law, owner LocalExplicitReciprocity (§LER.2.2), cited by KatoEulerSystems §3a.1 at this head and by §2.5 here; no second owner.

Source independence: changed passages only; 1 passage compared with 1 source (KATO04, proof of Proposition 15.9), none shared; the change replaces a theorem's name by a section citation. Arrangement not compared: the diff adds, removes and reorders no layer.

Research link: the roadmap proves the parity dichotomy and nonvanishing of central Hecke `L`-values in anticyclotomic towers (Rohrlich 1984, Jia 2024), Finis's divisibility theorem (2006) and the unit theorem of Burungale–Kobayashi–Ota (2021), via Kato's reciprocity law for CM characters (Kato 2004, Proposition 15.9); README summary and references.

## Not verifiable

- Kato 1999, Theorem 4.3.1 and its standing hypotheses on the triple: recorded as uncertified, no legal copy read; R01 rests on the hypotheses as LocalExplicitReciprocity §LER.2.1 states them, not on the 1999 text.

## Source issues

- none

## For the human reviewers

- none
