# Review of AnalyticNumberTheoryPartI (pull request #6696 at 3ec8b4d)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 180 changed lines since `2eed295`. I checked the five new sections, the new Lean statement `deuring_heilbronn_repulsion`, and the edits to §§0.1, 0.6, 0.18, 1.10, 2.3a, the scope paragraph and the references; I read them against the roadmaps on `main` that consume this one, the pinned Mathlib and Tau Ceti, and the cited texts of Bombieri, Bennett–Siksek and Kedlaya. The mathematics is sound, including the §2.3a sign correction. Changes are needed because `main` would then have two owners for the same objects: §§1.4e and 1.7a restate RieszSumsOverPrimesAndExceptionalZeros (R01), and §§1.6a and 2.42a restate RiemannHypothesisStatementsAndConsequences together with declarations the pinned Tau Ceti already proves (R02).

## R01 (P2) — §§1.4e and 1.7a, with `deuring_heilbronn_repulsion`, restate RieszSumsOverPrimesAndExceptionalZeros 1.4g(b) and 1.7b(i), which `main` keeps

After this merge, `main` states the character prime-number estimate with the exceptional term twice and the Deuring–Heilbronn repulsion twice. Neither copy cites the other. The repulsion also gets two `sorry` targets for one theorem: `deuring_heilbronn_repulsion` here (`Suggested.lean` line 486) and the declaration of the same name in RieszSumsOverPrimesAndExceptionalZeros' `Suggested.lean` (line 91). The two scope paragraphs then claim the same objects. Ours (line 3546) says "This part also owns the classical forms that keep a possible exceptional zero". RieszSums (line 991) says it owns "the Deuring–Heilbronn repulsion … and Linnik's theorem (1.7b)". This goes against the README's "Clear boundaries".

I compared the texts at this head:

- **§1.4e (line 951) and RieszSums 1.4g(b) (line 193).** They have the same quantifiers: absolute `c,c₁`, a primitive nonprincipal `χ` of conductor `N≥3`, and an absolute threshold in `X`. They have the same error `X exp(−c log X/(√(log X)+log N))(log N)^4`, the same term `−X^(β₁)/β₁` under the same window `(1−c₁/log N,1)`, and the same sources (Iwaniec–Kowalski 5.27 and Bennett–Siksek Theorem 5, (26)).
- **§1.7a (line 1051) and RieszSums 1.7b(i) (line 528).** These are the same statement, including the "In particular" clause. The only difference is that RieszSums calls `c` effective. The Lean statements differ only in `χ₁.IsQuadratic` against `χ₁ ^ 2 = 1`, which are equivalent for a character.
- **§1.7b.** Its route is the route of RieszSums 1.7b(ii)–(iii).

RieszSums builds on this roadmap: the *Needs:* line of its 1.7b cites §§0.1, 0.12, 0.17, 0.30 and 0.34a from here. So this roadmap cannot cite RieszSums, and ownership can move here only if RieszSums starts citing these sections in the same merge. The head of #3027 does exactly that: it turns RieszSums 1.4g, 1.4h and 1.7b into `*Corollary of:*` lines for §§1.4e, 1.7a and 1.7b. This part leaves those files out. The description applies the same rule to QuasiRiemannHypothesis §5.4a, "so that `main` never states the identification twice".

The smallest repair is one of two:

- Bring into this pull request #3027's edits to the RieszSums README: 1.4g(b) and 1.7b(i) cite §§1.4e and 1.7a, 1.7b(iii) cites §1.10 and §1.7b, the scope paragraph is updated, and its `deuring_heilbronn_repulsion` is either removed or given a docstring that points here.
- Or hold §§1.4e, 1.7a and 1.7b and `deuring_heilbronn_repulsion` back for the part of #3027 that carries those edits.

## R02 (P2) — §§1.6a and 2.42a restate RiemannHypothesisStatementsAndConsequences §§9.4–9.5, and §1.6a is a set of declarations the pinned Tau Ceti already proves

Every clause of §1.6a is already proved in the pinned Tau Ceti:

- Conjugation: `DirichletCharacter.LFunction_inv_conj` and `DirichletCharacter.dirichletGRH_inv_iff`.
- Reflection of orders in the open strip: `DirichletCharacter.meromorphicOrderAt_LFunction_one_sub`, for every character, not only primitive ones.
- Half-plane form: `DirichletCharacter.dirichletGRH_iff_LFunction_ne_zero`, which states the clause word for word.

All three are stated for `TauCeti.DirichletGRH`, whose body is the `DirichletGRH` of `Suggested.lean` line 501. The README says that a target the pinned Tau Ceti already implements is to be built against that implementation, not restated.

The "every modulus" and "trivial character" clauses of §2.42a are also proved there: `TauCeti.GlobalNumberFields.RayClassCharacter.GeneralizedRiemannHypothesis` with `generalizedRiemannHypothesis_induced_iff`, `_primitive_iff` and `_one_iff`.

The remaining clauses are owned on `main` by RiemannHypothesisStatementsAndConsequences:

- §9.4 (line 677) has the value form, inverse, change of level, reflection and strip forms.
- §9.5 (line 801) has the inverse, strip forms, presented and primitive characters, the trivial character, the rationals and Grossencharacters with threshold `1/2+σ`.
- Its Checks at lines 787–798 and 889, 896 are the Checks of §§1.6a and 2.42a: the principal character modulo 2, the even quadratic and quartic characters modulo 5, `ratModulus 4`, and `N^m`.

RiemannHypothesisStatementsAndConsequences builds on this roadmap (its §9.4 bridge cites §1.6), so this roadmap cannot cite it.

The smallest repair has two parts:

- Replace §1.6a by an `*In Tau Ceti:*` line under §1.6 that names `TauCeti.DirichletGRH` and the three lemmas above. Cite them where §2.42a's rationals clause uses §1.6.
- For §2.42a, either bring #3027's edit of §9.5 (its `*Corollary of:*` line) into this pull request, or hold §2.42a back with it.

## C01 — §0.1's new sentence rests the effectivity of `c_star` and of §§0.6, 0.9, 0.17, 0.18 on a citation that no unit states

The sentence (line 77) concedes that the route through ZerosOfLFunctions 6.3–6.4 gives constants "as existing". It then places the effectivity those sections assert on "the classical region and two-zero inequality ([117], Theorems 5.26 and 5.28)". No unit of Layer 0 states that region with an effective constant. §0.1's *Needs:* line reaches the region only through ZerosOfLFunctions 6.3–6.4, and §§0.6, 0.17 and 0.18 inherit it through §0.1. The gap is older than this change; the sentence only makes it visible.

The smallest repair is either of these:

- State the effective classical region and two-zero inequality as a labelled unit of §0.1, with the source [117] 5.26/5.28 through [47] Proposition 7.1, and add it to those *Needs:* lines.
- Or drop the effectivity there, as §§1.4e, 1.7a and 1.7b do.

## C02 — §1.7a(ii) rests on two inputs that no unit states

- **The weighted large sieve.** The *Needs:* line (line 1073) states the hybrid large sieve with weights `log(Q/q)` in full ([99] Théorème 11). No section owns it. The pinned library has the multiplicative large sieve only with the weights `q/φ(q)` (`DirichletCharacter.sum_range_div_totient_mul_sum_isPrimitive_norm_sum_sq_le`), and neither a `log(Q/q)` form nor a hybrid form.
- **The lower bound for `L(1,χ₁)`.** `L(1,χ)≥c/√Q` is cited as a step "of the route of §0.12", not as a statement.

Repair: state the weighted hybrid large sieve as a labelled unit, §1.7a(iii), and state `L(1,χ)≥c/√q` as a clause of §0.12. Then cite both.

## C03 — The description does not mention the §2.3a sign correction or the new §0.1 sentence

The description names the five new sections and the dropped effectivity. It says nothing about two edits to text already on `main`:

- In §2.3a (line 1381), `χ₀=χ₀,u|·|^σ` becomes `χ₀,u|·|^(−σ)`. That bullet is consumed by AutomorphicPadicLFunctionsPartII, ArithmeticGaloisRepresentations and ShortGRH/SiegelWeilAndRallisFormulasOnUnitaryGroups.
- §0.1 gains a new sentence (C01).

One clause for each would do. For example: "corrects the sign of the shift in §2.3a's idelic form of an algebraic character, so that it matches the ideal-side convention of LFunctions Layer 6".

## C04 — §1.6a cites Davenport [112] without a locator

Line 1033 reads "See [112] (primitive characters, the functional equation, and the absence of zeros on the line `Re s=1`)". It should name the chapters, as §1.4e does with "Chapters 19–20" and line 716 does with "Chapters 15 and 17".

## N01 — The reference [117] omits Theorem 5.28, which §0.1 cites

Line 3720 lists "Theorems 5.26 and 5.27, Chapter 5 and Chapter 18", but line 77 cites Theorems 5.26 and 5.28.

## N02 — Untouched text: ImaginaryQuadraticClassNumber's class-number section appears under two labels

It is "H2.2" at lines 159, 1438, 3530 and 3584, and "§2.2" in the *Needs:* line of §0.7 (line 165). Using one label throughout would spare the reader the detour.

## Previous findings

- The previous review, of #6292 at `559db08`, had no findings and no small corrections.
- Its N01 (the ClassFieldTheory supplier contract does not name §11.3) concerned that pull request's change. This head does not carry it and cites ClassFieldTheory §11.3 nowhere, so it does not apply.
- Its N02 (H2.2 against §2.2) is not repaired. It is untouched text and appears above as N02.

## Verified sound

| # | Statement | Instances | Values on each side | Result |
| --- | --- | --- | --- | --- |
| A | §1.4e route, dyadic sum of the zero kernels | `1−c₂/ℓ≥1/2`; blocks `k_j≤X/2^j` | `Σ_j 2^(−j/2)=3.414`; `2Cℓ²·3.414=6.83Cℓ²≤8Cℓ²`, times `X e^(−c₂log X/ℓ)` | as written |
| B | §1.4e, the range `N>X^(1/2)` | `log N>(log X)/2` | `exp(−c log X/(√(log X)+log N))≥e^(−2c)`; `ψ(X)≪X`, `X^(β₁)/β₁≤2X` | trivial, as stated |
| C | §1.6a Checks | principal mod 2; even quadratic mod 5, `χ(2)=χ(3)=−1` | zeros `2πik/log 2` on `Re s=0`; `L(0,χ)=−(1/5)(1−2−3+4)=0` | true |
| D | §1.6a reflection through Mathlib's functional equation | `Γℝ(s+a)`, `a∈{0,1}`, `Re s>0`; factor `N^(s−1/2)·rootNumber χ` | `Complex.Gammaℝ_ne_zero_of_re_pos`; `‖rootNumber χ‖=1`, factor nonzero | orders transfer, as written |
| E | `deuring_heilbronn_repulsion`, edge cases | `ℒ`, `1−β₁`, `ρ=1`; `q=3` | `ℒ≥log 6>0`, `1−β₁>0`, log argument positive; `ρ≠1` assumed; `χ₋₃` has no real zero, vacuous | no junk value |
| F | §1.7a's last Check, with §0.34 | `c≤c_LS`; `(1−β₁)ℒ≥(1−β₁)log q≥c_LS` | `log(c/((1−β₁)ℒ))≤0`, right side `≤0≤1−Re ρ` (`LFunction_ne_zero_of_one_le_re`) | immediate, as the README says |
| G | §1.7a(i), Turán's lemma with base 50 | `K≥1` | `16e≈43.49<50`, so `2(16e)^(−K)≥50^(−K)` | true |
| H | §1.7a(ii), local zero count | `‖ρ−(1+iv)‖≤r`, `s=1+r+iv` | `Re(s−ρ)≥r`, `‖s−ρ‖≤2r`, so `Re 1/(s−ρ)≥r/(4r²)=1/(4r)` | true |
| I | §1.7b against §1.10 | `m=2`; `C=10, L=15` | `max(1,3·2^(−A))·2^A≥3`; `A=15+log 10/log 3≈17.10` | equivalent, as stated |
| J | §1.7b main term, `u=(1−β₁)log x` | `log x≥4`, so `1−β₁≤u/4`; `u=1`; small `u` | `u=1`: `1−e^(−1)/0.75=0.51≥0.25`; small `u`: about `3u/4≥u/4` | true once `log x≥4`; `x=q^A` gives it |
| K | §1.7b Checks | `q=3`; least prime `≡−1 mod q` | `L(σ,χ₋₃)=Σ[(3k+1)^(−σ)−(3k+2)^(−σ)]>0`, `ζ(σ)<0` on `(0,1)`; prime `≥q−1`, so `A≥1` | true |
| L | §2.42a Checks | trivial character at `(4)∞`; `N^m` with `m=1` | `(1−2^(−s))ζ(s)`, extra zeros on `Re s=0`; `ζ(s−1)`, first zero `1.5+14.13i`, `σ+1/2=1.5` | true |
| M | §2.3a corrected `χ₀=χ₀,u‖·‖^(−σ)` | prime `𝔭`, uniformiser `ϖ`, `‖ϖ‖_𝔭=N𝔭^(−1)` | `χ₀(𝔭)=χ₀,u(𝔭)N𝔭^σ`, `L(s,χ₀)=L(s−σ,χ₀,u)`, matching `Λ_H(χ₀,u,s+t−σ)`; old sign gives `s+σ` | correction right |
| N | §0.1 new sentence on the source of effectivity | [47] Proposition 7.1, `bennettsiksek2020` lines 771–783 | combines Iwaniec–Kowalski 5.26 and 5.28; `c*` effectively computable | as cited, arXiv numbering |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §1.4e | ZerosOfLFunctions 6.3–6.4 | yes, on `main`; anchor `#layer-6-zero-free-regions` resolves | yes: region with at most one simple real exceptional zero, existential degree-one constant | existential constant, so effectivity is dropped, as stated |
| §1.7a | ZerosOfLFunctions 6.3–6.4 | yes, on `main` | yes: the conductor-uniform region, through §0.30, for the zeros other than `β₁` | none |
| §1.7a(ii) | ZerosOfLFunctions 6.4, bound (4d) | yes, on `main` | yes: `−Re L′/L(σ+it)` for `1<σ≤2`, pole term for the trivial character | gives the local count (row H) |
| §1.7b | ZerosOfLFunctions 6.3–6.4 | yes, on `main` | yes: as for §1.7a, with `log Q_an(χ,iγ)<2ℒ` | none |
| §1.7b | ZerosOfLFunctions 8.2–8.8 | yes, on `main`; Layer 8 anchor resolves | yes: the truncated explicit formula for `ζ` | principal character only |
| §2.42a | LFunctions §§5.1, 6.1, 6.2, 6.5, 6.6, 6.12, 7.1, 7.3 | yes, on `main` | yes: finite-order and type-`A₀` `L`-functions, shift, balanced completion, primitive comparison, nonvanishing on `Re s≥1` | none |
| §2.42a | GlobalNumberFields Layer 9 | yes, on `main`; anchor resolves | yes: `RayClassCharacter`, `induced`, `IsPrimitive`, shift, unitary part, the dictionary over `ℚ` | none |
| §2.3a, changed bullet | LFunctions Layer 6, ideal-side shift | yes, on `main` | yes: `χ=χ_u N^σ` on ideals, which the corrected exponent matches | row M |

- **Change.** 180 lines (166 insertions, 14 deletions): 152 in `README.md` and 28 in `Suggested.lean`. Against the merge base there are 4 layers, none removed or retitled. No headings are removed and 5 are added (§§1.4e, 1.6a, 1.7a, 1.7b, 2.42a). No Lean declaration is removed and 1 is added. The folder is byte-identical to its version at the head of #3027.
- **Elaboration.** `lake env lean` on `Suggested.lean` exits 0 with 64 warnings, each `declaration uses sorry`. The elaborated type of `deuring_heilbronn_repulsion` agrees with §1.7a: `q≥3`, `χ₁` quadratic and nontrivial, `β₁∈[1/2,1)`, a multiple zero via `analyticOrderAt ≥ 2`, and `ℒ≥log(q(|Im ρ|+2))`.
- **Source locators checked against the text: 12.** In Bombieri (`bombieri1987`, printed page one less than the scan marker): the Landau–Page lemma and Théorème 13 on p. 39 (lines 1173–1201); Théorème 14 on p. 40, with absolute, effective constants; Théorème 16 on p. 41; Turán's lemma and the local count on p. 42; Théorème 11 in §5 on p. 31; `L(1,χ₁)` on p. 53; the proof on pp. 41–54. In Bennett–Siksek, in the arXiv text: Proposition 7.1 and Theorem 5, (26). In Kedlaya: §10.3, Conjecture 10.4 and Remark 10.5 on pp. 60–61, cited for §§1.6a and 2.42a.
- **Library declarations opened at the pin, all present with the hypotheses used.** From Mathlib: `DirichletCharacter.IsPrimitive.completedLFunction_one_sub`, `LFunction_eq_completed_div_gammaFactor`, `LFunction_changeLevel`, `Complex.Gammaℝ_ne_zero_of_re_pos`, `DirichletCharacter.sum_char_inv_mul_char_eq`, `Chebyshev.abs_psi_sub_theta_le_sqrt_mul_log`, `Chebyshev.psi_le_const_mul_self` and `DirichletCharacter.LFunction_ne_zero_of_one_le_re`. From Tau Ceti: the declarations named in R02 and C02.
- **Seeded sample.** §0.1, which this change edits, was checked (row N), along with §§0.17 and 2.29, which the changed sections cite. §0.17 at `N₁N₂≤Z²` with `c₀≤3c_star/2`, and §2.29's factorization of `L_𝔪` over the primes dividing `𝔪_fin` but not `𝔣₀`, are what §§1.7a, 1.7b and 2.42a use.
- **Other open pull requests on this folder.** #3027 has the same text. #5417 has no diff here. #6292 and #6714 change six lines each, around §§2.7 and 2.17a. All of them merge cleanly with this one, and none drops an id this README cites.
- **Automatic checks.** All passed. The one note, a bare `import Mathlib`, is about form and is not raised. The dependency check printed `depcheck: 38 roadmaps, 147 edges, 0 problem(s)`, with no UPWARD, CYCLE or moved line. No file outside the pull request's roadmap folders changes.
- **Pull request text.** I read the whole description. Its sentences about this folder hold: five sections, byte-identity with #3027, and constants stated without effectivity at README lines 952, 1055 and 1079. The exceptions are the omissions in C03.

Downstream use: `deuring_heilbronn_repulsion` (§1.7a) is used by §1.7b at `ℒ=log(q(T+2))` for zeros of height at most `T`, which the hypothesis `ℒ≥log(q(|γ|+2))` covers. No roadmap on `main` cites it, because RieszSums 1.7b(i) states the same theorem itself (R01).

Downstream use: §1.4e is used by §1.7b only through its route (the dyadic blocks). No section on `main` cites §§1.4e, 1.6a or 2.42a (R02).

Downstream use: the consumers of §2.3a use its completion `Λ_H(χ₀,u,s+t−σ)` and the ideal-side convention. These are AutomorphicPadicLFunctionsPartII (line 758), ArithmeticGaloisRepresentations (lines 2055, 5417, 5565, 5579) and ShortGRH/SiegelWeilAndRallisFormulasOnUnitaryGroups (lines 1696–1746). The sign correction leaves that completion unchanged.

Overlap check: I read RieszSumsOverPrimesAndExceptionalZeros (on `main` and at #3027), RiemannHypothesisStatementsAndConsequences, ZerosOfLFunctions, SieveMethodsAndPrimePatterns (its "Linnik" is the large-sieve non-residue bound), AnalyticNumberTheoryPartII and ExplicitNumberFields (least prime ideal, a different object). Two groups of objects are shared. The character estimate with the exceptional term, the repulsion and Linnik's route are owned on `main` by RieszSums (R01). The GRH forms for one Dirichlet character and for ray-class and Hecke characters are owned on `main` by RiemannHypothesisStatementsAndConsequences §§9.4–9.5, and partly proved in Tau Ceti (R02). Linnik's theorem itself is stated on `main` both by §1.10 here and by RieszSums 1.7b(iii), which predates this change.

Source independence: changed passages only. I compared 7 passages (the §0.1 sentence, §§1.4e, 1.6a, 1.7a with (i)–(ii), 1.7b, 2.42a) with 3 held sources (`bombieri1987`, `bennettsiksek2020`, `kedlayaant`). They share no sentence beyond standard formulae. The largest share of locators in the changed text goes to Bombieri [99], 8 of 30. The Checks of §§1.6a and 2.42a follow those of RiemannHypothesisStatementsAndConsequences §§9.4–9.5 closely (R02). I did not compare tables of contents, since no layer is added, removed or reordered.

Research link: §§1.7a–1.7b are Linnik's 1944 theorem through the Deuring–Heilbronn phenomenon, in the form of Knapowski 1962, Gallagher 1970 and Bombieri 1987 §6. §1.4e is Iwaniec–Kowalski's Theorem 5.27 as Bennett–Siksek use it in their 2020 Annals paper on a conjecture of Erdős. This rests on the README, `bombieri1987` and `bennettsiksek2020`.

## Not verifiable

- Iwaniec–Kowalski [117], Theorems 5.26, 5.27 and 5.28 and Chapter 18: an AMS book, no text held. [47] attributes 5.26 with 5.28 and 5.27 consistently with the README.
- Davenport [112], Chapters 19–20 (§1.4e): a Springer book, not held.
- Linnik [118], I p. 139 and II pp. 347–348: not held.
- Knapowski [119], Theorem II, pp. 168–169, and Gallagher [120], (26)–(27), p. 336: not held.
- Bach [121], §3, p. 360, and Belabas–Diaz y Diaz–Friedman [122], §2, pp. 1187–1188: not held.
- [47], printed pages 373 and 374 of the Annals version: only the arXiv text was read, where Proposition 7.1 and Theorem 5, (26), say what is cited.

Automatic checks set aside as false positives: an automatic check reported eight Lean names in untouched text as found nowhere. They are in the `atkinson` and `zetaSecondMoment` namespaces, plus `BeurlingPrimeSystem.pnt_iff_integerCount`. All eight are declared in `Suggested.lean` (lines 993, 1050, 1084 onwards) inside the roadmap's namespace.

## Source issues

- none

## For the human reviewers

- §§1.4e, 1.7a and 1.7b are, as their own Checks say, consequences of §§0.18, 0.34 and 1.10. With `landau_siegel_exclusion`, `deuring_heilbronn_repulsion` follows in a few lines for `c≤c_LS` (row F). What they add is a route that avoids §0.34, which rests on [109]. Whether to keep both routes as targets is a scope decision.
- Repairing R01 and R02 depends on how #3027 is split. The parts that move RieszSums and RiemannHypothesisStatementsAndConsequences to citations must merge together with these sections, or the sections must wait for them.
- Licence, carried over: Bach [121] and Belabas–Diaz y Diaz–Friedman [122] (Math. Comp., cited by §2.42a) are cited by publisher locator, with no text held. Whether those pages are open archives is for a human to decide.
