# Review of CyclicCoverDescent (pull request #3467 at 4e917b5)

**Verdict:** needs changes

**Summary.** Changes are needed, all three in `Suggested.lean`; the README's mathematics checked out against Schaefer 1998 and Poonen–Schaefer at every locator sampled. The Dedekind instance elaborates with none of its hypotheses and is false as stated (`p = 0`, `f = 1` gives `K[x][y]`), the two definitions built on it carry `sorry` proofs, one of them false once the hypotheses are lost, and the docstring's sentence about `p = 2` is false as written. There are four small corrections and two format notes, none blocking. Stoll 2002 could not be read, so the second worked example is unverified; a human should look at the prior formalisation the description names.

## R01 (P1) — The instance `isDedekindDomain_coordRing` elaborates with no hypotheses and is false

Every later declaration takes its `IsDomain` and `IsDedekindDomain` structure on `CoordRing K p f` from this instance, so the file's class groups and relative norms rest on a false statement, and any downstream file that imports it gets a Dedekind structure on rings that are not domains.

In `TauCetiRoadmap/CyclicCoverDescent/Suggested.lean`, line 22, the instance is declared under the section variables `[CharZero K] [Fact p.Prime] [Fact f.Separable] [Fact (¬ p ∣ f.natDegree)]`, but its type mentions none of them and its body is `by sorry`, so they are dropped. `#check @isDedekindDomain_coordRing` gives `∀ (K : Type u_1) [inst : Field K] (p : ℕ) (f : Polynomial K), IsDedekindDomain (CoordRing K p f)`. Two instances: `p = 0`, `f = 1` gives `AdjoinRoot (X^0 − C 1) = AdjoinRoot 0 ≅ K[x][y]`, of Krull dimension 2; `p = 2`, `f = X²` gives `K[x][y]/((y − x)(y + x))`, not a domain. On a scratch copy, `example : IsDedekindDomain (CoordRing ℚ 0 1) := inferInstance` and the same with `CoordRing ℚ 2 (X ^ 2)` both elaborate.

The smallest change: state it as a `theorem` whose own signature carries the binders (`[CharZero K] [Fact p.Prime] (hf : f.Separable) (hd : ¬ p ∣ f.natDegree)`), and let `oneSubZeta` and `descent_injective` take `[IsDedekindDomain (CoordRing K p f)]` as an explicit instance argument. That also removes the `sorry`-bodied instance, which the file's form does not allow.

## R02 (P1) — `zetaHom` and `oneSubZeta` are definitions with `sorry` inside, and the second obligation is false as elaborated

A definition with an admitted proof inside is data nobody can unfold or trust, and here the admitted claim is not even true at the generality the definition has.

In lines 32–42, `zetaHom` admits that `ζ·y` is a root of `Y^p − f` (true from `ζ^p = 1`), and `oneSubZeta` admits that `zetaHom` is bijective. Both definitions lose `[Fact p.Prime]` (their elaborated types are `(K) → [Field K] → (p : ℕ) → (f) → (ζ : K) → …`). With `p = 0`, `ζ = 0`, `f = X + 1`: `IsPrimitiveRoot (0 : K) 0` holds (proved on the scratch copy), the ring is `K[x][y]/(−x) ≅ K[y]`, and `zetaHom` is `y ↦ 0`, which is not injective.

Two repairs, either suffices. (a) Prove the two obligations in place with `[Fact p.Prime]` in each definition's own signature: the first is `(ζ y)^p = ζ^p y^p = f`; for the second, `zetaHom` at `ζ^(p−1)` is a two-sided inverse. (b) Remove both definitions and quantify inside the theorem: "there is `σ : CoordRing K p f ≃ₐ[K[x]] CoordRing K p f` with `σ(root) = ζ • root`, and an `F` as now with `F.ker = (id − ClassGroup.mulEquiv σ).range`". Then no data is admitted.

## R03 (P2) — The docstring's reason for excluding `p = 2` misstates the image of the norm

A reader checking why `hp2` is there computes the opposite of what the docstring says.

The docstring of `descent_injective` (lines 45–46) says: "for `p = 2` the norm of `y − c` is `c² − f`, whose image `−c²` in `AdjoinRoot f` need not be a square." The image of `c² − f` in `K[T]/(f)` is `c²`, always a square. What fails is the monic generator: for `2·deg c < deg f` the ideal `(c² − f)` has monic generator `f − c²`, whose image is `−c²`, and the theorem's `g.Monic` clause then forces `F` of a principal class to be `−c²`, not a square when `−1` is not one in `K[T]/(f)`. Replace by: "for `p = 2` the norm of `y − c` with `2·deg c < deg f` has monic generator `f − c²`, whose image `−c²` in `AdjoinRoot f` need not be a square."

## C01 — The convention `ζ[𝔞] = [ζ𝔞]` is the inverse of the point automorphism of the Summary

The Summary lets ζ act through `(x,y) ↦ (x,ζy)` on points; the Conventions (line 13) and `zetaHom` use the ring map `y ↦ ζy` and push ideals forward. These are inverse to each other: the ideal `(x − a, y − b)` of the point `(a,b)` goes to `(x − a, ζy − b)`, the ideal of `(a, ζ⁻¹b)`; Schaefer makes the same remark (Schaefer1998 lines 485–487). No stated result changes, since `1 − ζ⁻¹ = −ζ⁻¹(1 − ζ)` has the same kernel and image, but "the isomorphism commutes with ζ" in 0.2 is only true once the direction is fixed. Add the witness to the Conventions: "the ring map `y ↦ ζy` sends the ideal of `(a,b)` to that of `(a,ζ⁻¹b)`, so on classes it is the inverse of the point map; `1 − ζ` and `1 − ζ⁻¹` differ by a unit."

## C02 — 0.1 cites a genus formula whose supplier assumes a root of unity that 0.1 does not

0.1 states the genus over any field of characteristic zero and cites AlgebraicCurves Layer 10. There (§10.6) the Kummer genus formula is a target under four hypotheses, of which (c) is that the constant field contains a primitive n-th root of unity; only the local ramification data is given without (c). Say in 0.1 how the gap is closed: either pass to `K(ζ)` and use invariance of the genus under constant-field extension (AlgebraicCurves Layer 8), or derive the genus from §10.6's local data `e = p/r_P`, `d = p/r_P − 1`, which needs no root of unity, and the Hurwitz formula of its Layer 7.

## C03 — 2.1 asks for "Schaefer's formula for divisors supported on y=0" without stating it

An implementer cannot tell what is to be proved. The statement at the locator (Schaefer1998 lines 528–536, Proposition 3.3) is: for `D = (α₁,0) + ⋯ + (α_r,0) − r∞` with the `α_i` conjugate over K and `r < d`, the value is `∏_{i≤r}(α_i − T) + ∏_{i>r}(α_i − T)⁻¹` modulo p-th powers, each product living on the factor of L where the other vanishes. In the roadmap's ideal language, with `f = f₁f₂` and `𝔞 = (f₁(x), y)`: the value is `f₁(T)` on `K[T]/(f₂)` and `f₂(T)⁻¹` on `K[T]/(f₁)`, up to the signs `(−1)^r`, `(−1)^(d−r)`, which are p-th powers. I checked the two forms against each other componentwise.

## C04 — The pull request's title is cut mid-word and one sentence of its description is out of date

The title ends "…on Jacobians o…" and the description begins "…f y^p = f(x)". The title should read "CyclicCoverDescent: new roadmap for descent by 1 − ζ_p on Jacobians of y^p = f(x)". The description says of `Suggested.lean`: "It has not been compiled at this repository's pins." At this head it elaborates at the pins with `sorry` as the only warning; say so, and say that three declarations carry `sorry` inside an instance or a definition (R01, R02).

## N01 — A backticked name that is declared nowhere

1.2 says "Prove `jacobianOneSubZeta_basis`", but `Suggested.lean` has no such declaration (the Jacobian is not available at the pins). Write it as a proposed name in prose, so that a reader does not search for it.

## N02 — Several sections have no `*Needs:*` line although the contracts list what they use

0.2 (JacobianChallenge D.5, D.8), 1.1 (AbelianSchemesAndArithmeticModuli A2), 1.2, 2.1, 2.2 (HeightsRationalPointsAndObstructions §1.1; 1.3) and 3.1 (HeightsRationalPointsAndObstructions §§1.15b–1.17) name their inputs only in the text or in the contracts. A line each would let an implementer see what blocks what.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 0.1 genus `(p−1)(d−1)/2`, one point at ∞ | (p,d) = (3,2), (5,2), (p,1) | Hurwitz: `2g−2 = −2p + (d+1)(p−1)`; values 1, 2, 0 | agrees with Checks; Schaefer1998 lines 433–438 | C02 (supplier hypothesis) |
| 0.1 R Dedekind (Lean instance) | p=0,f=1; p=2,f=X² | `K[x][y]` dim 2; `(y−x)(y+x)=0` | false as elaborated | R01 |
| 0.2 `J(K) ≅ Cl(R)` | d=1 | `R = K[y]`, Cl = 0, J = 0; `Pic(C) = Pic⁰ ⊕ ℤ[∞]` since deg ∞ = 1 | holds | none |
| 0.2 commutes with ζ | point `(a,b)` | ring map sends its ideal to that of `(a,ζ⁻¹b)` | inverse of the point map | C01 |
| 1.1 deg φ = `p^(d−1)`, `φ^(p−1) = up` | d=1; general | `deg p = p^(2g) = p^((p−1)(d−1))`, so `deg φ = p^(d−1)`; d=1 gives 1 | holds; Schaefer1998 lines 458–474 | none |
| 1.1 `ℤ[ζ] → End(J)` injective for d≥2 | kernel I ≠ 0 | I ∩ ℤ ∋ n ≠ 0, but End(J) torsion-free and nonzero | holds | none |
| 1.2 basis of `J[φ]` | d=2, `x^ℓ = y² − A` | generator P, conjugate is −P ≠ P for ℓ odd, A nonsquare | Check holds; Schaefer1998 line 476 | N01 |
| 1.3 image of w = ker(norm), split | orders | `#J[φ] = p^(d−1) = #ker(μ_p^d → μ_p)`; diagonal^b with `bd ≡ 1 mod p` splits | holds; Schaefer1998 lines 609–617 | none |
| 2.1 principal ideals go to p-th powers | `h = Σ a_i y^i` | weights (x,y) = (p,d): unique leading term `c x^a y^i`; norm leading coefficient `c^p ζ^(ip(p−1)/2) = c^p`; `N(h) ≡ a₀^p mod f` | holds for p odd, f monic | none |
| 2.1 monicity needed | f with leading coefficient a, `h = y − c` | monic generator `(f − c^p)/a`, image `−c(T)^p/a` | fails without monic, as Conventions say | none |
| 2.1 norm of image a p-th power | point `(x₀,y₀)` | `N(T − x₀) = (−1)^d f(x₀) = (−1)^d y₀^p` | holds, p odd | none |
| 2.1 `g(T)` versus `∏(x(P_i) − T)` | one point | differ by `(−1)^r = ((−1)^r)^p` | same class, p odd | none |
| 2.1 formula on y=0 | components of L | both forms of Schaefer1998 lines 584–599 agree up to `(−1)^r`, `(−1)^(d−r)` | holds | C03 |
| 2.2 kernel = `φ Cl(R)` (headline, Lean `descent_injective`) | d=1; p=2 | d=1: Cl = 0, both sides everything. p=2, `2 deg c < d`: principal `(y−c)` forced to `−c²` | true for p odd; false for p=2, excluded by `hp2` | R03 (docstring) |
| 2.2 Check, `x^ℓ = y² − A` | `(x₀,y₀)` | image `y₀ − √A`, norm `y₀² − A = x₀^ℓ` | holds | none |
| 2.2 kernel for p ∣ d | PoonenSchaefer1997 lines 1089–1098 | kernel of order p unless f has a factor of degree prime to p | supports the Check | none |
| `zetaHom`, `oneSubZeta` | p=0, ζ=0, f=X+1 | `IsPrimitiveRoot 0 0` true; `y ↦ 0` on `K[y]` not injective | admitted claim false | R02 |
| 3.1 `#A(F)/pA(F)` | ℓ=p, ℓ≠p | `U ≅ O_F^g`: `#U/pU = p^(g[F:ℚ_p])`, 1 for ℓ≠p; snake | holds; Schaefer1998 lines 337–340 | none |
| 3.1 `dim J(F)/φJ(F)` | ℓ=p | `[U:φU]^(p−1) = [U:pU]`, so `g[F:ℚ_p]/(p−1) = g[F:ℚ_p(ζ)]` | holds; Schaefer1998 lines 655–662 | none |
| 3.2 rank formula (headline) | `J(K) ≅ ℤ[ζ]^s ⊕ T` | rank `(p−1)s`; `dim J/φJ = s + dim T[φ]` | holds; Schaefer1998 lines 663–664 | none |
| 3.2 subfield formula (headline) | `G = Gal(K/K₀)` | `J(K)⊗ℚ` semilinear over `ℚ(ζ)`, G faithful; Galois descent gives `dim = #G · dim` of invariants | holds; Schaefer1998 lines 668–669 | none |
| 3.2 Check at the prime above 5 | g=2, `[F:ℚ₅(ζ₅)]=1` | `2·1·1 + 1 = 3` | agrees with Schaefer1998 line 763 | none |
| Worked example 1 | — | points ∞, `(0,±1)`, `(−1,0)`; rank 0 | Schaefer1998 lines 750, 771 | none |

- Source locators checked against the text: 18 (17 in Schaefer1998, 1 in PoonenSchaefer1997, author version); all support the statements as written.
- Library declarations opened at the pin by `#check`: `Ideal.relNorm`, `ClassGroup.mulEquiv`; `AdjoinRoot.powerBasis'`, `Polynomial.monic_X_pow_sub_C`, `AdjoinRoot.liftAlgHom` elaborate in the file.
- Elaborated types of all four named declarations compared with the README: three have lost `[CharZero K]`, `[Fact p.Prime]`, `[Fact f.Separable]`, `[Fact (¬ p ∣ f.natDegree)]` (R01, R02); `descent_injective` keeps all and matches 2.2.
- Cross-roadmap citations resolved on main: 9 (JacobianChallenge D.5, D.8; AlgebraicCurves §10.6; AbelianSchemesAndArithmeticModuli A2, §A3.5; HeightsRationalPointsAndObstructions §1.1, §1.7, §§1.15b–1.17; SelmerIwasawaCohomology §2.12a), plus HyperellipticCurves §5.2 and its scope exclusion, and EffectiveDiophantineMethods Layer 4.
- Dependency check: `depcheck: 35 roadmaps, 264 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean` at the pins: succeeds, `sorry` the only warning (four declarations). The automatic check for `sorry` inside instances and definitions failed, and is real (R01, R02). No other change outside the folder.
- One-tactic probe: `descent_injective` is the only admitted theorem and is not padding; the two anonymous instances are proved.
- Overlap check: read HyperellipticCurves, EffectiveDiophantineMethods, ArithmeticStatisticsPartVII; nothing shared (HyperellipticCurves excludes `yⁿ = f(x)`, `n ≥ 3`, and owns p = 2; no open roadmap names these curves; no `Suggested.lean` on main declares the same names).

Source independence: 19 passages compared with 2 sources, none shared beyond formulas; largest share Schaefer1998, 18 of 23 locators; contents compared with Schaefer1998 (§2 general method in five subsections, §3 the curves and examples): independent, Layer 0 has no counterpart and Layers 1–3 each draw on both sections in the order the dependencies 1.3 → 2.2 → 3.2 force. Stoll 2002, Hartshorne and Stichtenoth were not read.

Research link: The headline is the descent of Schaefer (1998) for `y^p = f(x)`, the `p ∤ d` case of Poonen–Schaefer (1997); Stoll (2002) uses it for `y² = x^ℓ + A`, and rank bounds of this kind feed Chabauty arguments. Rests on the README's references and on Schaefer1998 §§2–3.

## Not verifiable

- Stoll 2002, §2 and Theorem 2.1: no legal copy reached (the publisher page is paywalled and the arXiv search was refusing requests). The Check of 1.2 was verified by direct computation instead; the second worked example (class number 1 for `ℚ(ζ₅,√±2)`, Selmer dimensions 0 and 2) is unverified.
- Hartshorne, Proposition II.6.5(c), and Stichtenoth, Proposition 3.7.3: books not available; the statements used were checked mathematically, the numbers were not.
- Poonen–Schaefer, Theorem 11.3: read in the author's version; agreement of its numbering with the published version was not checked.
- Ownership against open pull requests was checked by search of their READMEs only.

## Source issues

- none

## For the human reviewers

- Licence: the description names an earlier formalisation by the same author (`github.com/wilg/math`, files `OddHyperelliptic*.lean`, stated Apache-2.0). It was not opened, so `Suggested.lean` was not compared with it.
- Scope: 18 of the README's 23 source locators point to one refereed article (Schaefer, Math. Ann. 1998); Poonen–Schaefer 1997 and Stoll 2002 are the other research sources.
- Not tested: Stoll 2002 could not be read; the second worked example in the README rests on it alone.
