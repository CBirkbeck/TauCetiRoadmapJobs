# Review of OrthogonalTamagawaAndLatticeMass (pull request #10062 at 3f53831)
**Verdict:** accepted

**Summary.** An incremental re-review of the 32 lines changed since `6ac5c4c`. The two small corrections and two format notes of the previous review are all repaired: §3.3 and `oddUnimodularFullMass` now use the pinned Tau Ceti's `DirichletCharacter.generalizedBernoulli`, the hand-made definition is replaced by the comparison `generalizedBernoulli_chiFour` (recomputed, true for every m including m = 0), and the supplier contracts and the Dependencies of Layer 3 name what §3.3 uses. No finding, no small correction and no format note; the folder is accepted. The two points for the human reviewers stand as before.

## Previous findings

The previous report had no finding; its small corrections and format notes are accounted for here.

- C01 — repaired: §3.3 writes B_(m,χ₋₄) as Tau Ceti's `DirichletCharacter.generalizedBernoulli` of `ZMod.χ₄`; `chiFourBernoulli` is gone, `generalizedBernoulli_chiFour` states its value, and the route for L(m, χ₋₄) cites the library's Gauss-sum identity.
- C02 — repaired: From Mathlib names `Polynomial.bernoulli`, `ZMod.χ₄`, `Real.tendsto_sum_pi_div_four`; From Tau Ceti has two new bullets (unimodular genus theorem, `unitLattice`, generalized Bernoulli numbers); the Dependencies of Layer 3 name them for §3.3.
- N01 — repaired: the docstring line is wrapped; no line of `Suggested.lean` exceeds 100 characters.
- N02 — repaired: the line `<a id="layer-3-even-unimodular-specialization-and-exact-arithmetic"></a>` stands before the reworded heading of Layer 3.

## Filed text

Filed text: none found.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| `generalizedBernoulli_chiFour` (new) | m = 0, 1, 3 against the library definition `N^(n−1)·∑_a χ(a)·B_n(ã/N)`, ã ∈ {1,…,4}, integer exponent | m=0: library (1/4)·(1−1) = 0, right side 4⁰·(1−1) = 0 (ℕ subtraction); m=1: −1/2 both; m=3: 16·(3/64+3/64) = 3/2 both | equal; the junk exponent at m = 0 is harmless because the bracket vanishes | none |
| `oddUnimodularFullMass` (body changed, n ≡ 2 mod 4 branch) | n = 2, 6 | n=2: (1/2)/4 = 1/8 = 1/\|O(ℤ²)\|; n=6: (3/2)/12 · (1/24)(1/240) = 1/46080 = 1/(2⁶·6!) | same function as at `6ac5c4c` | none |
| §3.3 route for L(m, χ₋₄), odd m ≥ 3 | library theorem opened: χ primitive, k ≥ 2, no parity hypothesis; χ₋₄ primitive of conductor 4, odd, self-inverse, Gauss sum 2i | ∑ over n ≠ 0 of χ(n)n^(−m) = 2L(m,χ) for odd m; (2πi)^m/(2i) is real, so L(m,χ₋₄) ∈ ℚ·π^m·B_(m,χ₋₄) | as the README says; m = 1 excluded and handled by the Leibniz series | none |
| coefficient change ℚ → ℂ | `map_generalizedBernoulli` opened: for a ℚ-algebra homomorphism f, f(B_(n,χ)) = B_(n, f∘χ) | the ℚ-valued number of the headline maps to the ℂ-valued one of the L-value identity | as the README says | none |

The rows of the previous review for untouched statements stand as in the previous review, of `6ac5c4c`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 3.3 | IntegralLattices §7A | yes, on `main` | yes: m⁺ = 2m in rank ≥ 1 (native `properMass_eq_two_mul_mass`) | the `*Needs:*` line changed only in its library items |
| 3.3 (Check) | IntegralLattices §6C | yes, on `main` | yes: positive definite unimodular of rank ≤ 9 is Iₙ, E₈ or I₁ ⊕ E₈ | untouched since `6ac5c4c` |

- Library declarations opened at the pin: 8 (`DirichletCharacter.generalizedBernoulli`, `generalizedBernoulli_def`, `map_generalizedBernoulli` in `TauCeti/NumberTheory/DirichletCharacter/GeneralizedBernoulli.lean`; `gaussSum_mul_tsum_inv_pow_eq_generalizedBernoulli` in `LValues.lean`; `sameGenus_iff_of_isUnimodular`; `unitLattice`; Mathlib `ZMod.χ₄`, `Polynomial.bernoulli`, `Real.tendsto_sum_pi_div_four`). The files and positions the new contract bullets give agree with the pin. `hasSum_one_div_nat_pow_mul_sin` is no longer named anywhere in the folder.
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning (10 theorems); no `set_option`, no sorry'd data; the new import `TauCeti.NumberTheory.DirichletCharacter.GeneralizedBernoulli` is built. `generalizedBernoulli_chiFour` takes no section binder. One-tactic probe on it (`rfl`, `simp`, `simp` with the defining formula, `exact` the defining formula): not closed, so it is not padding.
- Dependency check: `depcheck: 169 roadmaps, 1171 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 9167e2ffbcfe`.
- Record against the merge base: unchanged from the previous review (no layer or item removed; Layer 3 keeps its id and gains §3.3). Fingerprint record: 26 units `editorial`, Layer 3 `strengthened`; the units 3.1 and 3.2 change only through the Dependencies paragraph, which gains what §3.3 needs, so `editorial` is right.
- Pull request text: title and description agree with this head; nothing in them names the removed definition.
- No change outside the folder other than the pull request's own fingerprint record.
- Overlap check: read IntegralLattices (on `main` and its open revision), Rank24LatticeConstructions, LevelOneAutomorphicFormsForClassicalGroups, RootSystems, OrthogonalSpinGroups, ThetaSeries; nothing shared: none states a mass of the odd unimodular genus or the value of B_(m,χ₋₄). The other open pull request that changes this folder merges cleanly with this one.
- Filed text: none found.

Source independence: 4 passages compared with 1 source (changed passages only), none shared; largest share `BelolipetskyGan`, 4 of 4 locators of the changed text; contents not compared: the change adds, removes or reorders no layer.

Research link: §3.3 is the odd case of the Smith–Minkowski–Siegel mass formula for unimodular lattices, as Belolipetsky and Gan (2003 preprint, J. Number Theory) derive it from Prasad's volume formula and Conway and Sloane (1988) tabulate it; README sources and the text of Belolipetsky–Gan §6.

Scope: mainstream mathematics — the added §3.3 is Belolipetsky–Gan, The mass of unimodular lattices, Proposition 6.1 and Theorems 6.2–6.3, read in arXiv math/0307195v2, whose arXiv record says "to appear in J. Number Theory" (volume not verified); the README's Conway–Sloane, Proc. Roy. Soc. London A 419 (1988), carries the general formula. This round adds only the comparison a review asked for. No statement rests on the contributor's repository.

## Not verifiable

- That the linked library proves its theorems "without `sorry` and from the standard axioms": not built; as in the previous review.
- The journal volume and year of Belolipetsky–Gan: not read at the publisher's page.

Automatic checks set aside as false positives: the scan for process residue flags the anchor line before the heading of Layer 3; it is the old anchor of a reworded heading, added at the previous review's suggestion, not residue (no roadmap links to it today, which is why the scan does not exempt it).

## Source issues

- none

## For the human reviewers

- The README has a closing section, "Existing formalization", that names the pull request's author and links their repository, a port of Chul-hee Lee's Apache-2.0 library. Whether a roadmap carries such a provenance section is yours to decide.
- `oddUnimodularFullMass` (`Suggested.lean` line 145) has the case split and totalisation of `UnimodularMass.typeIConstant` in that repository's `SMSFormula/Applications/Unimodular/Constants.lean` (Apache-2.0); names, binders and body differ.
