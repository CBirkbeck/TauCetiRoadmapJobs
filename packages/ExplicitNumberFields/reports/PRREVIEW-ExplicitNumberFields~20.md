# Review of ExplicitNumberFields (pull request #3027 at a918dfc)

**Verdict:** accepted

**Summary.** An incremental re-review of the 65 lines changed since `4a2d22f`. The one change to the roadmap's text replaces the declared gap for the norm compatibility of the Artin map by a citation of ClassFieldTheory §11.2, in the `*Needs:*` line of 0.4, the Layer 0 dependencies and the supplier contracts; that section exists on `main` and states what 0.4 uses, in a generality that covers the use. No finding; one small correction (two contracts still written as gaps, which ExplicitPrimeCounting now states) and one format note, neither blocking. Nothing is left for a human to decide beyond the final approval.

## C01 — Two supplier contracts are still written as gaps, although ExplicitPrimeCounting now states both

The supplier contracts still say "What ExplicitPrimeCounting must provide" twice (lines 3536 and 3543), with required locations §4.7 and §6.5, and the text cites `gap:explicit-mertens-second` (lines 1341, 1394, 1520, 3688) and `gap:bach-grh-smoothed-sum` (lines 2620, 2733). The text is the one on `main`, not a change of this pull request, so this does not block; but a reader is told that two inputs are owed when they are not. ExplicitPrimeCounting §4.10 now states Schoenfeld's bound `|Σ_{p ≤ x} 1/p − log log x − B| < (3 log x + 4)/(8π√x)` for `x ≥ 13.5`, and its §6.8 states Bach's two weighted sums with the same `c(p, x)` and the same `√x/20 + 3`.

The repair is the one made for the Artin map: cite ExplicitPrimeCounting §4.10 in place of the first token and §6.8 in place of the second, and turn the two contract paragraphs into contracts for those sections. Two things change with the citation. §4.10 holds under `RiemannHypothesis`, `ButheVerified`, `Schoenfeld1976Range` and *SchoenfeldMertensRange*, and §6.8 under *ZetaLogDerivRecord* (with *EulerGammaEnclosure* for the principal sum), where the contracts here name the Riemann hypothesis alone; the statements of this roadmap that use them (the Mertens lemma of the residue layer at line 1339, 3.5, 3.6, 6.4) would then carry those predicates, or say where they are discharged.

## N01 — The root-discriminant form of 0.7 could name Mathlib's `NumberField.rootDiscr`

As in the previous review: the pinned Mathlib defines the root discriminant (`NumberField.rootDiscr`, `Mathlib/NumberTheory/NumberField/Discriminant/Basic.lean`) and the pinned Tau Ceti has `TauCeti.NumberField.relDiscr_tower` (`TauCeti/NumberTheory/NumberField/Discriminant/Relative.lean`); the `*Needs:*` line of 0.7 names neither, so an implementer is not pointed to the library's carrier for `log ρ_E`.

## Previous findings

- none: the previous report, of `4a2d22f`, had no finding. Its small correction C01 is repaired: the description now says that ExplicitNumberFields gains §0.7, "citing Completed/NumberFieldArithmetic §4.2 … and §6.4 …, of which it cited no section before". Its format note N01 is not taken up and stands as N01 above.

## Verified sound

Citations of other roadmaps in the changed passages:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.4 (`*Needs:*`, line 484) | ClassFieldTheory §11.2 | yes, on `main` (README line 1452) | yes | 0.4 uses `F = K⁺`, `H` the Hilbert class field of `K⁺`, `S = ∅`, `K` the CM-field; §11.2 puts no hypothesis on `K/F` and derives that `HK/K` is unramified |
| 0.4 (`*Needs:*`, line 482) | AnalyticNumberTheoryPartI §2.7 | yes, at this head (README line 1430; untouched by this pull request) | yes | used: `ζ_K = ζ_{K⁺} L(s, η_K)` on `Re s > 1` and for the continuations; §2.7 states it for every quadratic `E/F` with the primitive quadratic ray character, ramified factors included |
| 0.4 (`*Needs:*`, line 482) | AnalyticNumberTheoryPartI §2.17a | yes (README line 1659) | yes | used: `L(1, η_K) = κ_K/κ_{K⁺} > 0`; §2.17a states `L_f(1, η) = κ_E/κ_F > 0` for every quadratic extension; `ℚ(i)`: `π/4` on both sides |
| 0.4 (`*Needs:*`, line 482) | AnalyticNumberTheoryPartI §2.22 | yes (README line 1750) | yes | used: the completion `(d_K/d_{K⁺})^{s/2} Γ_ℝ(s+1)ⁿ L(s, η_K)`; §2.22 has `Q = D_F N(𝔣_η) = D_E/D_F` and that completion for CM `E/F`; `ℚ(i)`: `Q = 4` |
| 0.4 (`*Needs:*`, line 482) | LFunctions Layer 5 | yes, on `main` (README line 898; §5.5 at line 1039) | yes | used: the carrier `PrimitiveRayClassCharacter` and that `L(s, η_K)` is entire; Layer 5 names the carrier and §5.5 proves the completed function entire for a nontrivial primitive character |
| 0.4 (`*Needs:*`, line 483) | ClassFieldTheory Layer 13 | yes, on `main` (README line 1601) | yes | used: `hilbertClassField`, `gal_hilbertClassField_equiv_classGroup` and the conductor–discriminant formula; all three are in Layer 13 |
| 0.4 (`*Needs:*`, line 484) | CyclotomicClassGroupsAndStickelberger §3.4 | yes, on `main` (README line 539) | yes | used: for abelian CM `F`, the rational `h(F)/h(F⁺) = Q_F w_F ∏_{χ odd} (−B_{1,χ}/2)`; §3.4 states exactly this; `ℚ(i)`: `4·(1/4) = 1` |
| Layer 0 Dependencies (line 775) | ClassFieldTheory §11.2 | yes | yes | same use, 0.4 |
| Supplier contracts, From ClassFieldTheory (line 3337) | ClassFieldTheory §11.2 | yes | yes | "prime to the conductor" here is "prime to each prime over a prime ramified in `H`" there (`S` the ramified primes); the same ideals |

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| ClassFieldTheory §11.2, as cited by 0.4: `(Artin_{HK/K} 𝔞)|_H = Artin_{H/F}(N_{K/F} 𝔞)` | `F = ℚ`, `H = ℚ(ζ₅)`, `K = ℚ(√5)`, `𝔓 = 2𝓞_K` (inert, `f = 2`) | left: Frobenius of `𝔓`, `ζ₅ ↦ ζ₅^{N𝔓} = ζ₅⁴`; right: symbol of `(4)`, `ζ₅ ↦ ζ₅⁴`; with `𝔓 ∩ ℤ = (2)` instead: `ζ₅²`, not in `Gal(H/K)` | agree; the norm, not the contraction, is what the contract here states | none |
| Same, degenerate | `K = F` | `HK = H`, norm the identity, both sides equal | holds | none |
| 0.4 divisibility `h_{K⁺} ∣ h_K` by the cited route | `K = ℚ(√−5)`; `K = ℚ(√10, i)`, `K⁺ = ℚ(√10)` | `1 ∣ 2`; `h_{K⁺} = 2`, `h_K = Q·1·2·2/2 = 2Q`, even | holds; norm `Cl(K) → Cl(K⁺)` onto, as §11.2 with `S = ∅` and `K ∩ H = K⁺` gives | none |
| 0.4, the contract's quantifier "every fractional ideal prime to the conductor" | `H` unramified over `K⁺` | conductor `(1)`, so every fractional ideal of `K`; §11.2 with `S = ∅` gives `idealsAway ∅` = all | covers the use | none |
| C01: Schoenfeld's bound against ExplicitPrimeCounting §4.10 | constant, range, right side | both `(3 log x + 4)/(8π√x)`, `x ≥ 13.5`, `B = mertensConstant ℚ`; `(log x + 2 log x + 4)/(8π√x)` from the two terms of the route | same statement, more hypotheses there | C01 |
| C01: Bach's lemma against ExplicitPrimeCounting §6.8 | `c(p, x)`; `x = 1` in the principal sum | both `(2/3)(1 + 2/√x + 3/x^{3/2})(1 + 5/(3 log p)) + (log x + 2)/(√x log p)`; empty sum: `1/2 ≤ 1/20 + 3` | same statement, one more predicate there | C01 |

The rows of the previous review for untouched statements stand as in the previous review, of `4a2d22f`.

- Changed passages: three in `README.md` (lines 484, 775, 3337–3340), all the same replacement; `Suggested.lean` is unchanged. `STATUS.md` and `PROGRESS.md` are generated files that came with the merge of `main` and are not part of this pull request's change to the folder (against `main` the folder changes in `README.md` only, 47 insertions and 3 deletions, all of 0.7).
- Seeded sample: none of the fifteen targets lies in a changed passage; 0.7 is unchanged since `4a2d22f`, and its two supplier sections (Completed/NumberFieldArithmetic §§4.2, 6.4) were opened again after the merge of `main`: the merge changed only declaration names of the semilocal equivalence there, not those sections.
- Cross-roadmap citations resolved: ClassFieldTheory §11.2 (three places), ExplicitPrimeCounting §§4.7, 4.10, 6.8 (for C01), the citation of 0.7 from ThetaChainsOnDefiniteUnitaryGroups 2.6.
- Record: no layer or item removed or renumbered since `4a2d22f`; the only item this pull request adds to the roadmap is 0.7.
- Dependency check: `depcheck: 28 roadmaps, 131 edges, 0 problem(s)`; no UPWARD or CYCLE line. ClassFieldTheory is on `main`.
- Elaboration of `TauCetiRoadmap/ExplicitNumberFields/Suggested.lean`: 16 `sorry` warnings, no error. The automatic checks all passed at this head; they note the bare `import Mathlib` (form only) and the two gaps of C01 as present on `main`.
- Pull request text: the description's sentence on this folder (it gains §0.7, citing Completed/NumberFieldArithmetic §§4.2 and 6.4) agrees with the head; the title needs no change for this folder; the merge-order block places this pull request before the one other open pull request that changes the folder, and the two merge cleanly. No file outside the pull request's own folders is changed.
- Headline theorems and the downstream-use check: unchanged by the diff and not repeated (incremental re-review).

Overlap check: read ClassFieldTheory (§11.2, its consumers list and scope) and ExplicitPrimeCounting (§§4.7, 4.10, 6.8) on `main`, and the lists of closest roadmaps (ExplicitZetaBounds, GeneralizedRiemannHypothesisFromWindowBounds, ExplicitPrimeCounting, AnalyticNumberTheoryPartI); nothing shared. The norm compatibility of the Artin map is stated in ClassFieldTheory §11.2 alone, which names ExplicitNumberFields as its consumer; this roadmap only cites it. The search over the heads of the other open pull requests could not be run (the search tool failed on a stale reference), so ownership of the changed passage was checked against `main` and this head only.

Source independence: changed passages only: 1 passage (the contract paragraph for ClassFieldTheory §11.2) compared with 1 text, the supplier's own section; it restates the supplier's statement in one sentence and cites no source; no layer added, removed or reordered, so the arrangement was not compared.

Research link: The roadmap makes explicit the analytic theory of number fields (ideal counts, zero-free regions, class-number and Chebotarev bounds: Kadiri 2012, Louboutin 2000–2017, Garcia–Lee 2022, Kadiri–Ng–Wong 2019); 0.7 is Serre's 1981 discriminant bound, the input of his effective Chebotarev applications. Rests on the README's summary and references and on `serre1981` §§1–2.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
