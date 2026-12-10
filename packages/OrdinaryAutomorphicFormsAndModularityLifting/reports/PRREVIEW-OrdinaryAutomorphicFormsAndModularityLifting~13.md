# Review of OrdinaryAutomorphicFormsAndModularityLifting (pull request #5162 at bc4bcb9)

**Verdict:** accepted

**Summary.** An incremental re-review of the 14 lines changed since `e0866ca`, with the title and description read against this head. The three small corrections of the previous review that concerned this pull request's own text are repaired correctly (the pins, the two guides to Layer 2, the identification of `correctedE2 q`), and the repairs introduce nothing wrong; the description states every change the head shows. There is no finding; one small correction and three format notes, all in untouched text and carried from the previous review, none blocking, and nothing for a human to decide.

## C01 — Untouched text: README, Downstream consumers (line 907) omits §5.9 from what GL2ModularityLifting takes

The paragraph lists §§5.3, 5.1a, 5.8, 5.10 and 4.6a; GL2ModularityLifting on `main` cites "OrdinaryAutomorphicFormsAndModularityLifting §§5.1a and 5.9". Adding Washington's distinct-prime class-group bound of §5.9 to the list would fix it; it can go in a separate pull request.

## N01 — Downstream consumers could say that §2.13 has a later reader

HilbertModularForms §6.7, at this head, takes the enumeration, count, admissibility and normalised constants of the `Γ₁(𝔫)` cusps from §2.13; the Downstream consumers section here does not mention that use.

## N02 — The Lean file's module docstring could name §2.15

It lists the Hilbert Eisenstein series of Layer 2 among the objects absent from the pins, which covers §2.14; the cuspidality criterion of §2.15 needs the form spaces `M_k(𝔫, E)`, also absent. One clause would say so.

## N03 — Untouched text: README, §6.15 (line 883) writes `geometricArtinMap` without its namespace

The pinned declaration is in the namespace `TauCeti.ClassFieldTheory`.

## Previous findings

The previous review (of `e0866ca`) had no finding. Its small corrections and format notes:

- C01 — repaired: "Mathlib is pinned at `9a422c5` and Tau Ceti at `f98bd9c`", the revisions of the repository's manifest; the module path of `eq_of_forall_prime_eigenvalue_eq` now ends `StrongMultiplicityOne.Basic`, where the pin declares it.
- C02 — repaired: both guides now end Layer 2 with "states the cusps of Γ₁(𝔫)-level with their normalised constant terms, the two-character … series … with their constant terms at every cusp, and the ordinary cuspidality criterion".
- C03 — repaired: "For a prime `q`, `correctedE2 q` … is `−24E_2(1, 1_{(q)})`, where `1_{(q)}` is the trivial character of modulus `(q)`"; the two Checks that use `q` now say "a prime `q`".
- C04 — not repaired (untouched text): C01 above.
- N01, N02, N03 — not repaired: N01–N03 above.

## Verified sound

| Statement | Instance | Computed on each side | Result |
|---|---|---|---|
| §2.14, `correctedE2 q = −24E_2(1, 1_{(q)})` for prime `q` | `q = 2`, coefficients at `m = 0, 1, 2` | pin: `E₂ − 2E₂(2z)` gives `−1, −24, −24(3 − 2) = −24`; right side: `−24·(1/24, 1, 1)` | ✓ |
| §2.14, its constant terms against `constantTermAt_correctedE2` | `q` prime, `q ∣ γ` and `q ∤ γ` | pin `1 − gcd(γ, q)²/q`: `1 − q`, `1 − q⁻¹`; `−24` times the Check's `(q − 1)/24`, `−(1 − q⁻¹)/24`: same | ✓ |
| §2.14 Check, imprimitive character, now "for a prime `q`" | `k = 4`, `q = 2` and `q = 4`, `m = 2` | `q = 2`: `σ₃(2) − 8σ₃(1) = 1 = Σ_{r ∣ 2, r odd} r³`; `q = 4`: `σ₃(2) = 9 ≠ 1`, so primality is needed | ✓ |
| §2.14 Check, excluded case, now "For a prime `q`" | `q = 2`, `q ∤ γ` | `−(1 − 1/2)/24 = −1/48 = 2⁻¹ζ(−1)(1 − 2⁻¹)` with `ζ(−1) = −1/12` | ✓ |
| Supplier contracts, pins | repository manifest | Tau Ceti `f98bd9c3…`, Mathlib `9a422c5b…`; README: `f98bd9c`, `9a422c5` | ✓ |
| Supplier contracts, module path | Tau Ceti at the pin | `Newform.eq_of_forall_prime_eigenvalue_eq` is declared in `NumberTheory/ModularForms/Newforms/StrongMultiplicityOne/Basic.lean`; no file `StrongMultiplicityOne.lean` | ✓ |
| Guides to Layer 2 (lines 17, 21) | headings of §§2.13–2.15 | the three subjects named are the three headings; "three Eisenstein inputs" of §2.12 kept | ✓ |

The rows for untouched statements stand as in the previous review, of `e0866ca`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.14 (changed sentence and Checks) | LFunctions §§5.1, 5.3 | yes, on `main` | yes: the continued Hecke L-function; Gauss sums on residue characters | the changed sentences add no citation |
| §2.14 | §2.12(a) of this roadmap | yes | yes: the weight-two form `(qE₂(qz) − E₂(z))/24` | |
| Layer 2 guides (§2.15) | NoncommutativeAndEquivariantIwasawa §F.5; IntegralIwasawaTheory §9.3 | yes, on `main` | yes, as in the previous review | headings re-resolved |

- The description against the head: fourteen new sections (2 + 9 + 3 headings in the diff against `main`); three README files and no Lean file changed; the two guide clauses, the pins and the module path are stated; the only words removed from this folder's text on `main` are at those places; OrdinaryAutomorphicFormsAndModularityLifting precedes HilbertModularForms in the merge order and does not name it; IntegralIwasawaTheory was already cited on `main` and does not cite this roadmap; the eight open pull requests named are the eight that add the same ids to AdelicAlgebraicGroups and HilbertModularForms. No sentence contradicted, no change left unstated.
- The record: six layers at the merge base and at the head; headings 2.13–2.15 added, none removed; `Suggested.lean` unchanged against `main`.
- Library declarations opened at the pin: `correctedE2` (EisensteinSeries/WeightTwo/Basic), `constantTermAt_correctedE2` (WeightTwo/ConstantTerm), `Newform.eq_of_forall_prime_eigenvalue_eq` (Newforms/StrongMultiplicityOne/Basic).
- Cross-roadmap citations resolved: LFunctions §§5.1 and 5.3, NoncommutativeAndEquivariantIwasawa §F.5, IntegralIwasawaTheory §9.3, GL2ModularityLifting's citation of §§5.1a and 5.9, all on `main`.
- Dependency check: `depcheck: 33 roadmaps, 167 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Automatic checks: all passed on this head. Elaboration of `Suggested.lean`: four `declaration uses sorry` warnings (lines 39, 50, 75, 105), no error. The change touches no declaration, so no signature or one-tactic probe was due.
- No source locator lies in the changed passages; the seeded sample falls outside them and stands as previously reviewed.
- Overlap check: read ClassicalSerreModularity, GL2ModularityLifting, IntegralIwasawaTheoryPartII and PadicFamilies; nothing shared with the changed passages. Owners as in the previous review: weight `k ≥ 2` spaces and operators NoncommutativeAndEquivariantIwasawa §F.5, cited; constant terms at general level HilbertModularForms §§2.5–2.6 and 6.7, which takes the `Γ₁(𝔫)` data from §2.13 here.

Source independence: changed passages only; the 14 changed lines hold no passage taken from a source (two guide clauses in the roadmap's own headings' words, a restated identification, pins and a module path), so 0 passages were due for comparison; largest share in the sections this pull request adds: DK-CT, compared in the previous review (12 passages, 3 sources, none shared). Arrangement not compared: the diff adds no layer.

Research link: Layers 4–5 are the commutative algebra and conditional lifting theorems of Skinner–Wiles (1999, 2001). The new §§2.13–2.15 are Dasgupta–Kakde's constant terms of Hilbert Eisenstein series at all cusps and ordinary cuspidality criterion (arXiv:2010.00650, 2020), used in their proof of the Brumer–Stark conjecture (arXiv:2010.00657). Rests on the README and DK-CT §5.

## Not verifiable

- The description's numerical tests of §2.14(d) over `ℚ` ("several hundred cases in weights 2 to 4"): not reproduced; the level-9 case at the cusp `1/3` was recomputed by hand in the previous review.
- The description's counts from the umbrella generator (84 dependencies dropped, 29 components): not rerun; the dependency check of this roadmap shows no cycle.

Automatic checks set aside as false positives: a local rerun of the checks without the worker's list of the pull request's own folders reports the changes to the AdelicAlgebraicGroups and HilbertModularForms READMEs as changes outside the folder; both folders belong to this pull request and have reviews of their own.

## Source issues

- **Error** in DK-CT at Theorem 4.7, (45), p. 24: the source says the weight-`k ≥ 2` constant term is depleted only at the primes of `J_{a₁}`; it should be depleted also at primes dividing both conductors but not `cond(χψ⁻¹)`, as its Theorem 4.5(1) gives at `m = 1` (quadratic `χ = ψ` mod 3, `k = 2`, cusp `1/3`: `−i√3/9`, not `−i√3/8`); affects a stated result.
- **Misprint** in DK-CT at Definition 4.4, p. 17: the source says both `J_m` and `J^c_m` consist of the primes `q | m` with `[A]` in `C_0(q, n)`; it should be `[A]` not in `C_0(q, n)` for `J^c_m`, as the proof of Theorem 4.5(2) uses; affects nothing.

## For the human reviewers

- none
