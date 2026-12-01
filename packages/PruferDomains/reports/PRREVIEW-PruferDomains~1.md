# Review of PruferDomains (pull request #3405 at e963145)

**Verdict:** accepted

**Summary.** Accepted: no finding. Every statement, proof route and Check was recomputed and each of the thirteen targets was read against its source at the locator; all hold as written, the Lean statements agree with the README, and none closes by one tactic. There is one small correction (the neighbouring roadmap's §1.1 already states a special case of 4.2 with 4.3) and one format note, neither blocking. Two points are left for the human reviewers: the share of unpublished lecture notes among the sources, and how closely five routes track those notes' proofs.

## C01 — The scope paragraph says the roadmaps on main state none of these theorems, but LocalFieldsRamificationPartII §1.1 states a special case of 4.2 with 4.3

A reader of the two roadmaps cannot tell that one object is stated in both, and an implementer may prove it twice. LocalFieldsRamificationPartII §1.1 (its README, lines 309–313) proves that for a valuation ring `V` of `K`, a finite extension `L/K`, and a `V`-subalgebra `A ⊆ L` integrally closed in `Frac A`, every localization of `A` at a prime is a valuation ring. This is 4.3 with `R = V` applied to `Frac A` (the integral closure `C` of `V` in `Frac A` is Prüfer, and `C ⊆ A`), followed by 4.2 (a) ⇒ (b) for the overring `A` of `C`, read through 1.3. The neighbours section (line 481) describes §1.1 only as calling such rings Prüfer.

Smallest change: in "Neighbouring roadmaps on main", add that §1.1 there is the case `R = V`, `L/K` finite, of 4.3 followed by 4.2, owned by that roadmap with its own route, and that 4.3 here is the statement over an arbitrary Prüfer base and algebraic extension; and in "Scope and ownership" (line 503) say "state none of the theorems above in this generality".

## N01 — Two instances are cited by their auto-generated names

`ValuationRing.instIsBezout` (4.2, lines 414 and 427) and `Localization.subalgebra.instIsFractionRingSubtypeMemSubalgebra` (lines 419, 429, 587) resolve at the pin, but they are unnamed instances (`Mathlib/RingTheory/Valuation/ValuationRing.lean` line 381, `Mathlib/RingTheory/Localization/AsSubring.lean` line 139) whose names change when the instance statement does, and neither string occurs in the Mathlib sources. Describing them as instances ("Mathlib's instance `IsBezout R` for a valuation ring `R`", "the instance `IsFractionRing S K` for `S : Subalgebra A K`"), as 4.3 already does for `IsIntegrallyClosedIn (integralClosure R L) L`, would survive a rename.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 `IsPruferDomain` | field; `ℤ[√−5]`, `P=(2,1+√−5)`; `k[x,y]`, `(x,y)`; `ℤ[x]`, `(2,x)` | field: only nonzero ideal `⊤`, unit. `P²=(4,2+2√−5,−4+2√−5)`, `2(1+√−5)−(1+√−5)²−4=2`, so `P²=(2)`. `(R:(x,y))=R`, `(R:(2,x))=R`. | holds; Gotti I Def. 1 (its text, line 17) | none |
| 1.2 two generators | `(0,0)`; `n=3` induction | `(0,0)=⊥` excluded by `≠ ⊥`. `IJ = c₁I₃⁻¹+cₙI₃⁻¹ = I₃I₃⁻¹ = R`, middle terms absorbed since `c₁I₁⁻¹, cₙI₂⁻¹ ⊆ R`. | holds; Gotti I Prop. 5 (line 42) | none |
| 1.3 local characterization | `P=⊥`; field; `k[x,y]_(x,y)` | `P=⊥`: localization is `K`, a valuation ring. `x/y=f/s ⇒ xs=yf ⇒ y∣s ⇒ s(0,0)=0`. (c) is verbatim the hypothesis of Mathlib's flatness theorem (TorsionFree.lean l.126). | holds; Gotti I Prop. 6 (line 62) | none |
| 1.4 Dedekind ⇔ Noetherian Prüfer | field; `ℤ[√−5]`; algebraic integers | field: both sides true (Mathlib's Dedekind includes fields). `2^(−1/2^(n+1))` has `2^(n+1)`-th power `1/2`, not integral: chain strict. | holds; `simp`/`aesop` do not close it | none |
| 2.1 cancellation | `I=0` in (b) and (c); `k[x,y]` | (b) excludes `I=⊥` (`0·R=0·0`). (c) at `I=0`: `J=0=0·K`. `ab=xa²+yb²`, `yb=ra`, `b(1−r)=xa`. `(x,y)(x²,y²)=(x,y)³`, `xy∉(x²,y²)`. | holds; Gotti I Prop. 8 (line 94) | none |
| 2.2 distributivity | field; `ℤ` with 4, 6, 9; `k[x,y]` | `(4)∩(3)=(12)=(12)+(36)`. `(x)∩(x,y)=(x)` vs `x(x,y)∌x`. `(x²,xy)∩(xy,y²)=(xy)` vs `(x²y,xy²)∌xy`. (c)⇒(a): `rb∈(a)`, `(1−r)a∈(b)`. | holds for all ideals; Gotti I Prop. 9 (line 131) | none |
| 2.3 `(I+J)(I∩J)=IJ` | `I=0`; `ℤ`; `k[x,y]`; `ℤ[x]` | `I=0`: `0=0`. `gcd·lcm=mn`. `(x,y)(xy)∌xy`. `(2,x)(2x)=(4x,2x²)∌2x`. Valuation ring, `I⊆J`: both sides `JI`. | holds for all ideals; LQ Ex. VIII-10 (print p. 475, line 23016) states f.g. case, as README says | none |
| 2.4 content formula | `f=0`; field; `ℤ[√−5]`; `ℤ[x]`; `k[x,y]` | `c(0)=0` both sides. `fg=4+4X+6X²`, `c=(2)=P²`. `(4,x²)∌2x∈(2,x)²`. (⇐): `u₁+v₁=ab`, `u₁v₁∈(a²b²)`, `u₁²∈(u₁²+v₁²,u₁v₁)`, so `(𝔞𝔟)²=(a²b²)`. | holds; LQ Ex. VIII-12 and VIII-9 (lines 23043, 23007; solutions 23339, 23486) | none |
| 3.1 torsion-free ⇒ flat | field; zero ideal; `(2,x)⊂ℤ[x]` | `IsTorsionFree` at pin: regular `r` acts injectively = nonzero `r` in a domain. `x₂a_j=x₁b_j`; `a₁` unit drops `x₂`, else `1−a₁` unit drops `x₁`. `xs=2f ⇒ 2∣s`. | holds; LQ VIII-4.4 (p. 462), VIII-4.1 item 2 (p. 460), XII-3.2 item 2b (p. 692) | none |
| 3.2 f.g. torsion-free ⇒ projective | field; `M=0`; `ℚ` over `ℤ`; `(2,x)` | `n=0`: `N=0`. `ℚ`: divisible, not in a free module. Splitting `N≅(N∩Rⁿ⁻¹)⊕𝔞` needs `𝔞` invertible or zero. | holds; LQ XII-4.1 (p. 698), XII-4.5 items 1–2 (p. 699) | none |
| 4.1 roots with a unit coefficient | `u=0`; degree 1; `ℤ_(2)`, `2X²+X` | `u=0`: `IsInteger R 0` and `0⁻¹=0`. `2·¼−½=0`, `u⁻¹=−2`. `q(u)=cₙuⁿ+cₙ₋₁uⁿ⁻¹+…=0`; leading coefficient non-unit + unit = unit. | holds; Gotti II Lemma 6 (its text, line 89), which assumes `u≠0` | none |
| 4.2 overrings | field; `k[t²,t³]`; `ℤ[2i]` | `(R:𝔪)=k[t]`, `𝔪k[t]=𝔪`. `(2,2i)=2ℤ[i]`, conductor `ℤ[i]`. `X−∑cᵢX²ⁱ` has `X`-coefficient 1. Subalgebra of a field is a domain (instance `Subalgebra.isDomain`). | holds; Gotti II Prop. 4, Thm 7 (lines 65, 106) | none |
| 4.3 Krull | `R=K`; `ℤ⊂ℚ(i)`; `L=ℚ̄` | `R=K`: closure is `L`, a field. `ℤ[i]` PID. `p=ap₁`, `c(p₁)=R_P`, unit coefficient survives in `S_M`. | holds; Gotti II Thm 9 (line 132) | none |
| C01: LocalFieldsRamificationPartII §1.1 | `A⊆L` integrally closed in `F=Frac A` | closure `C` of `V` in `F` has `Frac C=F`, `C⊆A`; 4.3 then 4.2 give `A` Prüfer | special case stated on main | small correction |

- Source locators checked against the text: 21 (Gotti I: 8; Gotti II: 4; Lombardi–Quitté: 9, printed page = PDF page − 32); all agree.
- Library declarations opened at the pin: 45 by file and line, 7 more by `#check` (including the two instance names of N01 and both instance-search claims); none missing.
- Cross-roadmap citations resolved on main: LocalFieldsRamificationPartII §1.1 (line 307) and §1.5 (line 516), VectorBundlesAndIsocrystals Layer 3 (line 772); all as described.
- Automatic checks: all passed. Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`.
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning; the 13 elaborated types were compared with the README statements, no binder lost, nothing changed.
- One-tactic probes (`simp`, `aesop`, `infer_instance`, `simp_all`) on 1.2, 1.4, 2.3, 2.4, 4.1, 4.3: none closes. No `set_option`, no sorried data, one `import Mathlib`.
- Headline theorems of the overview (1.3, 1.4, 2.1–2.4, 3.1, 3.2, 4.2, 4.3) are all stated in `Suggested.lean`; nothing is declared not statable.
- Duplication: no Prüfer domain in pinned Mathlib (only the TODO at `RingTheory/Flat/TorsionFree.lean` line 32) or pinned Tau Ceti; 3.1 (a) ⇒ (b) is cited from Mathlib, not restated.

Overlap check: the three closest-roadmap lists are empty; read LocalFieldsRamificationPartII (Layer 1), VectorBundlesAndIsocrystals (Layer 3) and the open PadicallyClosedFields (its line 401, a Prüfer ring used as a tool); shared: Prüfer-ness of integrally closed algebras over a valuation ring, owner LocalFieldsRamificationPartII §1.1 for that case, this roadmap for the general theorems (C01).

Source independence: 20 passages compared with 3 sources (13 statements at their locators, 6 routes and one docstring); longest shared run 8 words, in the definition and in the statement of 4.1, both forced by the mathematics; largest share Lombardi–Quitté, 9 of 21 locators (Gotti's two notes together 12); contents compared with Lombardi–Quitté Chapters VIII and XII and with both Gotti notes: independent (1.4, 2.3, 2.4 and Layer 3 are not in the notes; the order 1.2, 1.3 before Layer 2 and 4.1 before 4.2, 4.3 is forced by the Needs lines).

Research link: 1.3, 3.1, 4.2 and 4.3 are the Prüfer-domain facts used by LocalFieldsRamificationPartII §§1.1, 1.5 (Aïd 2025; Temkin 2017, as that README cites them) and by the Prüfer charts of VectorBundlesAndIsocrystals Layer 3; rests on the README's neighbours section and those two READMEs.

## Not verifiable

- The atlas-lean and math-proof/lemma repositories named under "Prior formalization" were not opened; the description of their declarations is unchecked.
- Ownership against open pull requests was checked by searching the open heads for Prüfer domains and rings only.

## Source issues

- **Misprint** in Gotti, Prüfer Domains I at Proposition 5 (b), p. 2: the source says every ideal with two generators is invertible; it should be every nonzero such ideal, as the zero ideal is not invertible; affects nothing.
- **Misprint** in Gotti, Prüfer Domains I at Example 2, p. 1: the source names the ring of integer-valued polynomials Int(R); it should be Int(ℤ); affects nothing.
- **Misprint** in Gotti, Prüfer Domains II at Lemma 6, proof, p. 3: the source writes the polynomial with every term indexed by n; it should be the sum of `cᵢ xⁱ` for i from 0 to n; affects nothing.
- **Gap** in Gotti, Prüfer Domains II at Theorem 7, proof of (a) ⇒ (b), pp. 3–4: the source concludes that `T_M` equals `R_P` because `R_P` is local; it should use that the maximal ideal of `T_M` contracts to `P`; affects nothing.

## For the human reviewers

- Scope: 12 of the 21 locators point to F. Gotti's MIT lecture notes, which are unpublished; the remaining 9 to Lombardi–Quitté (arXiv:1605.04832v4 of a published book). The README cites no refereed primary source for 1.2, 1.3, 2.1, 2.2, 4.1–4.3.
- Licence: the routes of 1.2, 1.3, 2.1, 2.2 and 4.1 follow the proofs in Gotti's notes step for step with the same letters (for example `I₁, I₂, I₃, J` in 1.2), condensed and reworded; no shared run exceeds 8 words.
- Licence: `TauCetiRoadmap/PruferDomains/README.md` line 514 records that atlas-lean carries a notice restricting machine-learning use; the review did not open that repository.
