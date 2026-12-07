# Review of IntegralClosureOfIdealsAndReductionsPartII (pull request #4686 at 740a0cb)

**Verdict:** accepted

**Summary.** Accepted, with no findings: every headline statement was recomputed on degenerate instances and every sampled locator was read in its source, and the README's corrections of printed statements in Huneke–Swanson are each right. The head is the one the earlier review read; that review had no findings, and its two small corrections are not yet made, so they are repeated here (the Carathéodory step of 6.4 (c) names a Mathlib lemma that does not give it; one sentence of the description announces a list it does not give). There are no format notes. The human reviewers have four facts to note, chiefly that the base roadmap is still another author's open pull request.

## C01 — The route of 6.4 (c) attributes its Carathéodory step to Mathlib's `convexHull_eq_union`, which is the affine form and does not give the step at `n = d`

An implementer who takes the route at its word cannot obtain the step from the declaration named. The route (line 379) needs: a vector lying above `Σ aᵢvᵢ` with `aᵢ ≥ 0`, `Σ aᵢ = n`, lies above a combination of at most `d` of the `vᵢ` whose coefficients sum to at least `n`; then `n ≥ d` forces a coefficient `≥ 1`. At the pin, `convexHull_eq_union` (`Mathlib/Analysis/Convex/Caratheodory.lean`) writes a point of a convex hull through an affinely independent finite subset, which in `ℝ^d` may have `d + 1` points; with `n = d` and `d + 1` equal coefficients `d/(d + 1) < 1` no generator can be split off (for `d = 2`: three coefficients `2/3`). What the step uses is the conic form with non-decreasing coefficient sum, which is the new Theorem A.2.1 of the errata (huneke-swanson-errata line 484), and the errata's proof of Theorem 1.4.10 cites exactly that version.

The smallest change: in the route of 6.4 (c) cite the errata's Theorem A.2.1 for the step and say that it is a step to prove (linearly independent exponents, coefficient sum not decreased); in that route's *Needs:* line and in the Mathlib supplier contract (line 1919) either drop `convexHull_eq_union` or describe it as the affine form.

## C02 — The description's "Dependencies" sentence announces a list of cited roadmaps that it never gives

A reader of the description cannot tell which roadmaps on main this one consumes. The sentence "Dependencies (the roadmaps the README cites by name and section, and what they in turn need; the Lean imports none of them)." is followed by no list; only the base roadmap appears, in the merge-order paragraph. Either give the list after it or delete the sentence. The suppliers on main, as the README's supplier contracts have them, are DeformationAndDerivedPatchingAlgebra §§3.11–3.13, DeformationAndDerivedPatchingAlgebraPartII §K3.6, PadicLocalLanglandsForGL2Qp §0.5, SchemeAndStackFoundations §§0.7a, 0.16, 0.17, 0.20, 0.21, 4.13, GroebnerGeometry §4.2, LogicAndDefinabilityInNumberTheoryPartII §6.3, ClassicalAdicEtaleCohomology §5.3 and AdicSpacesPartIII §R2.10.

## Verified sound

Earlier review (same head, no change in the folder): it had no findings. Its C01 (the passage "Carathéodory's theorem (HS Theorem A.2.1; Mathlib's `convexHull_eq_union`)", line 379) is not repaired; its C02 (the description's "Dependencies (…)" sentence) is not repaired. Both are small corrections and are repeated above after independent verification.

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| 6.5 closure of `R[It]` in its fractions (HS 5.2.4) | `k[ε]/ε²`, `I=0`; `k[s²,s³]`, `I=s²R` | `Q(R)=R`, closure `R`; printed formula adds `εt`. Degree one `s²k[s]∋s³`, `s³∉I` | README's restriction to domains right | none |
| 6.6 finiteness and stability (HS 5.2.5) | `k[ε]/ε²`, `I=0`; `k[[x,y]]`, `(x²,y²)` | filtration `R,(ε),(ε)`: `0·(ε)=0≠(ε)`; closures `m²ⁿ`, `I·m²ⁿ=m²ⁿ⁺²`, fails at `n=0` | holds | none |
| 7.1 existence of valuation rings (HS 6.3.4, 6.3.5, 6.4.2, 6.4.3; Stacks 00P8, 00PH) | `R` a field; `k[x,y]`, `P=(x,y)` | no DVR between `k` and `k`; `ord_m` and weights `(1,2)` both centred at `P` | holds; "not a field" needed | none |
| 7.2 ideals of valuation rings (HS 6.8.1) | `ℤ`, `v_p ≥ 2`; `(x²,y²)` | `(p²)`; `xy` integral, so not a valuation ideal | holds | none |
| 7.3 valuative criterion (HS 6.8.2–6.8.4) | `R=k`, `I=0`, `r=1`; `xy`, `x` over `(x²,y²)` | DVRs only: none, gives `1∈0̄`; with `κ`: `1∉0`. `v(xy)≥min(2v(x),2v(y))`; `ord(x)=1<2` | holds with fields added | none |
| 7.6 `v̄_I` (HS 6.9.1–6.9.3; LJT 0.2.1–0.2.4) | `k[x]`, `(x²)`; `I=0`; `I=R`; `c=0` | `⌊n/2⌋/n`, sup `1/2`; `0` or `∞` matching `0̄=nil`; `∞`; both sides true | holds | none |
| 8.3 graded Noether normalization (HS 4.2.3) | `𝔽₂[X,Y]/(XY(X+Y))`; `k[X,Y]`, degrees `1,2` | each linear form divides the relation; `X²+XY+Y²` coprime; `A/(X²,Y)=k⊕kX` | holds | none |
| 9.3 superficial elements (HS 8.5.1, 8.5.3, 8.5.4, 8.5.7, errata) | `x` in `k[x]`; bound in (c) | `(xⁿ⁺¹):x=(xⁿ)`; errata gives `n ≥ m+c`, as README | holds | none |
| 9.4 minimal reductions (HS 8.3.3–8.3.8) | `k[X²,X³]/(X⁵,X⁶)`, `J=(X³,X⁴)` | `I²=(X⁴)`, `I³=0`; `J∩mI=(X⁴)`, `mJ=0` | holds; minimality needed in (b) | none |
| 10.3 formal equidimensionality (HS B.4.1–B.4.6) | `k[x,y,z]_(x,y,z)/(yz,z²−x²z)`; (d) without catenarity | ideal `(z)∩(y,z−x²)`, dims `2,1`; initial ideal `z(y,z)`, one minimal prime; `dim R/p = dim S − dim S/mS` | README's one-way (e) right; (d) proof valid | none |
| 11.1 completion, fourth condition (HS 9.1.1, 9.1.2) | nilradical of `R̂`; `I=0`, non-reduced `R̂` | `N⊆(JⁿR̂)‾⊆J^{f(n)}R̂`, intersection `0`; `0̄R̂=0≠nil(R̂)` | holds | none |
| 11.2 permanence (HS 9.1.3, 9.1.4, 4.6.2; Stacks 032Y, 0331) | `k[ε]/ε²`; `k[x,y]_(x,y)/(xy)` | not reduced; completion reduced, normalization two lines, finite | holds | none |
| 12.4 asymptotic primes (HS 10.1.3, 10.2.4) | `(x²,xy)`; `I=0` in a domain; `I=R` | closures `xⁿmⁿ`, Ass `{(x),(x,y)}` = centres; `{0}` against nonzero centre; `∅=∅` | holds with `I` in no minimal prime | none |
| 12.5 Ratliff, dimension formula (HS 5.4.1–5.4.5, 5.4.8, B.4.7, B.4.8, B.5.1, B.5.2) | `k×k`, `I=k×0`; unit ideal in (a); `k[[x,y]]/(xy)`, `I=(x)` | `⋂=k×0`; `xₙ` in no associated prime; `gr=k[[y]][X]/(yX)`, both quotients dimension 1 | holds; README's two proof repairs valid | none |
| 13.1 colength, multiplicity mod `x` (HS 11.1.7, 11.2.2) | `k[[x,y]]/(x²,xy)`, `J=(y)`; `(x²,y²)⊆m²` | `ym=m²`, `e(m)=1`, `λ(R/y)=2`; `e=4=λ(R/J)` | holds; CM needed | none |
| 6.4 (c) Reid–Roberts–Vitulli route | `d=2`, `n=2`, three exponents | affine Carathéodory: coefficients `2/3` each, none `≥1`; conic form gives two exponents | statement true; input misattributed | C01 |
| `mem_idealIntegralClosure_iff_forall_valuationRing` | zero ring; universe of `V` | no domain receives a map, both sides true; `κ(P)` and its subrings live in `Type u` | holds | none |
| `…_forall_isNoetherianRing_valuationRing` | `R=k`, `I=0`, `r=1` | field `k` is a Noetherian valuation ring: `1∉0·k`, and `1∉0̄` | holds | none |
| `natCast_le_asymptoticSamuelFunction_iff` | `c=0`; zero ring; `I=0`, `r` nilpotent or not; `I` idempotent | `0≤v̄`, `R`; both true; `∞≥c`, `r∈nil` / `0<c`, `r∉nil`; `∞`, `e∈I` | holds | none |
| `height_le_analyticSpread_and_…` | `I=0`; `(x²,xy)`; `I=R` | `0≤0≤d`; `1≤2≤2`; `ℓ(R)=1>0` in a field, excluded by `hI` | holds | none |
| `IsKrullDomain`, `isKrullDomain_integralClosure` | field; valuation ring with no height-one prime; rank two; `k[t²,t³]` | clauses vacuous, `Frac=A`; clause 2 forces a field, fails; `R_P⊋R`; closure `k[t]` | definition separates | none |
| `IsFormallyEquidimensional`, local version | `k[[x,y,z]]/(xy,xz)`; `k[[x,y]]/(x²,xy)` | dims `2,1`: fails; one minimal prime: holds though embedded `m` | distinct from formally unmixed | none |
| `SatisfiesDimensionFormula` | `k⊆k[x,y]`, `Q=(x)`; `k[x]⊆k[x,x⁻¹]`, `Q=(x−1)` | `1+1=0+2`; `1+0=1+0` | holds | none |
| `isReduced_adicCompletion_iff_…` (HS 9.2.2) | `R` a field; `k[[x]]`, `S=k((x))` | `S=R=K`, finite; closure of `S` is `S` | matches source | none |
| `IsReesValuationSet` | `I=R`; `I=0` in a domain; `{v,v²}`; `v(I)=0` | `∅`; any one `v` with `supp=0`; removable, excluded; removable, so `v(I)>0` | determines the object | none |
| `IsReesValuationSet.exists_isEquiv` (HS 10.1.5, 10.1.6, errata) | integer thresholds against `w=min` | omission changing `w(x)` changes `{w≥p}` at `x^q`, `q` large | holds without Noetherian | none |
| `exists_isReesValuationSet` | field, `I=0`; `k×k[x]`, `I⊆0×k[x]`; `I⊆P` minimal, not maximal | no valuation: `∅` gives `R≠0`; idempotent `e∉P` has `v(e)=∞`; any DVR on `R/P` | hypothesis needed and sufficient | none |
| `…div_le_asymptoticSamuelFunction_iff` | `(x²)`, `p=1`, `q=2`; `I=0`, `{v}` | `v̄(x)=½≥½`, `2≥2`; `p≥1`: both fail for `x≠0` | holds, any ideal | none |
| `asymptoticSamuelFunction_eq_top_or_exists_div` | `k[x,y]/(xy)`, `I=(x)` | `v̄(x)=1`, `v̄(y)=0`, `v̄(x+y)=0` | holds | none |
| `…setOf_mem_associatedPrimes_eq` | `(x²,xy)`; `n=0`; zero ring | `{(x),(x,y)}` both sides; `R/R` has none; no valuations, `S=∅` | holds | none |
| `mem_idealIntegralClosure_of_mul_mem_of_le_height` | `n=0`; span the unit ideal; `x₀=0`, `x₁=1` | `r·x₀∈nil`, `x₀` in no minimal prime; `xₙ` in no associated prime; `r∈nil` | holds, `ht ≥ n+1` suffices | none |
| `height_eq_of_mem_associatedPrimes_…` | `n=0`; `m=0`; unit ideal | Ass`(R/nil)` minimal, height `0`; no primes; no primes | holds | none |
| `tfae_isUniversallyCatenary_…` (HS B.5.1) | `k[x,y]`; universe of `S` | all three; finite-type algebras used in the proof exist in `Type u` | holds | none |
| McAdam | Artinian, `I=0`; `k[[x,y,z]]/(xy,xz)`, `I=(x+y)` | `0̄=m`, `ℓ=0=dim`; `m=(Iⁿ)‾:xⁿ⁻¹`, `ℓ=1<2` | holds; hypothesis needed | none |
| Burch | `dim R=0`; `(x²,xy)` in `k[[x,y]]` | `(Iⁿ)‾=m` for `n≥1`; `xⁿmⁿ` has `m` associated, `ℓ=2` | holds | none |
| Rees's multiplicity theorem | `d=0`; `(x²,y²)⊆m²`; `(x²,y²)⊆(x,y²)`; `k[[x,y,z]]/(xy,xz)`, `(y,z,x²)⊆m` | `λ(R)=λ(R)`; `4=4`; `4≠2`; `e=1=1` but `x∉Ī` | holds; hypothesis needed | none |
| Böger | `(x²,xy)⊆(x)` in `k[[x,y]]`; `J⊄P`; `I=R` | `ℓ=2≠1`, excluded; `e(J_P)=0≠e(I_P)`; `ℓ=1≠∞`, excluded | holds | none |

- Downstream use: valuative criterion over every ring (§7.3 (b); from Downstream consumers), 5 clauses: ring, ideal → Mathlib `CommRing`, `Ideal`; `Ī` → base Conventions and §1.1 (`idealIntegralClosure`, same body); valuation ring → Mathlib `ValuationRing` on a domain; `φ(I)V` → `Ideal.map`; route → §§7.1 (a), 7.2, base §1.5. Stated in `Suggested.lean`; elaborates.
- Downstream use: Rees valuations (§§12.1–12.3; a headline), 7 clauses: Noetherian `R` → Mathlib; minimal primes → `minimalPrimes`; discrete valuations with support → `Valuation R ℤᵐ⁰`, `Valuation.supp`; `(Iⁿ)‾` → base; equivalence → `Valuation.IsEquiv`; `v̄_I` → §7.6 `asymptoticSamuelFunction`; existence → §§7.1 (c), 10.2 (e), 12.2 (b). Stated; elaborates.
- Downstream use: Rees's multiplicity theorem (§13.2; a headline, and the theorem the base lists as not treated), 6 clauses: local ring, `d` → `IsLocalRing`, `ringKrullDim`; formally equidimensional → §10.3 `IsFormallyEquidimensional`; `m`-primary `I ⊆ J` → `Ideal.radical`; `Ī` → base; `e` → `IsHilbertSamuelPolynomial`, `multiplicityCoefficient` (DeformationAndDerivedPatchingAlgebra §§3.11–3.12, PadicLocalLanglandsForGL2Qp §0.5); route → §§9.5, 12.5, 13.1, base §4.1. Stated; elaborates.
- Source locators read at the text: about 75 statements of huneke-swanson (Chapters 1, 4–6, 8–11, Appendix B; all 15 sampled targets), 7 errata entries, Stacks 00P8, 00PH, 02IJ, 032Y, 0331, 0334, 03GH, lejeune-teissier 0.2.1–0.2.4, lipman-1969 (5.1) with Remarks c), e), temkin-2023-relative-log A.1.1. The README flags no locator as unverified.
- Library declarations: 14 Mathlib names elaborated with `#check` (among them `convexHull_eq_union`, `TensorProduct.toIntegralClosure_bijective_of_smooth`, `Algebra.Smooth.flat`, `Ideal.ResidueField.map`, `Algebra.trdeg`); 27 further Mathlib and 14 Tau Ceti names located in the files the README gives; `TauCeti.Excellence.IsUniversallyCatenary` read in `TauCeti/RingTheory/UniversallyCatenary.lean`. No pinned declaration states Krull domains, the analytic spread, Rees valuations, the asymptotic Samuel function or formal equidimensionality.
- Cross-roadmap citations resolved: the base at the head of its open pull request, read in full (Conventions, §§1.1–1.6, 2.1–2.3, 3.1–3.3, 4.1, the Checks cited; its six repeated definitions have the same bodies, in another namespace); on main DeformationAndDerivedPatchingAlgebra §§3.11–3.13 and PartII §K3.6, PadicLocalLanglandsForGL2Qp §0.5, SchemeAndStackFoundations §§0.7a, 0.16, 0.17, 0.20, 0.21, 4.13, GroebnerGeometry §4.2, LogicAndDefinabilityInNumberTheoryPartII §6.3, ClassicalAdicEtaleCohomology §5.3, AdicSpacesPartIII §R2.10, TorsionCohomologyInfrastructure §0.7, AdicCoefficientsAndComparisonsPartII §4.2, LocalFieldsRamificationPartII Conventions.
- Dependency check: `depcheck: 51 roadmaps, 227 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the folder. Automatic checks: all passed.
- Elaboration of `Suggested.lean`: 18 `sorry` warnings and nothing else. One-tactic probe on a copy (`rfl`, `trivial`, `infer_instance`, `simp`, `constructor <;> simp`, `simp` with the file's definitions): 0 of 18 theorems close. The 32 elaborated types were compared with the README statements: no binder lost, generality equal; nothing was changed.
- Headlines: the README's 18 headline statements are all in `Suggested.lean`, on 14 definitions with real bodies; none is declared not statable, and none is a stand-in.

Overlap check: read IntegralClosureOfIdealsAndReductions (open head, whole README), DeformationAndDerivedPatchingAlgebra and its Part II, SchemeAndStackFoundations (on main, the cited sections and their ownership). Shared objects and owners: closure of an ideal, reductions, fibre cone, analytic spread, invariance of multiplicity — the base (which lists the valuative criterion, Rees valuations, `ht I ≤ ℓ(I) ≤ dim R` and Rees's multiplicity theorem as not treated); Hilbert–Samuel multiplicity, superficial elements of `m`-primary ideals over an infinite residue field, `R(X)`, formally unmixed rings — DeformationAndDerivedPatchingAlgebra §§3.11–3.13; finite-type height inequality and `dim A[Jt] ≤ dim A + 1` — its Part II §K3.6; catenary, Japanese, Nagata, excellent rings — SchemeAndStackFoundations. This roadmap cites each and owns none. Across the open heads, "Krull domain", "Mori–Nagata", "formally equidimensional" and "Rees valuation" occur as owned objects only here; the remaining owned terms were searched on main and in the roadmaps just named, not across every open head.

Source independence: 15 passages compared with 5 sources (huneke-swanson, lejeune-teissier, stacks-algebra, temkin-2023-relative-log, lipman-1969), none shared beyond forced definitions and formulas; largest share huneke-swanson, about 147 of 172 locators; contents compared with huneke-swanson: independent. Layers 7, 9, 11, 12, 13 come in the order of its Chapters 6, 8, 9, 10, 11, an order the *Needs:* lines force (11.3 needs 9.3; 12.2 needs 7.1, 7.5, 10.2; 12.7 needs 11.3; 13.2 needs 12.5), and their scopes differ: Layer 12 takes in §5.4, §9.3 and Appendix B.5, Layers 6, 8, 10 mix Chapters 1, 2, 4, 5 and Appendix B.

Research link: the valuative criterion and Rees valuations (Layers 7, 12) underlie the normalized blow-ups of Temkin (2023, Lemma A.1.1, Corollary A.1.2) and Lipman's complete ideals (1969, §5); `v̄_I` is Lejeune-Jalabert–Teissier's order function (2008, §0.2); Layer 13 is Rees's and Böger's multiplicity criterion (Huneke–Swanson 2006, Ch. 11). Rests on the README's Scope and on those texts, read.

## Not verifiable

- flenner-manaresi: recorded as uncertified; cited only to place the `j`-multiplicity criterion outside the roadmap.
- das-roy Lemma 3.1, kodiyalam-verma Theorem 1, illusie-temkin-viii §2.2, ma-schwede Appendix A, ega-iii-1, ega-iv-2: cached, outside the sample, not opened.
- lejeune-teissier Remarque 0.2.2: the extraction cannot tell the subscript `in` from `iⁿ`; with `iⁿ` the remark is correct, so no source issue is recorded for it, and the earlier review's entry on it should not be relied on.
- The open revisions of SchemeAndStackFoundations and DeformationAndDerivedPatchingAlgebra were not read; no id cited here was found dropped by an open revision.
- The formalisations the base names as related work (PaperLib and others) were not available; `Suggested.lean` was not compared with them.

Automatic checks set aside as false positives: the citation resolver lists five Lean names as found nowhere; three are theorems this roadmap's own `Suggested.lean` declares in the namespace of its Rees-valuation predicate, and two are the names SchemeAndStackFoundations §0.20 on main proposes for its theorems on complete local rings.

## Source issues

- **Error** in huneke-swanson at Proposition 5.2.4, p. 102: the source says the closure of `R[It]` in its total ring of fractions is `⊕ (IⁿR̄)‾tⁿ` for every ring; it should be for domains (or reduced rings with finitely many minimal primes), since `k[ε]/(ε²)`, `I = 0` fails; affects a stated result.
- **Error** in huneke-swanson at Theorem 6.8.3 (3), Proposition 6.8.4 and the last sentence of Proposition 6.8.2, pp. 139–140: the source says rank-one discrete valuation rings alone test the closure over Noetherian rings; it should also admit the fields `κ(P)`, since `R = k`, `I = 0`, `r = 1` fails; affects a stated result.
- **Misprint** in huneke-swanson at Corollaries 8.3.9 and 8.4.3, pp. 165, 167: the source states `ht I ≤ ℓ(I) ≤ dim R` for every ideal; it should be for proper ideals, since the unit ideal of a field has `ℓ = 1 > 0`; affects a stated result.
- **Misprint** in huneke-swanson at Theorem 5.4.6 and Proposition 5.4.7, p. 109: the source states McAdam's and Burch's results for every ideal; it should be for proper ideals, since for `I = R`, `dim R = 1`, `ℓ = dim R` and no associated prime exists; affects a stated result.
- **Error** in huneke-swanson at Theorem 8.6.6, second paragraph, p. 173: the source says a reduction with reduction number `n` yields general `l`-generated reductions with reduction number at most `n`; it should assume an `l`-generated such reduction, since `(x, y)²`, `l = 2`, `n = 0` fails; affects a stated result.
- **Error** in huneke-swanson at Theorem 10.2.2 (1), p. 200: the source says every ideal of a Noetherian ring has Rees valuations; it should exclude ideals inside a prime both minimal and maximal, since the zero ideal of a field has none; affects a stated result.
- **Error** in huneke-swanson at Corollary 10.2.4, p. 202: the source says the asymptotic primes of every ideal are its Rees centres; it should assume `I` in no minimal prime, since `I = 0` in a domain gives `{0}` against a nonzero centre; affects a stated result.
- **Error** in huneke-swanson at Theorem 10.4.2, p. 209: the source says `ℓ(I_P) = dim R_P` makes any prime `P` a Rees centre; it should require `P ⊇ I`, since `I = (x)`, `P = (y)` in `k[x, y]` fails; affects a stated result.
- **Error** in huneke-swanson at Proposition 10.4.3, p. 209: the source gives `trdeg = dim R̂/q − 1` for Rees valuation rings of every ideal; it should assume `I` in no minimal prime, since a transcendental-arc valuation ring is a Rees valuation ring of `0`; affects a stated result.
- **Error** in huneke-swanson at Lemma B.4.6, p. 417: the source says `gr_m(R)` is equidimensional exactly when `R` is, for universally catenary `R`; only "`R` equidimensional implies `gr_m(R)` equidimensional" holds, since `k[x, y, z]_(x,y,z)/(yz, z² − x²z)` refutes the converse; affects a stated result.
- **Gap** in huneke-swanson at the proof of Lemma B.4.7, pp. 417–418: the case `Q = PR[X]` uses the false direction of Lemma B.4.6; it should go through universal catenarity of the complete local domain and Theorem B.5.1 (1) ⇒ (3); affects the proof.
- **Gap** in huneke-swanson at the proof of Theorem B.5.2, p. 419: the source writes every finite module over the completion as the completion of a finite `R_P`-module; this fails for `k[[x, y]]/(y − f(x))`, `f` transcendental, and the local flatness criterion should be used; affects the proof.

## For the human reviewers

- The base roadmap, IntegralClosureOfIdealsAndReductions, is another author's open pull request (#4514) and is not on main; every "base §" citation was resolved at that head, and this pull request cannot merge before it.
- The Huneke–Swanson text read is the operator-held copy of the authors' online version; its numbering exchanges 8.3.5 and 8.3.6 against the print, which the README's References state.
- huneke-swanson carries about 147 of 172 locators, and Layers 7, 9, 11, 12, 13 come in the order of its Chapters 6, 8, 9, 10, 11; the dependency lines force that order and the layer scopes differ (see Source independence).
- About a dozen Checks restate Huneke–Swanson's examples in the roadmap's own words with locators (Examples 2.3.3, 8.1.11, 8.3.4, 8.5.6, 10.4.6 among them); kodiyalam-verma is an unrefereed preprint cited only to place an item outside the roadmap.
