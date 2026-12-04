# Review of CyclicCoverDescent (pull request #3467 at 6cf7302)

**Verdict:** accepted

**Summary.** Accepted: the three findings of the previous review are repaired and the repairs introduce no new problem. `Suggested.lean` now has no instance or definition resting on an admitted proof, each theorem carries its own hypotheses, and the rewritten README passages (the direction of ζ on classes, the genus without a root of unity, the formula for divisors on y=0) were recomputed and checked against Schaefer 1998 and AlgebraicCurves. There are no small corrections and two format notes, neither blocking. For a human: Stoll 2002 was still not read, and the earlier formalisation the description names was not compared.

## N01 — In 0.1 the letter d is used for the different exponent while d is the degree of f

The added sentence of 0.1 (line 18) quotes the supplier's local data as `e=p/r_P`, `d=p/r_P−1`; everywhere else in the README d is `deg f`, and the genus formula in the same paragraph uses it so. Another letter for the different exponent (or "different exponent `p/r_P−1`") would avoid the clash.

## N02 — Two declarations of `Suggested.lean` are not named in the README

`CoordRing` and `isDedekindDomain_coordRing` are declared in the Lean file but 0.1, which they formalise, names neither, so the prose statement cannot be matched to its formal one by search. Naming them in 0.1 would do.

## Previous findings

- R01 — repaired: `isDedekindDomain_coordRing` is a `theorem` with `[CharZero K] [Fact p.Prime] (hf : f.Separable) (hd : ¬ p ∣ f.natDegree)` in its own signature; `IsDedekindDomain (CoordRing ℚ 0 1)` no longer synthesises.
- R02 — repaired: `zetaHom` and `oneSubZeta` are gone; `exists_zetaAlgEquiv` is a theorem, and `descent_injective` quantifies over `σ` with `σ(root) = ζ·root` and writes `id − ClassGroup.mulEquiv σ` inline.
- R03 — repaired: the docstring reads "the norm of `y − c` with `2·deg c < deg f` has monic generator `f − c²`, whose image `−c²` in `AdjoinRoot f` need not be a square."
- C01 — repaired: Conventions state that `y↦ζy` sends the ideal of `(a,b)` to that of `(a,ζ⁻¹b)`, and 0.2 says the isomorphism carries the point map to the inverse of ζ on `Cl(R)`.
- C02 — repaired: 0.1 derives the genus from the local data of AlgebraicCurves §10.6, which hold without a root of unity, and the Hurwitz formula of its §7.4; the *Needs:* line names both.
- C03 — repaired: 2.1 states the formula: for `f=f₁f₂`, `𝔞=(f₁(x),y)` goes to `f₂(T)⁻¹` on `K[T]/(f₁)` and to `f₁(T)` on `K[T]/(f₂)`, with the signs against Schaefer's form.
- C04 — repaired: the title is complete, and the description says the file states three theorems with `sorry` proofs and two proved instances and that no instance or definition rests on an admitted proof.
- N01 — repaired: 1.2 reads "Prove that over `K̄` the classes …", with no undeclared name.
- N02 — repaired: 0.2, 1.1, 1.2, 2.1, 2.2 and 3.1 each have a *Needs:* line.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| `isDedekindDomain_coordRing` (0.1) | p=0, f=1; p=2, f=X²; f=1 with p prime; general | first two excluded by `Fact p.Prime`, `hf`; f=1: `p ∣ 0` excluded by `hd`; general: Eisenstein at a factor of f, Jacobian criterion `(p y^(p−1), f′)` | true as stated | none |
| `exists_zetaAlgEquiv` | f=0; char p; general | `(ζy)^p = y^p = f` for any f; char p: no primitive p-th root, vacuous; inverse `y ↦ ζ^(p−1)y` | true; not closed by `simp` | none |
| `descent_injective` (2.2, headline) | d=1; unit ideal; ideal not coprime to y; p=2 | d=1: Cl=0, both sides whole group; `𝔞=R`: g=1, u=1, F(0)=0; non-coprime: `mk f g` not a unit, clause vacuous; p=2 excluded by `hp2` | true; README 2.2 and Lean agree | none |
| `ClassGroup.mulEquiv σ` direction | `mk0 I` | `mulEquiv_mk0`: class of `I.map σ`, the push-forward, as docstring and Conventions say | consistent | none |
| Conventions: ring map versus point map | ideal `(x−a, y−b)` | image `(x−a, ζy−b) = (x−a, y−ζ⁻¹b)`; `1−ζ⁻¹ = −ζ⁻¹(1−ζ)` | inverse of the point map; same kernel and image | none |
| 0.1 genus via local data and Hurwitz | (p,d) = (3,2), (5,2), (p,1) | d finite branch places and ∞ with `r_P=1`: `2g−2 = −2p + (d+1)(p−1)`; values 1, 2, 0 | agrees with the Checks; needs no ζ | N01 (letter) |
| 2.1 formula on y=0 | p=3, f=x(x−1), f₁=x | README: −1 at T=0, 1 at T=1. Schaefer: 1 at T=0, −1 at T=1. Ratios `(−1)^(d−r)`, `(−1)^r`, cubes | same class | none |
| 2.1 formula, general | `D=Σ_{i≤r}(α_i,0)−r∞`, `D−div(y)` | on `f₂`: `∏_{i≤r}(α_i−T) = (−1)^r f₁(T)`; on `f₁`: `∏_{i>r}(α_i−T)⁻¹ = (−1)^(d−r) f₂(T)⁻¹` | matches Schaefer1998 lines 528–536, 593–599 | none |

The rows for untouched statements stand as in the previous review, of `4e917b5`.

- Source locators checked against the text: 3 in the changed passages (Schaefer1998 §3 first paragraph, lines 433–439; the action of τ on functions, lines 485–487; Proposition 3.3, lines 528–536 and 593–599); all support the text.
- Library declarations opened at the pin: `ClassGroup.mulEquiv` and `ClassGroup.mulEquiv_mk0` (Mathlib/RingTheory/ClassGroup/ExtendedHom.lean).
- Cross-roadmap citations resolved on main for the changed passages: AlgebraicCurves §7.4 (Hurwitz formula, exact constant fields) and §10.6 (local Kummer data pinned without hypotheses (c), (d)); the other citations in the new *Needs:* lines are those resolved in the previous review.
- Elaborated types of the four declarations compared with the README: none has lost a binder; `descent_injective` carries characteristic zero, p prime and odd, f separable and monic, `p ∤ deg f`, and matches 2.2.
- Automatic checks: all passed. Dependency check: `depcheck: 22 roadmaps, 100 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the folder.
- Elaboration of `Suggested.lean` at the pins: succeeds, `sorry` the only warning (three theorems). One-tactic probe on a scratch copy: `infer_instance` and `simp` fail on the Dedekind theorem, `simp` fails on `exists_zetaAlgEquiv`; no padding.
- Overlap check: read HyperellipticCurves, EffectiveDiophantineMethods, ArithmeticStatisticsPartVII; nothing shared (as in the previous review; the change adds no object and no supplier).

Source independence: changed passages only; 4 passages compared with 1 source (Schaefer1998), none shared beyond formulas; largest share Schaefer1998, 18 of 23 locators; the change adds, removes or reorders no layer, so the contents were not compared again (independent in the previous review). Stoll 2002, Hartshorne and Stichtenoth were not read.

Research link: The headline is the descent of Schaefer (1998) for `y^p = f(x)`, the `p ∤ d` case of Poonen–Schaefer (1997); Stoll (2002) uses it for `y² = x^ℓ + A`, and rank bounds of this kind feed Chabauty arguments. Rests on the README's references and on Schaefer1998 §§2–3.

## Not verifiable

- Stoll 2002, §2 and Theorem 2.1: not read (untouched by this change); the second worked example rests on it alone.
- Hartshorne, Proposition II.6.5(c), and Stichtenoth, Proposition 3.7.3: books not available; the numbers were not checked.
- Poonen–Schaefer, Theorem 11.3: agreement of the author version's numbering with the published one was not checked.
- Ownership against open pull requests was checked by search of their READMEs only, in the previous review; not repeated.

## Source issues

- none

## For the human reviewers

- Licence: the description names an earlier formalisation by the same author (`github.com/wilg/math`, files `OddHyperelliptic*.lean`, stated Apache-2.0). It was not opened, so `Suggested.lean` was not compared with it.
- Scope: 18 of the README's 23 source locators point to one refereed article (Schaefer, Math. Ann. 1998); Poonen–Schaefer 1997 and Stoll 2002 are the other research sources.
- Not tested: Stoll 2002 could not be read; the second worked example in the README rests on it alone.
