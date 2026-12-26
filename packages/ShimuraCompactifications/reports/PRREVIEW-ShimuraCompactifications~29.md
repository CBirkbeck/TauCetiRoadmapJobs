# Review of ShimuraCompactifications (pull request #9232 at 313ea79)

**Verdict:** accepted

**Summary.** An incremental re-review of the 11 lines changed since `54f5ea6`, and of the pull request's title and description against this head. The three small corrections of the previous review are repaired: §0.22 now limits "no new carrier" to the ring and names the functions `P → N` as the carrier of `N[[P]]` (checked at the pin: Mathlib's type does not form over a module), the ownership paragraph names Mathlib as the source of the carrier and semiring structure, and the description lists every changed passage. Accepted with no finding and no small correction; two format notes carried over, not blocking; nothing is left for a human to decide.

## N01 — §0.22's *Needs:* line omits `TotalAddMonoidAlgebra`, the section's carrier

The Mathlib part of the line (from line 813) lists `Finset.HasAntidiagonal`, `AddMonoidAlgebra` and the other names the section uses, but not the type the section is built on; it is named only at lines 649, 4890 and 4981. Add `TotalAddMonoidAlgebra` with `TotalAddMonoidAlgebra.coeff_mul` and `TotalAddMonoidAlgebra.semiring`, as the `### From Mathlib` entry does.

## N02 — §0.22 gives Mathlib names without their namespace

`coeff_mul`, `ext`, `coeff_single`, `single_mul_single`, `ofCoeff`, `coeffEquiv`, `nonUnitalSemiring` and `semiring` (lines 653–660 and 686–688) are all `TotalAddMonoidAlgebra.*`. A bare `coeff_mul` stands a few lines from `MvPowerSeries.coeff_mul`, so a search for it finds the wrong lemma first.

## Previous findings

The previous review had no finding (R); its small corrections and format notes are accounted for here.

- C01 — repaired: "with no new carrier for the ring"; "Mathlib's type needs a semiring of coefficients, so it does not carry `N[[P]]`, whose carrier is these functions" (lines 661–665).
- C02 — repaired: "(its carrier and semiring structure are Mathlib's `TotalAddMonoidAlgebra`), with its commutative ring and algebra structures, the modules of series with coefficients in a module" (lines 4889–4891).
- C03 — repaired: the description now reads "§0.22 changes, with its entry under `### From Mathlib` in the supplier contracts and one sentence of the **Owned here.** paragraph", which is the whole change against the base.
- N01 — not repaired: the *Needs:* line is unchanged; written again above.
- N02 — not repaired: the bare names are unchanged; written again above.

## Filed text

Filed text: none found.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.22 (changed): Mathlib's type needs a semiring of coefficients, so it does not carry `N[[P]]` | `R` a commutative ring, `N` an `R`-module; elaborated at the pin | `TotalAddMonoidAlgebra : (R : Type) → Type → [Semiring R] → Type`; `TotalAddMonoidAlgebra N P` fails: "failed to synthesize Semiring N" | true | none |
| 0.22 (changed): `N[[P]]` is the functions `P → N` with `R[[P]]` acting by convolution | `P = {0}`; `P = ℕ`, `R = ℤ`, `N = ℤ/2` | `P = {0}`: `(f·n)(0) = f(0)n(0)`, the module `N` over `R`. `P = ℕ`: `(e_1·1̄e_0)(1) = 1̄`, `(e_1·1̄e_0)(0) = 0`; `(2e_0·1̄e_0)(0) = 0` | consistent | none |
| 0.22 (changed): "no new carrier for the ring"; Mathlib lacks the commutative ring, algebra and module structures | instance search at the pin, `R` a commutative ring, `P` with antidiagonals and decidable equality | `Semiring R⟦P⟧` found; `CommSemiring R⟦P⟧` and `Module R R⟦P⟧` not synthesized | true | none |
| Owned here (changed): carrier and semiring structure are Mathlib's; the roadmap owns the commutative ring and algebra structures and `N[[P]]` | the same instance searches; §0.22's API | `TotalAddMonoidAlgebra.semiring` needs `AddMonoid`, `HasAntidiagonal`, `DecidableEq`; the three owned structures absent at the pin and asked for in 0.22 | agrees with 0.22 | none |
| 0.22: product is `coeff_mul` (cited by the changed text) | elaborated signature | `(x * y).coeff m = ∑ p ∈ antidiagonal m, x.coeff p.1 * y.coeff p.2`; `(single m r).coeff = Pi.single m r` | true | none |
| 8.55 (the one Lean statement, untouched) | elaboration at this head | one `sorry` warning at line 46, nothing else | unchanged | none |

The rows of the previous review, of `54f5ea6`, for the untouched statements stand as they are there.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.22 | ScatteringDiagrams §0.3 | yes, on main | yes | filtered algebras and their completions, used by `limit`; citation unchanged |
| 0.22 | ScatteringDiagrams §0.1 | yes, on main | yes | positive degree data; citation unchanged |
| 0.22 | ScatteringDiagrams §4.1 | yes, on main | yes | names `R[[Q]]` as the §0.3 completion and `Q = P` as the degree completion; citation unchanged |

- Library declarations opened at the Mathlib pin: `TotalAddMonoidAlgebra`, `.coeff_mul`, `.coeff_single`, `.semiring` by `#check`; four instance searches, three failing as the README says.
- Tau Ceti pin: `TauCeti/Algebra/PositiveDegrees` exists; `TauCeti/Algebra/TotalMonoidAlgebra` does not, so the suggested home is a proposal and no *In Tau Ceti:* line is owed.
- Record: 10 layers at the merge base and at the head; no heading removed, retitled or added; no Lean declaration changed. Nothing outside the folder changes besides the pull request's own fingerprint record.
- Fingerprint: one unit, §0.22, recorded `strengthened` and read so; the API moves to another carrier, so the kind is right. Its note now also describes the carrier of `N[[P]]`.
- Automatic checks: every check of the gate passed; `depcheck: 155 roadmaps, 817 edges, 0 problem(s)`; `sections: 0 finding(s) against 7d33d4c85bb8`; no supplier gap. `Suggested.lean` elaborates with the one `sorry` warning.
- Pull request text: title and description read against the 40-line change from the merge base: three changed passages named (§0.22, `### From Mathlib`, **Owned here.**), no heading or declaration removed, no supplier added or dropped; the old name `TauCeti.AddMonoidPowerSeries` occurs on main only in this README, as the description says. No sentence contradicted by the head.
- Seeded sample: none of the fifteen sampled targets lies in the changed passages. `metadata.toml`: `topic = "math.AG"`, `core = true`.
- Filed text: none found.

Overlap check: read AutomorphicBundles, PerfectoidShimuraVarieties, AbelianSchemesAndArithmeticModuli; nothing shared with the changed passages (the carrier is Mathlib's, the API on it this roadmap's). The other open pull request that touches this roadmap merges cleanly with this head.

Source independence: changed passages only. Two passages (the sentences on the carrier in §0.22, the ownership sentence) compared with one text, the docstrings of Mathlib's `TotalMonoidAlgebra/Defs.lean`; nothing shared beyond declaration names; the change cites no literature source. Largest share of the README's locators: [Lan], by an earlier review's rough count 66 of 217. Contents not compared: the change adds, removes and reorders no layer.

Research link: §0.22's series rings are the completed local rings of the toric boundary charts (0.23) from which the toroidal compactifications of Pink (1990) and Lan (2013) are glued, and the rings holding Hilbert `q`-expansions (8.59). Rests on the README's Summary and §§0.23 and 8.59.

Scope: mainstream mathematics — headline targets in Pink (Bonner Mathematische Schriften 209, 1990), Lan (London Math. Soc. Monographs 36, Princeton University Press, 2013) and Madapusi Pera (Ann. Sci. Éc. Norm. Supér. 52, 2019); venues from the README's references, the last checked in an earlier review; the change adds no target or source.

## Not verifiable

- The fifteen targets of the seeded sample lie in untouched text the change does not affect; their locators were not opened in this re-review. §0.22 cites no literature source.
- The description's statement that the suggested home is a file a library commit opened: the pinned Tau Ceti has no `TauCeti/Algebra/TotalMonoidAlgebra`, and a later library commit was not read.
- The venues of Pink and Lan were taken from the README's references; the publishers' pages were not opened.

## Source issues

- none

## For the human reviewers

- none
