# Review of IntegralIwasawaTheory (pull request #6636 at b8ec3cd)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 8 lines changed since `6f70bdc`. The previous review had no finding; its small correction and its format note are both repaired: the statement paragraph of §7.1 and the supplier contract "Local tower and p-adic powers" no longer cite LocalFieldsRamification, and the `*Needs:*` line of §7.1 and the Dependencies of Layer 7 now name the four Tau Ceti declarations, all of which exist at the pin and cover what §7.1 uses. No finding, no small correction, no format note; nothing is left for a human to decide.

## Previous findings

- C01 — repaired: §7.1 now reads "using the Tau Ceti declarations listed below and LocalGaloisGroups Layer 0"; the supplier contract reads "The Tau Ceti declarations listed in §7.1 supply the valuation, unramified Frobenius and Eisenstein integral bases." No citation of LocalFieldsRamification remains in the README.
- N01 — repaired: both lines name `TauCeti.frobeniusAlgEquiv`, `TauCeti.IsTotallyRamified.isEisensteinAt_minpoly`, `TauCeti.isTotallyRamified_of_eisenstein_adjoin_eq_top` and `TauCeti.IsTotallyRamified.integralPowerBasis`.

(The previous report had no finding R01, R02, ….)

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §7.1 (changed sentence and `*Needs:*`): `O_{E_a}=O[ζ_{p^a}]` from the named Eisenstein declarations | E=ℚ_3, a=1; E=ℚ_2, a=1; E unramified, any a | p=3: minpoly of π_1 is X²+3X+3, Eisenstein, e=2, basis 1,π_1. p=2: π_1=−2, e=1, basis {1}. Unramified E: 𝓂=(p), Φ_{p^a}(X+1) Eisenstein, e=φ(p^a) | `isTotallyRamified_of_eisenstein_adjoin_eq_top` then `IsTotallyRamified.integralPowerBasis` give powers of π_a; ζ=1+π_a gives O[ζ] | none |
| §7.1: relative basis `1,ζ_{p^{a+1}},…,ζ_{p^{a+1}}^{p−1}` from level a+1 to a | p=3, a=1; general p, a≥1 | π_{a+1} is a root of (1+X)^p−1−π_a over O_{E_a}: constant −π_a of valuation 1, middle coefficients divisible by p, degree p=e | Eisenstein; the same two declarations apply over K=E_a | none |
| §7.1 `*Needs:*`: σ arithmetic p-Frobenius on unramified O, now `TauCeti.frobeniusAlgEquiv` | K=ℚ_p, L=E; E=ℚ_p | at the pin `frobeniusAlgEquiv : L ≃ₐ[K] L` under `[IsUnramified K L]`; on Teichmüller lifts a↦a^q, q=#𝓀[K]=p; E=ℚ_p gives the identity (Σ=id in the README) | arithmetic direction, matches | none |
| Layer 7 Dependencies and supplier contract "Local tower and p-adic powers" (changed) | compared with §7.1 `*Needs:*`, input by input | the same six Tau Ceti names on lines 1088 and 1197; line 2057 names valuation, Frobenius, Eisenstein bases (Tau Ceti) and the tower (LocalGaloisGroups Layer 0) | the four places agree | none |

The rows of the previous review for untouched statements stand as in the previous review, of `6f70bdc`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §7.1 | PadicMeasuresIwasawaAlgebras §§2.2, 2.4 | yes | yes | unchanged citation |
| §7.1 | PadicMeasuresIwasawaAlgebras §4.3 | yes | yes | unchanged citation |
| §7.1 | LocalGaloisGroups Layer 0 | yes (completed roadmap), `## Layer 0: the arithmetic carrier and intrinsic invariants` | yes: p-power roots of unity, irreducibility of `Φ_{p^n}` over `ℚ_p`, local cyclotomic character | now the only roadmap cited for the tower |
| Layer 7 Dependencies | LocalGaloisGroups Layer 0 | yes | yes | as above |
| Layer 7 Dependencies | ProfiniteArithmetic §1.3 | yes (completed roadmap) | yes | unchanged citation |
| Layer 7 Dependencies | PadicMeasuresIwasawaAlgebras §§1–5 | yes | yes | unchanged citation |
| Supplier contract "Local tower and p-adic powers" | LocalGaloisGroups Layer 0; ProfiniteArithmetic §1.3 | yes | yes | LocalFieldsRamification no longer cited |

- Source locators checked against the text: 0; none of the seeded sample falls in the changed passages (all in §7.1, the Dependencies of Layer 7 and one supplier-contract paragraph), which carry no source locator.
- Library declarations opened at the pin: 6 (`TauCeti.normalizedValuation` in `TauCeti/NumberTheory/LocalField/NormalizedValuation.lean`; `TauCeti.IsUnramified` in `.../LocalField/Unramified/Basic.lean`; `TauCeti.frobeniusAlgEquiv` in `.../LocalField/ResidueCorrespondence.lean`; `TauCeti.IsTotallyRamified.isEisensteinAt_minpoly` and `TauCeti.isTotallyRamified_of_eisenstein_adjoin_eq_top` in `.../LocalField/Eisenstein/TotallyRamified.lean`; `TauCeti.IsTotallyRamified.integralPowerBasis` in `.../LocalField/Monogenic.lean`).
- Cross-roadmap citations resolved: 7 (table above); a search of the README for LocalFieldsRamification returns nothing.
- Record: no layer, heading or Lean declaration removed, added or retitled (13 layers at the merge base and at the head).
- Dependency check: `depcheck: 37 roadmaps, 146 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean` (unchanged by the pull request): 16 warnings, all `declaration uses sorry`, no error.
- Pull request text: the title and the description's sentences that bear on this folder (native declarations cited where the LocalFieldsRamification layers were retired; no target and no statement added) agree with the head, now in all four places.
- Overlap check: read EulerSystemsCyclotomicMainConjecture, CyclotomicClassGroupsAndStickelberger, SelmerIwasawaCohomology; nothing shared in the changed passages. Four other open pull requests change this roadmap and all merge cleanly with this one.

Source independence: changed passages only; 3 passages compared with 0 sources (the changed lines name library declarations and suppliers, with no source wording); arrangement not compared, since the diff adds, removes and reorders no layer.

Research link: the roadmap states integral cyclotomic Iwasawa theory (Ferrero–Washington, Sinnott's index, Coleman interpolation, the Mazur–Wiles and Wiles formulations of the main conjecture) as in Sharifi's lecture notes, Rodrigues Jacinto–Williams, Neukirch–Schmidt–Wingberg and Kurihara; this rests on the README's own source list.

## Not verifiable

- Untouched text, §7.1: the Sharifi locators (Proposition 5.4.6, Theorem 5.4.9, Definition 5.4.12, Corollary 5.4.13, pp. 144–147) are given for the 189-page version the References name; the copy available is a 184-page version in which Coleman theory is §5.5, so the numbering of the cited version could not be read (as in the previous review).

Automatic checks set aside as false positives: the three files under `goals/` reported as changes outside the roadmap folders (the GRH and LMFDB item lists and the diagnostics list beside them) are regenerated from the roadmaps' dependency lines, as the description states; they are no hand edit outside the folders.

## Source issues

- none

## For the human reviewers

- none
