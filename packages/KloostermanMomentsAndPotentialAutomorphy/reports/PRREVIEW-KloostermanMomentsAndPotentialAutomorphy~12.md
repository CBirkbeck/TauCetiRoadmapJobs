# Review of KloostermanMomentsAndPotentialAutomorphy (pull request #4629 at ff00df2)

**Verdict:** accepted

**Summary.** An incremental re-review of the 41 lines changed since `279a23c`. The change repairs three of the previous review's small corrections: the local constants of Weil–Deligne representations now cite ArtinRepresentations §2.4, which is on `main` and states what is used; the stationary-phase contract now admits only parts of slope greater than one; and the two remaining layer citations name §AG2.6.27, with an entry for this roadmap in the description. There is no finding. One small correction (the six supplier gaps the roadmap already had on `main`) and one format note remain, neither blocking; nothing is left for a human to decide.

## C01 — Untouched text: README.md declares six supplier gaps that it already had on `main`

Each is a statement of this roadmap that rests on a contract no supplier states:

- gap:toric-exponential-sum-hodge-bound and gap:toric-exponential-sum-ordinarity, used in §1.7 (lines 532–560), with contracts on PadicDifferentialEquationsAndRigidCohomology Layer RD.6 (lines 2812, 2825);
- gap:irregular-stationary-phase, used in §§4.1 and 5.4 (lines 1044, 1065, 1267, 1288), with its contract on MixedHodgeModulesAndIrregularHodgeTheory (line 2878; this pull request corrected the slope clause of that contract and did not introduce the gap);
- gap:nori-weight-filtration, used in §§4.4 and 7.4 (lines 1146, 1773), with its contract on MotivesAndAlgebraicCycles (line 2963);
- gap:higher-thickness-picard-lefschetz, used in §9.1 (lines 2043, 2060), with its contract on PadicDifferentialEquationsAndRigidCohomology §RD.7.20 (line 2806);
- gap:orthogonal-motive-root-number, used in §11.3 (lines 2395, 2407), with its contract on MotivesAndAlgebraicCycles (line 2968).

The repair belongs in a separate pull request: state each one in its supplier as a new section at the end of the named layer and cite it from here, or state it in this roadmap if it is special to it.

## N01 — In the proof sketch of the slope theorem (line 2328), "its Layer AG2.5" has §AG2.6.27 as its antecedent

"AutomorphicGaloisRepresentationsPartII Layer AG2.5" would read unambiguously.

## Previous findings

The previous report (of `279a23c`, accepted) had no finding; its small corrections and format note stand as follows.

- C01 — repaired: the Check of §11.2 ends "the input is AutomorphicGaloisRepresentationsPartII §AG2.6.27", the scope bullet reads "§AG2.6.27 owns local–global compatibility at the coefficient prime", and the description has an entry for this roadmap; Layer AG2.5 stays a layer citation, as the description's general rule allows.
- C02 — not repaired: the six `gap:` tokens and their "must provide" contracts stand (C01 above; text of `main`).
- C03 — repaired: the contract reads "together with parts of slope greater than one", which excludes the slope-`1/2` counterexample.
- C04 — repaired: §§10.3 and 11.2, their *Needs* lines, the Dependencies of Layers 10 and 11, Scope and ownership and a new contract subsection cite ArtinRepresentations §2.4 for Weil–Deligne constants; ArithmeticGaloisRepresentations §2.7 is kept for characters and `∞`.
- N01 — not repaired: line 2328 still reads "and its Layer AG2.5 does the same at `ℓ ≠ 2`" (N01 above).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| §11.2, equal epsilon factors of `r_{k,ℓ}` and `r_{k,ℓ}^{ss}` (sketch changed) | `N = 0`, nonsplit unramified extension of `χ` by `χ` | `ε₀` multiplicative: `ε(χ)²` both sides; monodromy factor `det(−Φ | 0) = 1` both sides | holds |
| same, negative control | `Sp(2)` filtered by `ker N` | `V`: factor `det(−Φ | V/ker N) = −qα`; graded (`N̄ = 0`): `1`; graded has weights differing by 2, not pure | excluded by purity hypothesis |
| same, what the equality needs of the suppliers | read both | ArtinRepresentations §2.4: multiplicative in exact sequences, factor `det(−r(Φ) | V^I/(ker N)^I)`; ArithmeticGaloisRepresentations §2.6: `rank N^k = rank N̄^k`, `ker N` induces `ker N̄` | both inputs stated |
| §10.3, constants at primes from ArtinRepresentations §2.4 (changed) | `k = 6`, `p = 3` | eigenvalue on `V/ker N`: `3·(−27) = −81`; `det(−3^{−s}(−81)) = 3^{4−s}`; stated `p^{u_p((k+2)/2−s)} = 3^{4−s}` | agree |
| §10.3, constant at `∞` from ArithmeticGaloisRepresentations §2.7 (changed) | `k = 3` | §2.7: `sgn` gives `i`, `ψ(−x)` multiplies by `χ(−1)`; `sgn(−1)·i = −i = (−i)^{(9−1)/8}`; ArtinRepresentations conventions: `W(sgn) = i` for `e^{2πix}` | agree |
| Contract entry for ArtinRepresentations §2.4 (new), Weil–Deligne relation | geometric `Φ` | supplier: `r(w)Nr(w)⁻¹ = |w|N`, `|Φ| = p⁻¹`; entry: `r(Φ)Nr(Φ)⁻¹ = p⁻¹N` | agree |
| Stationary-phase contract (changed) | `M = π_+E^x ⊕ E^t`, `π(x) = x²`; `M = E^{t²}` | slope `1/2`: transform singular at `τ = 0`, now excluded; slope `2`: transform `E^{−τ²/4}`, smooth on `𝔸¹`, no `c_i` | holds as restricted |

The rows for the untouched statements stand as in the previous review, of `279a23c`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §10.3 (theorem and *Needs*, changed) | ArtinRepresentations §2.4 | yes, on `main` ("Higher-rank local constants and local root numbers"); that README is identical at this head | yes: `ε(V, ψ, dx)` for complex Weil representations of a `p`-adic field, any `ψ` and `dx`, and the Weil–Deligne extension | new supplier, on `main` |
| §10.3 (*Needs*) | ArithmeticGaloisRepresentations §§2.7, 3.3 | yes, on `main` | yes: character constants, real constant `i^b`, measure and additive-character scaling (§2.7); Weil–Deligne conductor (§3.3) | §2.7 now cited for characters and `∞` only |
| §11.2 (sketch and *Needs*, changed) | ArtinRepresentations §2.4 | yes | yes: multiplication in exact sequences | — |
| §11.2 (*Needs*, changed) | ArithmeticGaloisRepresentations §§2.5–2.6, 3.3, 5.3 | yes | yes: §2.6 "Purity from a pure graded" gives purity, equal `L`-factor and `ker N` inducing `ker N̄` | §2.7 dropped from the list; nothing in §11.2 cites it |
| §11.2 (Check, changed) and Scope (changed) | AutomorphicGaloisRepresentationsPartII §AG2.6.27 | yes, as the previous review read it | yes | — |
| §11.2 (*Needs*, changed line; citation unchanged) | ModularityAndLanglandsExtensions §§2.42–2.43, 2.49 | yes, at this head (the pull request changes that README elsewhere, not these sections) | yes: §2.43 proves `ExtremelyRegularIrreducibility n` for every `n ≥ 2`, the premise of §AG2.6.27; §2.42 gives simultaneous potential automorphy, §2.49 strict purity with bad-place Weil–Deligne data | — |
| §11.2 (*Needs*, changed line; citation unchanged) | PadicHodgeTheory §§3.2, 5.3 | yes, at this head | yes: §5.3 gives `D_pst` as the union of the `D_st,L`, with exactness, restriction and base change; §3.2 the sign dictionary for Hodge–Tate weights | — |
| §11.2 (*Needs*, changed line; citation unchanged) | NoncommutativeAndEquivariantIwasawa §F.6.3 | yes, on `main`; identical at this head | yes: `deRham_iff_potentiallySemistable` for every finite-dimensional continuous representation over every `p`-adic field, `p = 2` included | — |
| §11.2 (*Needs*, changed line; citation unchanged) | FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.3.2–R07.3.3 | yes, on `main`; identical at this head | yes: `isWeaklyAdmissible_iff_polygon` (Newton on or above Hodge, §R07.3.2) and `dSt_isWeaklyAdmissible` for semistable `V` (§R07.3.3) | — |
| contract list (new subsection) | ArtinRepresentations §2.4; ArithmeticGaloisRepresentations §2.7 | yes | yes: agreement with the scalar Tate constant on lines is the supplier's third axiom | — |

- Change since `279a23c`: 40 lines of `README.md` (citations in §§10.3 and 11.2, two Dependencies lines, Scope, two contract entries, one new contract subsection) and `core = true` in `metadata.toml`, which is `main`'s line brought in by the merge. Against the merge base the folder differs by 50 lines of `README.md`; no heading, layer, item or Lean declaration removed or renamed.
- Cross-roadmap citations resolved on `main`: ArtinRepresentations §2.4 (README lines 478–555), ArithmeticGaloisRepresentations §§2.6 and 2.7; ArithmeticGaloisRepresentations itself assigns the higher-rank constants and their Weil–Deligne extension to ArtinRepresentations §2.4.
- Seeded sample: of the fifteen targets none is changed; §11.1 is cited by the changed sketch of §11.2 and stands as previously read. No source locator is added or changed.
- Elaboration with `lake env lean`: five "declaration uses `sorry`" warnings and nothing else; `Suggested.lean` and the pins are unchanged since `279a23c`.
- Automatic checks: all passed (one note on form, the bare `import Mathlib`; six inherited gaps, C01).
- Dependency check: `depcheck: 115 roadmaps, 538 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`.
- Overlaps: no other open pull request changes this folder; no id cited here is dropped by an open pull request, and this pull request drops none. The ids this pull request adds to ReductiveGroups and SchemeAndStackFoundations belong to other folders' reviews.
- Filed text: none found.

Overlap check: read KloostermanSheavesAndBesselIsocrystals, MixedHodgeModulesAndIrregularHodgeTheory, PadicDifferentialEquationsAndRigidCohomology; nothing shared by the change. Local constants of Weil–Deligne representations are owned by ArtinRepresentations §2.4, those of characters by ArithmeticGaloisRepresentations §2.7 (scope bullet, lines 2665–2669).

Source independence: changed passages only. 6 passages (the theorem sentence and *Needs* line of §10.3, the sketch and *Needs* line of §11.2, the new contract subsection, the stationary-phase contract) compared with 1 source (FSY §5.3.1 and Lemma 5.40); they are citations of other roadmaps and share no wording with it. Largest share FSY (62 of 70 parenthesised locators, as counted in the earlier review of the same text). No layer was added, removed or reordered, so the arrangement was not compared.

Research link: the roadmap proves the theorems of Fresán–Sabbah–Yu (2018) on the motives, Hodge numbers and functional equations of the `L`-functions of symmetric-power moments of Kloosterman sums, by potential automorphy, after Yun (2013). The changed citations supply the local constants behind FSY §5.3 and Lemma 5.40. Rests on the README summary and on FSY.

Scope: mainstream mathematics — number theory; the headline targets are in Fresán–Sabbah–Yu, Duke Math. J. 171 (2022), and Yun, Compositio Math. 151 (2015), venues read from the DOIs the manifest records; no cited author matches the pull request's author; the diff adds no target.

## Filed text

Filed text: none found.

## Not verifiable

- The kinds given in the pull request's fingerprint-change record: the fingerprint report could not be made at this head, so they were not compared.

## Source issues

- none

## For the human reviewers

- none
