# Review of EllipticFunctionsLiouvilleTheory (pull request #3469 at 9b10d94)

**Verdict:** needs changes

**Summary.** Needs changes, for three reasons. The proof route of the algebraic relation in §4.3 contains a false step (the symmetric functions of the values of `g` do not have their poles only at the poles of `f`). Scope still says that the addition theorem for `℘` and the degree two of the function field are formalized in Tau Ceti, which is false at the pinned Tau Ceti. Those same two results are headline targets, are statable at the pins, and are absent from `Suggested.lean`. No stated theorem was found false, and every numerical Check was recomputed and agrees. There are two small corrections and one format note. None of the six cited books could be read, so no source locator was checked; that is left to the human reviewers.

## R01 (P2) — The route of the algebraic relation in §4.3 says the symmetric functions of the values of `g` have poles only where `f` has poles, which is false

An implementer following the first route of §4.3 (lines 541–545) is asked to prove a statement that fails, and the "degree count" built on it does not start. The sentence is: "the elementary symmetric functions of the `m` values of `g` over the `m` points where `f` takes a given value are elliptic with poles only where `f` has poles".

Take `f = ℘` and `g(z) = ℘(z − c)` with `2c ∉ Λ`. The fibre of `f` through `z` is `{z, −z}`, so the first symmetric function is `℘(z − c) + ℘(z + c)`, which has double poles at `±c`, where `℘` is finite. Numerically, for `τ = 0.3 + 1.1i`, `c = 0.2 + 0.3i`: at `z = c + 10⁻⁶` its modulus is `10¹²`, while `℘(c) = −3.60536 − 6.53128i`. In general the poles lie where `f` takes one of the values it has at a pole of `g`.

The smallest change is to the sentence only: the symmetric functions are elliptic and constant on the fibres of `f`, with poles only where `f` has a pole or takes one of the finitely many values `f(p)`, `p` a pole of `g`; as functions of the value of `f` they are meromorphic on the sphere, hence rational in `f`. If the route is to stay on `ℂ`, multiply by a product of powers of `f − f(p)` first, which leaves poles only at the poles of `f`. The statement of the theorem, its degree bounds and the alternative route through the torus are unaffected.

## R02 (P2) — Scope says the addition theorem for `℘` and the degree two are formalized in Tau Ceti; at the pinned Tau Ceti they are not

This is what remains of the previous review's R01. In "Owned here" (lines 670–672) the README says: "The addition theorem for `℘` and the degree `2` are also formalized in Tau Ceti; the prose targets of §§4.3 and 4.4 that state them are discharged by that formalization." The README states that it is written against the pinned Tau Ceti (line 57), and a reader at the pin who looks for either result finds nothing, and cannot tell whether the two targets are owned here or already done.

At the pin `2fd255d`, `TauCeti/Analysis/SpecialFunctions/Elliptic/` holds only `Uniformization.lean` and `WeierstrassZeta.lean`; a search of the whole pinned library for an identity for `℘(z + w)` finds only `weierstrassP_add_coe` (periodicity), and no file states a `finrank` of `MeromorphicFunction`. The description itself says "Later Tau Ceti also formalizes these two".

The smallest change is to delete that sentence, so that the two results are simply targets owned here, as §§4.3 and 4.4 and their routes already treat them. When the repository's pin contains the Tau Ceti declarations, the two targets are then replaced by citations of their exact names.

## R03 (P2) — The explicit addition theorem for `℘` and the degree two over `ℂ(P)` are headline targets statable at the pins, and `Suggested.lean` does not state them

The Summary lists both among the roadmap's results ("`℘` has its explicit addition theorem", "has degree `2` over `ℂ(℘)`"), Scope lists both as owned, and the algebraic addition theorem of §4.3 is proved from the first. The docstring of `Suggested.lean` (lines 30–31) names them as prose-only, but both are statable with carriers the file already uses, so the acceptance test omits two of the results the roadmap exists to prove.

Both of the following elaborate against the pins on a scratch copy with the file's imports, with `sorry` as the only warning:

```lean
theorem weierstrassP_add (L : PeriodPair) {z w : ℂ} (hz : z ∉ L.lattice) (hw : w ∉ L.lattice)
    (hzw : z + w ∉ L.lattice) (hzw' : z - w ∉ L.lattice) :
    L.weierstrassP (z + w) =
      ((L.derivWeierstrassP z - L.derivWeierstrassP w) /
        (L.weierstrassP z - L.weierstrassP w)) ^ 2 / 4 - L.weierstrassP z - L.weierstrassP w

theorem finrank_adjoin_eq_two (L : PeriodPair)
    (P P' : TauCeti.RiemannSurface.MeromorphicFunction (AddAction.orbitRel.Quotient L.lattice ℂ))
    (hP : L.weierstrassP =ᶠ[codiscrete ℂ] fun z ↦ P.finitePart (Quotient.mk _ z))
    (hP' : L.derivWeierstrassP =ᶠ[codiscrete ℂ] fun z ↦ P'.finitePart (Quotient.mk _ z)) :
    Module.finrank (IntermediateField.adjoin ℂ {P})
      (TauCeti.RiemannSurface.MeromorphicFunction (AddAction.orbitRel.Quotient L.lattice ℂ)) = 2
```

The smallest change is to add the two statements (under the author's names) in Layer 4 and give them Lean names in §§4.3 and 4.4. The four hypotheses of the first are those of the README (line 535); all are needed, since `℘` is `0` at lattice points.

## C01 — The route of §3.1 derives the meromorphy of `ζ` from a lemma that says nothing at lattice points

In the route of the construction (line 415): "meromorphy from `PeriodPair.hasDerivAt_weierstrassZeta` and Mathlib's `Meromorphic.deriv`". The first lemma has the hypothesis `z ∉ L.lattice` (`TauCeti/Analysis/SpecialFunctions/Elliptic/WeierstrassZeta.lean`, line 122), so it gives analyticity off `Λ` only; `IsEllipticFunction` needs `ζ` meromorphic at the lattice points too, and the pinned file has no such statement (its declarations are the series, the bound, the derivative off `Λ`, oddness and the quasi-periods). The step is short (`ζ(z) − 1/z` is analytic near `0` by `PeriodPair.hasSumLocallyUniformly_weierstrassZeta`, then translate by `PeriodPair.weierstrassZeta_add_coe`), but it is a step: name it in the route, or as a prose target of §3.1.

## C02 — `ellipticSubalgebra` is used by no statement of `Suggested.lean`

The file keeps definitions that a headline needs; no theorem mentions `ellipticSubalgebra` (lines 62–67), and its body already proves the closure it records. If it is kept as a sanity check that sums, products and constants are elliptic, its docstring could say so; otherwise it would sit in §1.1 as a prose target with the other closure properties.

## N01 — The docstring does not say which headlines are not statable and why

Of the prose-only results listed in the docstring of `Suggested.lean` (lines 23–32), the product formula of §3.2 is the one that cannot be stated at the pins, because the pinned libraries have no `σ`; a clause saying so would separate it from the results left in prose by choice.

## Questions for the author

- §3.1 says that Armitage–Eberlein Theorem 7.9 "omits the two side conditions". The dimension count as the README states it is correct (see the table); the book could not be read, so the remark about its wording is unchecked. Is it what the printed statement says?

## Verified sound

Previous findings at `c446a5b`:

- R01 (five Tau Ceti files absent at the pin): partly repaired. The five paths are gone (no path under `TauCeti/` in the README now fails at the pin), `σ` is cited by ModularCurvesPartII §1.4a alone, the entire case of §2.1 is described as two Mathlib lemmas, and the two results are prose targets with routes. One sentence remains, "The addition theorem for `℘` and the degree `2` are also formalized in Tau Ceti" (line 670): R02 above.
- C01 (description): repaired; the description now says "Later Tau Ceti also formalizes these two".
- N01 (§1.3 lemma): repaired; line 187 cites `PeriodPair.analyticOnNhd_weierstrassP` and the *Needs:* line lists it.
- Question on the parallelogram contour: answered by the new route of §2.2, whose six declarations were opened (below).

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 1.1 `IsEllipticFunction`, `ellipticSubalgebra` | `℘`, `ζ`, `z℘(z)` on `ℤ+ℤi`, `z = 0.23+0.17i` | `ζ(z+1)−ζ(z) = 3.14159265`; `(z+1)℘(z+1)−z℘(z) = 3.80112−10.95785i`; ODE residual `3·10⁻¹²` (doubles); `g₂ = 189.07272` | Checks true |
| 1.2 parallelogram, finiteness, corner independence | `a = 0`; corners `0, ω₁, ω₂, ω₁+ω₂`; infinite support | only `0` has coordinates in `[0,1)²`; closed version gives `4·2 = 8` poles of `℘`; bijection carries supports | sound |
| 1.3 periods | constant `f`; `℘(2z)`; half-period | every `p` a period; periods `Λ/2`; `℘(z+1/2)−℘(z) = 0.83039+18.95569i` | sound |
| 2.1 first theorem, same divisor | `f = 0`; `f/g` of divisor `0` | order `⊤ ≥ 0`, constant `0`; `c ≠ 0` from `hf0` | sound |
| 2.2 residue sum and its route | `ζ(z−a)−ζ(z−b)`; `ζ(z−a)`; four edges about an interior point | residues `1, −1`; sum `1`, not elliptic; four real parts in `(0,1/2)`, integer sum, so `1` | sound |
| 2.3 order, zeros = poles, value count, `≥ 2`, derivative | `f = 0`, `f = c`, `f ≡ c′ ≠ c`, `℘`, `℘′`, `℘(2z)`, `ζ(z−a)−ζ(z−b)` | orders `0,0,0,2,3,8,2`; value count `0 = 0` for constants; derivative orders `3 = m+1`, `4 = 2m`; `℘″(1/2) = 189.07272` | sound, bounds sharp |
| 2.4 Abel's condition | `f = 0`; `℘′` on `τ = 0.3+1.1i`; edge signs | `0 ∈ Λ`; zeros sum `ω₁+ω₂`, `|℘′| < 10⁻¹⁴` at half-periods; edges give `−ω₂∫` and `ω₁∫` | sound |
| 3.1 Hermite: construction, decomposition, uniqueness, dimension | `n = 0`; `−π+ζ(z)−ζ(z−1)`; `r = 1, n₁ = 1`; product of two `℘` | constant `C`; `η(1) = π` so vanishes; dimension `1`; both sides `−12.45063−3.23532i`; `η(1) = 3.31437−0.07467i` | sound |
| 3.2 Abel's theorem | `D = 0`; `(c)−(0)`; divisor of `℘−℘(b)`; `σ` multiplier | `f = 1`; sum `c ∉ Λ`, order would be `1`; sum `ω₁+ω₂`; exponent `η(l)(∑bᵢ−∑aᵢ) = 0` | iff sound both ways |
| 4.1 even functions | `f = 0`, constants, `℘″`, `℘(2u)` | `p = 0`: `0 = 0`; `℘″ = −728.29281−499.82524i`, degree `2`, order `4`; duplication both sides `0.18694−0.37494i` | sound |
| 4.2 the field, uniqueness | `℘(z+a)` with `R₁`, `R₂` | both sides `−3.03364−0.38894i` | sound |
| 4.3 algebraic relation | `(℘,℘′)`; `(℘,℘²)`; `f` constant; both constant | degrees `3 ≤ 3`, `2 ≤ 2`; `2 ≤ 4`, `1 ≤ 2`; `X₀−c`: `1 ≤ n`, `0 ≤ 0`; excluded by `hc` | statement sound |
| 4.3 route, symmetric functions (R01) | `f = ℘`, `g = ℘(·−c)`, `c = 0.2+0.3i` | `e₁ = ℘(z−c)+℘(z+c)`: modulus `10¹²` at `c+10⁻⁶`; `℘(c) = −3.60536−6.53128i` | route sentence false |
| 4.3 addition theorems (R03) | `τ = 0.3+1.1i`, `z = 0.23+0.17i`, `w = −0.31+0.42i`; `f` constant | explicit: both `−3.03364−0.38894i`, without `1/4`: `−6.24852−26.68186i`; `℘′(z+w) = −A℘(z+w)−B = −8.83109−12.81394i`; polynomial form `−1473.53253+5433.84777i`, with `+g₃`: `−4522.48792−114.64039i`; `P = X₀−c` | sound |
| 4.4 torus (R03) | `f = 0` against the constant `∞`; `F` with poles | `MeromorphicFunction` excludes the constant `∞` (`FunctionField.lean:104`), so `∃!` holds; `finitePart = 0` at poles | sound |
| R02: Tau Ceti at the pin | folder listing at `2fd255d`; search for `℘(z+w)` and `finrank` of the function field | two files in `Elliptic/`; only `weierstrassP_add_coe`; no `finrank` statement | sentence false at the pin |
| C01: meromorphy of `ζ` | declarations of `WeierstrassZeta.lean` | `hasDerivAt_weierstrassZeta` needs `z ∉ L.lattice`; no meromorphy lemma | route incomplete |

- Source locators checked against the text: 0 of the six books (none readable).
- Library declarations at the pin: 13 statements read (Tau Ceti `Residue/Cycle.lean` 226, `Residue/Basic.lean` 80, `Winding/StarConvex.lean` 74, `Winding/Number/Concat.lean` 69, `Winding/Number/Segment/Bounds.lean` 77 and 98, `Winding/Integer.lean` 56, `LogDerivFTC.lean` 227, `WeierstrassZeta.lean` 71, 122, 202, `FunctionField.lean` 104, 144) and 7 located by name (`FunctionField.lean` 204, 237, 743, `Degree.lean` 247, `FunctionField/Degree.lean` 201, 352, `Uniformization.lean` 538); the 51 `#check`s of the file all elaborate.
- Cross-roadmap citations resolved on main: 7 (ModularCurvesPartII §1.1, lines 133–139, which names the count of zeros of `℘ − x` and the explicit addition formula; §1.4a, lines 225–247; SpecialFunctionsJacobiElliptic §§5.1, 7.1 and its order-two item at line 1019; SpecialFunctionsLame; EllipticCurvePeriodsAndModularParametrizations Layer 1, line 148).
- Elaboration: `Suggested.lean` exits 0 with 25 `sorry` warnings and no other message.
- One-tactic probe (`rfl`, `simp`, `simp` with the four definitions unfolded, `infer_instance`, `exact?`, `aesop`) on a scratch copy: none of the 25 theorems closes.
- `#check @name` for all 30 declarations: each elaborated type agrees with its README statement; no binder is lost.
- Automatic checks: all passed. Dependency check: `depcheck: 34 roadmaps, 258 edges, 0 problem(s)`.
- The pull request changes nothing outside the roadmap folder.

Overlap check: read SpecialFunctionsJacobiElliptic, SpecialFunctionsTheta, SpecialFunctionsLame (and ModularCurvesPartII §§1.1, 1.4a); `σ` and its quasi-periodicity are shared and owned by ModularCurvesPartII §1.4a, cited here; the explicit addition formula for `℘` is used, not stated as a target, by ModularCurvesPartII §1.1 and owned here; nothing else shared. The two closest open roadmaps (ZerosOfLFunctions, FractionalCalculusAndMittagLeffler) were searched by object and not read through: a search of all open heads and of main for period parallelograms, Liouville's second and third theorems, the order of an elliptic function and rational functions of `℘` found no other owner.

Source independence: 0 passages compared with 0 sources, because no text could be read; largest share Whittaker–Watson, 22 of 90 locators in the layers; contents not compared with the text. By the README's own locators the layers do not map one to one onto its sections: Layers 1–2 use §§20.1–20.14 in order, which the chain §2.2 → §2.3 → §2.4 forces, §1.3 and §4.4 have no Whittaker–Watson locator, and Layers 3–4 use §§20.52, 20.53, 20.51, 20.54, 20.3 in that order.

Research link: Liouville's theorems and the field `ℂ(℘, ℘′)` are prerequisites of the uniformization of the Weierstrass cubic (ModularCurvesPartII §1.1), of the addition laws of SpecialFunctionsJacobiElliptic §§5.1, 7.1 and of Hermite's product in SpecialFunctionsLame; this rests on the README's "Downstream consumers". Its sources are textbooks (Lang 1987; Freitag–Busam 2009).

## Not verifiable

- Every locator into Whittaker–Watson, Freitag–Busam, Lang, Lawden, Stein–Shakarchi and Armitage–Eberlein, including all thirteen sampled sections: the sources service found no legal copy of Whittaker–Watson or Stein–Shakarchi, reported the three Springer books as paywalled, and could not reach the Cambridge page for Armitage–Eberlein.
- The wording and arrangement comparison with the sources, for the same reason.

## Source issues

- none

## For the human reviewers

- Not tested: Whittaker–Watson has the largest share of the locators (22 of 90) and neither its text nor its contents page could be read; wording and arrangement were not checked against it or the other five books.
- Licence: the README's "Prior formalization" section links the author's repository lean-CKMA (stated Apache 2.0, commit f2c08ab) and says it has no Lean formalization of these theorems; the repository was not opened.
- Scope: the description says a later Tau Ceti already proves the addition theorem for `℘` and the degree two; at the pin `2fd255d` they are absent, so whether these stay targets here depends on when the pin moves.
