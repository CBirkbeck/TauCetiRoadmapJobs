# Review of AnticyclotomicLocalUnits (pull request #4811 at c8fbd94)

**Verdict:** accepted

**Summary.** An incremental re-review of the 8 lines changed since `e2faae5`, and a check of the pull request's title and description against this head. The four changed passages repoint the norm on principal units to LocalFieldsRamification §0.2 and their pro-`p` property to `TauCeti.unitFiltration_one_isProP`; both resolve, state what is used, and the new sentence `φ(1)=1` in the supplier contract is correct for the totally ramified degree-`p²` steps of the tower. The title and description agree with the head. Accepted, with no finding, no small correction and two format notes carried over from the previous review; nothing is left for a human to decide.

## N01 — §4.1 calls one supplier section by two labels

The route of §4.1 (line 538) and Scope and ownership (line 1078) cite ImaginaryQuadraticClassNumber “§2.3”, while the *Needs:* line (line 547) and the Layer 4 Dependencies line (line 623) say “H1.3, H2.1–H2.3”. Both resolve through that roadmap's “Former numbering” item; its present numbers in all four places would read as one citation.

## N02 — Untouched text: README, throughout: locators into a text extraction

Locators of the form “BKO21 line 339” (58 lines of the README carry one) stand beside the theorem and printed-page locators. A reader holding the published article cannot resolve them; the theorem and page locators already there suffice.

## Previous findings

- The previous review, of `e2faae5`, had no finding (no R01).
- C01 — repaired: the description no longer announces a conflict with #5059; its remaining sentence on this README names only #4628 and #4629.
- C02 — repaired: the *Needs:* line of §0.2 (line 94), the Layer 0 Dependencies (line 168), Scope and ownership (line 1071) and the contract (line 1102) cite “LocalFieldsRamification §0.2; `TauCeti.unitFiltration_one_isProP`”; “Layers 0–3” is gone.
- N01 — not repaired: lines 538, 547, 623 unchanged; written again above.
- N02 — not repaired: 58 lines still carry a `line N` locator; written again above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Contract (line 1102): `N(U(L,i))⊆U(K,⌊φ_(L/K)(i)⌋)`; for `Φ_(n+1)/Φ_n`, `φ(1)=1`, so `N(P_(n+1))⊆P_n` | `Φ_n=Φ(F[π^(n+1)])`, p=5, n=0: degree 25, totally ramified, abelian; contrast the tame step `Φ_0/Φ`, degree 24 | Wild step: `G_0=G_1=G`, `φ(1)=∫_0^1 dt/[G_0:G_t]=1`, floor 1. Tame step: `G_1=1`, `φ(1)=1/24`, floor 0, so §0.2 alone gives only `U(Φ,0)` | True as written: the sentence is confined to the steps `Φ_(n+1)/Φ_n`, where LocalFieldsRamification §0.2's Galois hypothesis holds | none |
| §0.2 *Needs:* pro-`p` of `P_n` via `TauCeti.unitFiltration_one_isProP` | K with residue field `𝔽_25`; hypothesis `ringChar 𝓀[K] = p` | declaration gives `IsProP p (unitFiltration K 1)` with p=5; ProfiniteArithmetic §1.3 then gives the `ℤ_5`-power on it | covers the use (continuous `ℤ_p`-scalars on principal units) | none |

The rows of the previous review for the untouched statements stand as in that review, of `e2faae5`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.2 | LocalFieldsRamification §0.2 | yes, on main (completed), “The unshifted norm inclusion” | yes: for finite Galois `L/K`, `N(U(L,i))⊆U(K,⌊φ(i)⌋)` for every natural `i` | used at `i=1` on totally ramified abelian steps of degree `p²` |
| §0.2 | PadicMeasuresIwasawaAlgebras §§4.2–4.5, 5.2, 5.3 | yes, at this head (this pull request adds §2.13 only) | yes, as in the previous review: Λ-module structure, projectors, coordinate; compact inverse systems; finite free coefficient extension of inverse limits | unchanged citation |
| §0.2 | ProfiniteArithmetic §1.3 | yes, on main (completed), “The `ℤ_ℓ`-power on a pro-`ℓ` group” | yes: `TauCeti.IsProP.padicPow` | used at ℓ=p |

- Library declarations opened at the pin: 4. `TauCeti.unitFiltration_one_isProP` and `TauCeti.isProP_unitFiltration_succ` (`TauCeti/NumberTheory/LocalField/UnitFiltration/ProP.lean`), `TauCeti.unitFiltration` and `TauCeti.unitFiltration_one` (`TauCeti/NumberTheory/LocalField/UnitFiltration/Basic.lean`).
- Cross-roadmap citations resolved: 3 rows above; LocalFieldsRamification has Layers 0–2 and its `### From Tau Ceti` contract names `TauCeti.unitFiltration_one_isProP` among the unit declarations, as the new Scope and contract sentences say.
- Source locators: the changed passages carry none; the seeded sample does not fall in them (§0.2's statement is untouched).
- Pull request text: the title and the whole live description were read against this head and the folder's 32-line change against `main`. The paragraph on this roadmap (the four places, §0.2, the declaration, “it has Layers 0–2”) matches lines 94, 168, 1071 and 1102; the description names AbelianVarietiesOverFiniteFields §4.6 as this roadmap's new supplier, the two gap tokens replaced by citations, and the conflicts with #4628 and #4629 including the Layer 0 paragraph; “Every cited roadmap is on `main`” holds. Nothing contradicted, nothing left unstated.
- Record: no layer or item of the README at the merge base is removed or retitled; one contract heading gains a second supplier's name, as before. No file outside the folders the pull request names as its own is changed.
- Overlap check: read InertAnticyclotomicCMMainConjecture, LubinTateFormalModulesAndQuasiCanonicalLifts, ModularIwasawaMainConjecturesPartII; nothing shared. The change adds citations only and no owned object; no cited id is dropped by an open pull request.
- Dependency check, run as prescribed: `depcheck: 28 roadmaps, 135 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks at this head: all pass (one note on the bare `import Mathlib`, not a remark). Elaboration of `TauCetiRoadmap/AnticyclotomicLocalUnits/Suggested.lean`: exit 0, `sorry` the only warning (line 62, `exists_auxiliaryQuadraticField`, unchanged).

Source independence: changed passages only; 4 passages compared with 1 text (LocalFieldsRamification §0.2 and its contracts, a roadmap, not a source), none shared; the changed passages cite no source; largest share BKO21; contents not compared, since no layer is added, removed or reordered.

Research link: the roadmap's end theorem is Rubin's conjecture (Rubin, 1987) on the signed decomposition of anticyclotomic local units at an inert prime, proved by Burungale, Kobayashi and Ota (2021); InertAnticyclotomicCMMainConjecture on main builds on it. Rests on the README's Summary and BKO21 §§3, 5.

## Not verifiable

- Wiles78 and Kato93: settled as uncertified; no changed passage cites them.
- The description's account of the conflicts with #4628 and #4629 was not recomputed by trial merges against their present heads; that the two pull requests conflict with this one in this README is confirmed by the overlap computation at their heads.

## Source issues

- none

## For the human reviewers

- none
