# Review of NormVarietiesAndRostVarieties (pull request #7211 at 839970f)
**Verdict:** accepted

**Summary.** Accepted: the three findings of the previous review are repaired, and the repairs introduce no new problem. §0.4 now assumes `X` normal and gains a negative-control Check, §1.4 carries the sign `(−1)^n` of NormResidueIsomorphism §3.2, and §4.3 states the flatness of the addition map for `Y` smooth. There are no small corrections and no format notes; one question for the author is carried over, the two deferred points stand, and nothing is left for the human reviewers.

## Deferred findings

- D01 — stands
- D02 — stands

## Questions for the author

- "Field of constants" in §0.4 (line 238) still says that a normal `X`, as a variety over `k_c`, is an `ℓ`-generic splitting variety for `a_{k_c}`. Given a splitting field `F` over `k_c`, genericity over `k` gives a `k`-morphism `Spec E → X`, and with it an embedding of `k_c` in `E` that may differ from the given one when `k_c ⊗_k E` has several factors `E`. How is the given `k_c`-structure recovered? I tried products of norm varieties over a quadratic `k_c` as counterexamples and they do not separate the two embeddings (a symbol split wherever `a` splits is a multiple of `a`, which is defined over `k`), so I have neither a proof nor a counterexample. The clause is not used for the corollary on `ℓ`-special fields.

## Previous findings

- R01 — repaired: "let `X` be a normal `ℓ`-generic splitting variety for `a` … Then `k_c ⊂ Γ(X, O_X)`, so `X` is a variety over `k_c`, and `[k_c : k]` is prime to `ℓ`"; a Check gives the non-normal counterexample.
- R02 — repaired: "the class `μ ∈ H^{2b+1, b}(𝔛, ℤ)` with reduction `μ̄ = (−1)^n Q_{n−2} ⋯ Q_0(δ)`", which is the reduction NormResidueIsomorphism §3.2 states.
- R03 — repaired: "If `Y` is smooth, then over the smooth locus `U ⊂ S^mY` the map `p` is flat: its source `Y^m/Σ_{m−1}` is Cohen–Macaulay, because `Y^m` is smooth"; `𝒜` is stated "for `Y` smooth".
- C01 — not repaired: deferred (D02)
- C02 — repaired: "`f_U^*` is the pull-back of zero-cycles along `f_U`, defined because `U` is smooth".

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.4 field of constants, with `X` normal | `x ∈ k_c` on a normal `X`; `k` `ℓ`-special; `Y` the hypersurface for `{a_1, a_2}` | `x` integral over `k`, so in every `O_X(U)`; `[k_c:k]` divides a prime-to-`ℓ` degree `[F:k(Y)]`; a power of `ℓ` prime to `ℓ` is 1 | holds | none |
| 0.4 Check, `B = R[t, √2·t]` | generators; `t = 0`; `F` splitting `{−1,−1}`; field of constants | `√2·t^i = (√2·t)t^{i−1}`; `B → R` onto; `−1 = u² + v²` in `F` (if `−1 = i²`, take `(i, 0)`); `k_c = ℚ(√2)`, degree 2 | true, and fails the unrepaired statement | none |
| 1.4 step 1, sign of `μ̄` | `n = 2`; `ℓ = 3`, `n = 3` | `Q_0` passes `n − 2` operators: `(−1)^{n−2} = (−1)^n`; `n = 2`: `μ̄ = Q_0δ`; `n = 3`: `−Q_1Q_0δ`, as the supplier | agrees with NormResidueIsomorphism §3.2 | none |
| 1.4 step 4 after the change | sign carried through | `Q_{n−1}⋯Q_0(δ ∪ β) = ±Q_{n−1}(μ̄) ∪ β` is stated up to sign, so `(−1)^n` is absorbed | holds | none |
| 2.2 degrees on open sets | `f_U : U′ → U`, `U` smooth, equal dimensions | Gysin pull-back lands in `CH_{0 + dim U′ − dim U}(U′) = CH_0(U′)`; `deg_{U′}` needs only the degree condition on `S′ − U′` | holds; `U′` need not be smooth | none |
| 4.3 symmetric powers, `Y` smooth | source of `p`; `m = 1`; non-Cohen–Macaulay `Y` | `Y × S^{m−1}Y = Y^m/Σ_{m−1}`, invariants of the regular `Y^m` in characteristic 0 are a direct summand; `m = 1`: `p = id`; excluded by the hypothesis | holds; every use has `Y` a norm variety | none |

The rows for the statements the change does not touch stand as in the previous review, of `fd86bec`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.4 | SeveriBrauerVarietiesAndMerkurjevSuslin §§0.2, 0.3, 0.6, 1.5 | yes (this pull request) | yes | Severi–Brauer variety, Châtelet, norm hypersurface, degree two |
| §0.4 | ResolutionOfSingularitiesCharacteristicZero §§5.2, 6.2, 7.5 | yes (main) | yes | embedded resolution, compactification, non-embedded resolution |
| §1.4 | SeveriBrauerVarietiesAndMerkurjevSuslin §§1.2, 1.3, 1.4 | yes | yes | Galois symbol, norms, `BK(n, ℓ)` |
| §1.4 | MotivicSteenrodOperations §§3.3, 4.3 | yes (this pull request) | yes | linearity of `Q_i` up to sign; `H^{1,1}` of the Čech scheme |
| §1.4 | NormResidueIsomorphism §§1.1, 1.6 | yes (this pull request) | yes | `BL(n)`, its equivalence with `BK` |
| §1.4 | NormResidueIsomorphism §§3.2, 3.3 | yes | yes | `μ = β̃Q_{n−2}⋯Q_1(δ)`, reduction `(−1)^n Q_{n−2}⋯Q_0(δ)`, `Q_{n−1}(μ̄) ≠ 0` |
| §1.4 | NormResidueIsomorphism §§5.2, 6.2, 6.4 | yes | yes | `φ_V = βP^b`; Rost motives; `μ̄` restated with the same sign in §6.4 |
| §2.2 | SchemeAndStackFoundations §§1.17, 1.26, 5.1, 5.3 | yes (main) | yes | quotients, Chow groups, `c_1` |
| §4.3 | SeveriBrauerVarietiesAndMerkurjevSuslin §1.4 | yes | yes | `BK(<n, ℓ)` |
| §4.3 | ResolutionOfSingularitiesCharacteristicZero §§5.2, 6.2 | yes | yes | smooth projective completion |
| §4.3 | SchemeAndStackFoundations §§1.17, 1.26 | yes | yes | quotient of a projective scheme by a finite group |

- Changed passages: four (§0.4 statement and Check, §1.4 step 1, §2.2 "Degrees on open sets", §4.3 "Symmetric powers"), 32 lines in the README; `Suggested.lean` and the section numbering are unchanged, and no section, target or source is added.
- Cross-roadmap citations resolved for the four changed sections: 27 supplier sections in 5 roadmaps (2 on main, 3 at this head); all found. NormResidueIsomorphism §§3.2 and 6.4 were reread at this head for the sign.
- The supplier-contract entries for NormResidueIsomorphism §§3.2, 3.3 and 5.2 in this README do not restate the reduction of `μ`, so the change leaves them true.
- Dependency check: `depcheck: 53 roadmaps, 183 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`. The worker's automatic checks all passed.
- Elaboration of `Suggested.lean`: `sorry` warnings on 7 theorems and nothing else; the file is unchanged since `fd86bec`.
- The pull request's title and description: the paragraph on this roadmap and the two lists of sections exchanged with NormResidueIsomorphism agree with the `*Needs:*` lines at this head; nothing to correct.
- Overlap check: read LogicAndDefinabilityInNumberTheoryPartII, QuadraticFormInvariantsPartII, MotivesAndAlgebraicCycles, KTheoryFiniteLocalFields, MotivicHomotopyAndCobordismDictionary; nothing shared (as in the previous review; the change adds no object).

Source independence: changed passages only: 4 passages compared with 1 source (HW) as recorded in the previous review, none shared; the new Check and the three repaired sentences are the roadmap's own and add no locator; largest share HW, 105 of 106 locators; the arrangement is unchanged (no layer added, removed or reordered).

Research link: The headline targets (Rost's chain lemma, the norm principle, existence of norm varieties and that they are Rost varieties) are steps of the Rost–Voevodsky proof of the Bloch–Kato conjecture: Voevodsky (2011), Suslin–Joukhovitski (2006), Haesemeyer–Weibel (2019), Chapters 9–11. This rests on the README's references and on HW Chapters 1 and 7–11, which I read.

Scope: mainstream mathematics — Haesemeyer–Weibel, The Norm Residue Theorem in Motivic Cohomology, Annals of Mathematics Studies, Princeton University Press 2019 (publisher's page); Suslin–Joukhovitski, J. Pure Appl. Algebra 206 (2006), and Voevodsky, Ann. of Math. 174 (2011), as HW's bibliography gives them. No cited author matches kim-em.

## Not verifiable

- HW, Proposition 10.2 and Lemma 8.21: not reopened this round; the changed passages add no locator, and the previous review read both at their locators.
- Mazza–Voevodsky–Weibel, Theorem 24.11 (§1.2), and the references listed without locators: not opened, as in the previous review.

## Source issues

- **Error** in HW at Proposition 10.2, p. 139: the source says the field of constants of every `ℓ`-generic splitting variety has degree prime to `ℓ`; it should assume `X` normal (a pinched variety is a counterexample); affects a stated result.

## For the human reviewers

- none
