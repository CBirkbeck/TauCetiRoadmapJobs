# Review of HigherLocalFieldRamification (pull request #9705 at a5d5675)
**Verdict:** needs changes

**Summary.** Changes are needed: the stated tower condition does not imply elimination of ramification, the finite-level filtration uses the wrong embedding count and valuation normalization, and the claimed Kummer pairing has a nontrivial kernel. There are twelve findings, three small corrections and no format notes. The automatic checks and Lean elaboration pass; several source locators, including the final 2007 edition, remain unverified and are recorded for human review.

## R01 (P1) — Condition C admits towers that never make the pair standard

The conclusion of §1.4 cannot supply the controlled standardization used downstream. In `TauCetiRoadmap/HigherLocalFieldRamification/README.md`, lines 235–239, the absolute congruence allows a first uniformizer to remain unchanged throughout the tower. Here is a separable-tower counterexample in dimension three. Put `E = 𝔽₂((s))((t))`, `K₀ = 𝔽₂((u))((s))((t))`, and `K = K₀(θ)`, `θ² = tu`. This is case (c), and `E` is algebraically closed in `K`: adjoining a square root of `tu` introduces no square root of an element of `E`, since the independent `u` exponent remains odd. Set `x₀ = s` and `E_n = E(x₁,…,x_n)`, where `x_{n+1}² − t x_{n+1} = x_n`. Each step is separable, has first ramification index one and purely inseparable residue degree two; `(t,x_n)` is a parameter system. With `v¹(t)=1`, both `v¹(t²−t)` and `v¹(x_{n+1}²−x_n)` equal one. Thus the stated Condition C holds with `c=1`, but `v¹(θ)=1/2`, so `KE_n/E_n` has first ramification index two for every `n`.

Restore the relative approximation condition, with its fixed valuation normalization and the intermediate fields required by the source. Abrashkin's readable preprint, [arXiv:math/0503200v1](https://arxiv.org/abs/math/0503200v1), §2.6, printed p. 8, requires a positive lower bound for the valuation of a **ratio minus one**, in an interleaved tower; it does not use the absolute difference in this README. The example above gives `v¹(t²/t−1)=0`, so that condition excludes it.

## R02 (P1) — Embeddings of the whole extension cannot be identified with embeddings of its constants

The definition in §2.3, lines 315–325, gives the wrong Herbrand function on `J_r` when `r<N`. Take `K=𝔽₃((u))((t))` and `E=K(s)`, `s²=u`, with their standard F-structures. For `r=1`, both constants fields equal `𝔽₃((t))`. Nevertheless, `I_{E/K,0̄₁}` has two elements, whereas `I_{Ẽ(1)/K̃(1)}` has one. Both embeddings fix the constants parameter `t`, so using the cardinality of the full embedding set in the displayed integral gives `φ(j)=2j` on `J₁`; the identity extension of constants requires `φ(j)=j`.

Define the level-`r` construction on `E(r)/K(r)`, pull its filtration back along restriction, and use the level-`r` embedding count in its Herbrand integral. Abrashkin 2004, §2.2, printed p. 305, distinguishes this pullback from the one-dimensional Herbrand function. The problematic identification also appears in arXiv:math/0503200v1, §3.3, printed p. 14; copying that identification does not resolve the cardinality discrepancy.

## R03 (P1) — Renormalizing after the auxiliary constants extension changes the lower filtration

The claimed independence of `E'` in §2.3, line 321, fails with `v_{Ẽ(r)}`. Let `k=ℚ₃(ζ₃)`, `π=ζ₃−1`, `K=k{{u}}`, and `E=K(v)`, `v³=u`. The pair is already standard, and `τ(v)=ζ₃v` is a nontrivial `K`-automorphism. Choosing auxiliary constants `E'=k` gives `v_E(τv−v)−v_E(v)=(1,0)`. Choosing instead `E''=k(√π)` gives `(2,0)` under the README's normalized valuation of `EE''`. At `j=(3/2,0)`, the same automorphism is therefore excluded by one choice and included by the other.

Use the unique extension of the original valuation `v_{E(r)}` to the auxiliary field, rather than its newly normalized valuation. This is precisely the valuation written in arXiv:math/0503200v1, §3.3, printed p. 14, in the lower-numbering formula.

## R04 (P2) — The ramification and Krasner statements need separable extensions

The quantifiers in §2.3, lines 315 and 333–338, and §2.5, lines 397–405, include purely inseparable extensions. For `K=𝔽₂((t))`, `L=𝔽₂((s))`, `s²=t`, the degree and ramification index are two, but there is only one embedding. The stated integral gives `φ(j)=j/2`, contrary to the asserted identity below a positive break. Its multiplicities have product one, whereas `[L:KL(0)]=2`. Moreover `F=X²−t` has derivative zero, so `v_L(δ(F))=∞`; there is no last ramification edge giving the finite expression in Corollary 3.4.

Require finite separability in these finite-level ramification and Krasner statements, and in the towers to which their composition law applies. Keep purely inseparable extensions in the elimination theorem and vector-index statements, where they are explicitly needed. The cited supplier `TauCetiRoadmap/RamificationOfCompleteDiscretelyValuedFields/README.md`, §§4a.1–4a.2, likewise supplies the separable theory.

## R05 (P1) — The principal-unit Kummer pairing is not perfect before quotienting by powers

The right kernel in §0.3, line 136, is nontrivial. Take `p=2`, `M=1`, `K=ℚ₂`. The element `9=3²` belongs to `1+2ℤ₂` and is not one, but its Kummer value against every Galois element is `σ(3)/3=1`. Quotienting the left group by an annihilator cannot remove this right kernel. This ratio is also the pinned formula in `TauCeti/FieldTheory/Kummer/Character.lean`, `MonoidHom.algebraMap_kummerCharacter`, line 104.

State perfectness against the image of `U=(1+p𝒪_K)^×` in `K^×/K^{×p^M}`, equivalently `U/(U∩K^{×p^M})`, and send the compact sets to that quotient when defining annihilators. The readable preprint, §8.2, printed p. 34, introduces the induced pairing without asserting the unquotiented perfectness added here.

## R06 (P1) — The recursive compact family is empty already in dimension one

The recursion in §0.1, lines 85–88, requires every `C_a` to belong to `C_b(𝔽_q)={𝔽_q}` and also requires `C_a={0}` for sufficiently negative `a`. Since `𝔽_q≠{0}`, no sequence of coefficients satisfies both requirements. Thus `C_b(𝔽_q((t)))` is empty and cannot contain a set covering the sequentially compact singleton `{0}`, contradicting Proposition 1.1.

Allow zero coefficient sets explicitly, for example `C_a∈C_b(K^{(1)})∪{{0}}`. With that repair, change the Check at line 100 to say that the balls `t^a𝒪_K` form a **cofinal subfamily**: arbitrary allowed zero coefficients also give sets such as `𝔽₂[[t²]]`, which are not balls. The analogous defective recursion is in arXiv:math/0503200v1, §1.2, printed pp. 4–5.

## R07 (P2) — The rank-one and rank-N valuation rings are used interchangeably

The Check in §0.1, line 105, and the Epp argument in §1.3, line 212, cannot use the same `𝒪_K` as the integral-basis and Eisenstein statements in §1.2. For `K=𝔽_p((t₂))((t₁))`, `v_K(t₂^{-n})=(0,−n)<0`, so these terms lie outside the rank-two valuation ring, although they lie in the first valuation ring. The rank-two ring is not a discrete valuation ring and does not define the complete trait required by Epp. Conversely, in the first valuation ring `t₂` is a unit and cannot be the constant coefficient in the stated maximal-ideal Eisenstein condition.

Declare separate notation for the full rank-`N` ring and the first valuation ring. Keep the former in §1.2; use the latter in the Check and in the complete-trait morphism. The distinction is explicit in the supplier `TauCetiRoadmap/HigherLocalClassFieldTheoryFoundations/README.md`, §0.3, lines 148–156.

## R08 (P2) — Empty coefficient supports need the source's zero convention

The invariants in §1.4, lines 242–245, do not satisfy the stated convergence when the constant part is zero. For the reduced Artin–Schreier coefficient `ξ=t₁^{-1}t_N^{-1}`, that part is zero, so the README's `A=v¹(ξ'_E)` equals `∞`, not zero. In towers adjoining successive `p`-power roots of the constants parameters, the nonconstant exponent remains `−1`, hence `A_i=∞` throughout. The supports defining `B_i^{(s)}` for `s≥1` are empty as well. These values do not tend to zero.

Define `A` and each `B^{(s)}` to be zero when its coefficient support is empty, and carry this convention to every tower analogue. Abrashkin, arXiv:math/0503200v1, §2.7, printed p. 9, explicitly imposes both conventions; the ordinary valuation of zero is not their replacement.

## R09 (P2) — The construction E{{t}} does not cover LC(1)

The universal assertion in §1.1(a), line 170, is not defined on the stated one-dimensional objects. For `(𝔽_p((t)),𝔽_p)`, its coefficient field has no nontrivial discrete valuation, whereas the supplied construction `E{{t}}` requires a complete discretely valued coefficient field. In mixed characteristic, take `K=ℚ_p(√p)` and the exceptional constants field `E=ℚ_p`; `E{{t}}` is two-dimensional and cannot be the asserted closed one-dimensional subfield `K₀`. The supplier's hypotheses are in `TauCetiRoadmap/HigherLocalClassFieldTheoryFoundations/README.md`, §0.2, lines 116–144.

Restrict this construction, and the statements involving `E^{(1)}`, to `N≥2`. State the `N=1` case separately using the already asserted standardness and `K₀=K`.

## R10 (P2) — Multiplicity one is prime to p away from every edge

The equivalence in §2.3, lines 337–338, contradicts the preceding clause. In the identity extension, every positive `j` has multiplicity `1`, which is prime to `p`, but `j≠0̄_r`. The same issue occurs beyond the break of a nontrivial Artin–Schreier extension: for `p=3`, break one, the multiplicity at `j=2` is one.

Restrict the prime-to-`p` assertion to edge points, and state separately that positive edge multiplicities are nontrivial powers of `p`; multiplicity one remains allowed at nonedges. This changes the false equivalence without changing the intended tame/wild distinction.

## R11 (P2) — The Artin–Hasse integrality input already has an owner

The proof route in §1.4, lines 256–265, uses `E(X)∈ℤ_p[[X]]` but lists only ordinary `PowerSeries.exp` for this input. Ordinary exponential does not supply this integrality: at `p=2` its quadratic coefficient is `1/2`, while the Artin–Hasse series has quadratic coefficient `1`. The exact all-primes integrality theorem, including the inverse series, is already a target of `TauCetiRoadmap/PadicDifferentialEquationsAndRigidCohomology/README.md`, §RD.1.63, lines 3336–3356, on main.

Cite that section in §1.4's needs and supplier contracts for integrality; retain the special congruence as this roadmap's target. This gives the proof its existing supplier instead of leaving the shared construction without an ownership citation.

## R12 (P2) — The opening assertion excludes the canonical one-dimensional filtration

The Summary, lines 3–6, says that the absolute Galois group has no canonical ramification filtration under hypotheses that include `N=1`. For `K=𝔽_p((t))`, the first residue field is the perfect field `𝔽_p`, and the classical upper filtration is canonical. The roadmap itself identifies this case in §2.3, lines 344–347.

Replace the opening claim with: “In dimensions greater than one, the first residue field is imperfect, so the classical perfect-residue-field theory alone does not supply the filtration developed here. We use Abrashkin's filtration relative to an F-structure.”

## C01 — Suggested.lean contains an elementary example rather than a headline acceptance test

The two admitted theorems in `TauCetiRoadmap/HigherLocalFieldRamification/Suggested.lean`, lines 49–57, prove order properties of a freely supplied piecewise affine function. They neither construct the ramification filtration nor identify this function with a field extension's Herbrand function. They are properties of the example at README §2.3, not the headline theorems listed at lines 20–23. Move these example properties and their auxiliary definitions to README Checks, or explicitly retain them as sanity checks rather than acceptance targets. The missing-carrier explanation can remain, with Krasner's theorem named explicitly. The scratch probes did not close either theorem with `simp`, `rfl` or `infer_instance`; this correction concerns what they test, not a claimed one-tactic proof.

## C02 — Polynomial.X_pow_sub_C is not a pinned declaration

The pointer in README §0.3, line 142, cannot be followed. The pinned `Mathlib/FieldTheory/KummerExtension.lean` instead contains `X_pow_sub_C_splits_of_isPrimitiveRoot`, line 69, and the Kummer-extension results in that module; `Polynomial.X_pow_sub_C` is absent. Cite the module and the actual declaration needed, or write `X^n−C a` as a polynomial expression rather than a declaration name.

## C03 — Put the supplier's end goal in the opening sentences

The connection to LocalAnabelianGeometryPartIII appears only in the third paragraph, lines 25–30. Its first two sentences should name the end goal and the route already given by that consumer. For example: “This roadmap supplies the ramification and P-topological structures used in LocalAnabelianGeometryPartIII's two-dimensional local anabelian theorems, through its higher field-of-norms comparison. It develops the required higher-local-field theory in every dimension.” The consumer's §§5–9 state that chain; no new scope is needed.

## Questions for the author

- Which exact statement proves the complete first-residue-field quotient and induced filtered isomorphism in §2.4, lines 374–381? Abrashkin 2004 §2.2 supports the constants pullback, but I could not read Abrashkin 2002 Proposition 10 or the cited 2003 proof of Proposition 5.2, so I cannot certify the kernel description or all hypotheses from those references.
- Which locator in Hyodo 1986 or Ax 1970 supplies the arbitrary-dimensional imperfect-residue fixed-field statement and the asserted proof route in §2.1, lines 281–287? The preprint states the result, but neither cited proof was readable here; the PadicPeriodRings contract supplies only its perfect-residue case.

## Verified sound

The following computations test the statements; “fails” refers to the numbered finding, not to Lean elaboration. Unavailable source proofs are not certified by a successful example.

| statement | instances tried | computed left side | computed right side | result / change |
|---|---|---|---|---|
| Conventions; `RamificationIndexSet` | N=0,1,2 | J(0)=∅; J(1)=ℚ≥0 | (1,−100)>0 in J₂; J₁(100)<J₂(0,0) | Lexicographic and disjoint-union conventions agree |
| Summary | K=𝔽₂((t)), N=1 | residue field 𝔽₂, perfect | classical canonical upper filtration exists | fails: R12 |
| 0.1 coefficient recursion | N=1, k=𝔽₂ | allowed coefficients must equal 𝔽₂ | negative coefficients must equal {0} | empty family: R06 |
| 0.1 one-dimensional Check after repair | coefficients nonzero only at even nonnegative powers | resulting set 𝔽₂[[t²]] | no ball tᵃ𝔽₂[[t]] equals this set | cofinality, not equality: R06 |
| 0.1 higher-dimensional Check | t₂⁻ⁿ in 𝔽₂((t₂))((t₁)) | v¹=0; v=(0,−n) | first ring: yes; rank-two ring: no | R07; sequence unbounded in coefficient field |
| 0.2 duality/topology | M=1, K=𝔽₂((t)); D=tO,O,t⁻¹O | AS images have sizes 1,2,4 | annihilator indices 1,2,4 | finite indices agree with Krull topology |
| 0.2 prime variation | M=1, K=𝔽₃((t)), D=t⁻¹O | classes 1,t⁻¹ span dimension two | quotient image size 9 | same finite-index mechanism |
| 0.3 Kummer perfectness | K=ℚ₂, p=2, M=1, u=9 | u≠1; u=3² | every pairing value σ(3)/3=1 | fails: R05 |
| 0.4 embeddings and parameters | f on 𝔽₂((t)), f(t)=t² | ambient valuation of f(t)=2 | image's normalized valuation of f(t)=1 | correct only with “of f(K)” as written |
| 0.4 determination | coefficient field 𝔽₄, t fixed | id(a)=a; Frobenius(a)=a²≠a | both send t to t | coefficient-field restriction is necessary |
| 0.4 compact-set transport | identity; finite set {0,1} | image {0,1} | finite sequentially compact set | compatible with `IsSeqCompact.image` |
| 1.1 standard pair | K=𝔽₃((u))((t)), E=𝔽₃((t)) | v(t)=(1,0), v(u)=(0,1) | E parameter t extends by u | standard |
| 1.1 quadratic Check; 1.3 co-Epp | θ²=tu, p=3; E'=E(√t) | before extension e¹=2 | after extension parameters √t,√u; relative e¹=1 | advertised standardization works |
| 1.1(a), one-dimensional case | K=ℚ₃(√3), E=ℚ₃ | dimension K=1 | dimension E{{u}}=2 | fails: R09 |
| 1.2 integral basis/Eisenstein | s²=u over 𝔽₃((u))((t)) | O_E=O_K⊕O_Ks; v(s)=(0,1) | X²−u has final-residue Eisenstein constant u | rank-two formulation agrees |
| 1.2 ring convention | same s²=u | s is a unit in first valuation ring | s lies in rank-two maximal ideal | distinguishes rings: R07 |
| 1.3 boundary | standard pair, including N=1 | choose E'=E | degree 1; same parameters | existence statement consistent |
| 1.4 Condition C | R01 separable tower, p=2 | both absolute error valuations =1 | relative first ramification index remains 2 | fails: R01 |
| 1.4 reduced-coefficient invariants | ξ=t₁⁻¹t_N⁻¹; constants root tower | literal A_i=∞; empty higher supports | claimed limits 0 | fails: R08 |
| 1.4 Artin–Hasse input | p=2, coefficient of X² | exp(X+X²/2+…): 1 | exp(X): 1/2 | specialized supplier required: R11 |
| 2.1 fixed fields | characteristic p; a=t₁^(1/p) | every automorphism fixes unique root a | a∉K, a∈R(K) | radical closure is essential |
| 2.1 characteristic zero boundary | N=1, K=ℚ₃; element 3 | every Γ_K element fixes 3 | 3∈K | consistent; general proof not certified |
| 2.2 vector indices | M=L(u^(1/p)), L=𝔽_p((u))((t)) | vector e=(1,p) | first DVR ramification index=1 | advertised distinction holds |
| 2.2 valuation scaling | same extension | v_M(u)=(0,p), v_M(t)=(1,0) | diag(1,p)v_L gives same values | agrees on parameters |
| 2.3 constants embeddings | s²=u, p=3, r=1 | full embeddings: 2; stated integral φ(j)=2j | constants embeddings: 1; φ(j)=j | fails: R02 |
| 2.3 auxiliary normalization | k=ℚ₃(ζ₃); extend k by √(ζ₃−1) | displacement before: (1,0) | displacement after: (2,0) | membership at (3/2,0) changes: R03 |
| 2.3 separability | s²=t over 𝔽₂((t)) | one embedding; φ(j)=j/2 | asserted initial φ(j)=j | fails: R04 |
| 2.3 elementary function | AS degree 2, break 1 | φ(0)=0, φ(1)=1, φ(3)=2 | ψ(2)=3; slopes 1 and 1/2 | inverse convention agrees |
| 2.3 elementary function, p=3 | AS degree 3, break 1 | φ(1)=1, φ(4)=2 | slopes 1 and 1/3 | same normalization |
| 2.3 tower composition | tame degrees 2 then 3, residue characteristic 5 | φ_total(6)=1 | φ₂(φ₃(6))=φ₂(2)=1 | tower orientation agrees |
| 2.3 multiplicities | AS degree 3, break 1 | mult(1)=3; mult(2)=1 | gcd(mult(2),3)=1 although 2≠0 | fails: R10 |
| 2.4 restriction | tame e=2; upper argument 2 on extension | φ(2)=1 | restriction compares G_E² with G_K¹∩G_E | direction agrees with supplier |
| 2.4 nonabelian control | S₃=C₃⋊C₂; H=C₂, wild group C₃ | C₃∩H={1} | tame H has positive ramification subgroup {1} | subgroup formula consistent |
| 2.4 constants | θ²−θ=t⁻¹ over 𝔽₂((u))((t)) | constants extension degree 2; J₁ jump 1 | J₂ image in Gal(E/K) is {1} | agrees with constants kernel |
| 2.4 first residue | s²=u, K=𝔽₃((u))((t)) | residual tame inertia C₂; positive groups {1} | J₂ images: C₂ at (0,0), {1} at (0,v), v>0 | tame test agrees; full kernel not certified |
| 2.4 functoriality | f=id | fτf⁻¹=τ | every subgroup unchanged | orientation agrees; no claim this proves general functoriality |
| 2.5 derivative formula | AS break 1, p=2,3 | v_L(F'(π))=2,4 | p·1−1+(p−1)=2,4 | Check agrees |
| 2.5 nearest-root formula | p=2; α=π+π³; F=X²+tX−t | v_L(α−π)=3; v_K(F(α))=5/2 | a=2; φ(a)+1=3/2+1=5/2 | nearest root unique; A=3/2>1 |
| 2.5 last-break bound | same p=2,3 examples | j=1 in both | 2v_K(δ)=2,8/3 | both inequalities hold |
| 2.5 inseparable case | F=X²−t in characteristic 2 | F'=0; v(δ)=∞ | finite last-edge formula unavailable | fails: R04 |
| Lean strict monotonicity | p=2, r=1, α=1 | f(1)=1<f(3)=2 | 1<3 | agrees; p=0 would collapse f(3) to 1 |
| Lean bijection | p=2, α=1; also r=0 | f(3)=2; zero-dimensional f(0)=0 | preimages 3 and 0 respectively | examples hold; C01 |
| Lean nonnegative-jump hypothesis | p=2, α=−1 | f(0)=−1/2 | 0 belongs to input cone, −1/2 does not | hypothesis needed |
| Lean lexicographic branch | p=2, α=(1,0) | f(0,100)=(0,100); f(1,2)=(1,1) | both branches preserve lexicographic order | agrees with stated convention |

- Source sample: all 13 named sections compared with the readable 2005 preprint where corresponding text exists; published Abrashkin 2004 §§2.1–2.3 and Zhukov 2000 §§1.3.1–1.3.2 read; final 2007 numbering/pages and the unavailable secondary proofs are not certified.
- Pinned declarations opened include `SeqContinuous` and `IsSeqCompact` (`Mathlib/Topology/Defs/Sequences.lean`:66,71), `IsCompact.isSeqCompact` and `IsSeqCompact.image` (`Mathlib/Topology/Sequences.lean`:288,318), and `TruncatedWittVector` (`Mathlib/RingTheory/WittVector/Truncated.lean`:61).
- Further pinned inputs opened: `WittVector.frobenius` (`Mathlib/RingTheory/WittVector/Frobenius.lean`:229), the Kummer character formula/triviality criterion (`TauCeti/FieldTheory/Kummer/Character.lean`:104,141), the Kummer splitting theorem (`Mathlib/FieldTheory/KummerExtension.lean`:69), infinite Galois correspondence, and classical Herbrand definitions and integral formula (`TauCeti/NumberTheory/LocalField/Herbrand/Basic.lean`:143–169).
- Supplier audit: 13 external needs entries, including ranges, resolved below; three further convention/Check citations resolved. Main, the supplied open heads and available board packages were searched by object; the Artin–Hasse overlap is R11.
- All supplied automatic checks passed, including the targeted build, dependency check, section check and supplier-gap check. Independent dependency and section runs also passed; exact output follows.
- Direct `lake env lean` elaboration passed with only two `sorry` warnings. All four `#check @…` signatures were elaborated on a copy: no missing binder or change of generality; the six `simp`/`rfl`/`infer_instance` closure probes failed as expected.
- The folder is new at the merge base; no inherited layer or fingerprint is lost. The outside-folder exclusion diff is empty, `core = true` is present, and the title/description accurately identify the addition and its suppliers.
- Filed text: none found.

The exact independent check output was:

```text
depcheck: 179 roadmaps, 1070 edges, 0 problem(s)
sections: 0 finding(s) against 539f589b7ccd (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | HigherLocalClassFieldTheoryFesenko §1.1 | yes, main | yes | higher topology; its compact-family refinement is owned here |
| 0.1 | HigherLocalClassFieldTheoryFoundations §§0.3–0.4 | yes, main | yes | valuations and lift; distinguish the two valuation rings, R07 |
| 0.2 | FunctionFieldArithmetic §3.1 | yes, main | yes | arbitrary characteristic-p field; Witt–Artin–Schreier pairing |
| 0.3 | HigherLocalClassFieldTheoryFoundations §0.5 | yes, main | yes | finite extensions; perfectness error is local to this roadmap |
| 0.4 | HigherLocalClassFieldTheoryFesenko §1.1 | yes, main | yes | sequential continuity of multiplication |
| 1.1 | HigherLocalClassFieldTheoryFoundations §§0.2–0.5 | yes, main | only for supplied construction's hypotheses | E{{t}} requires a discretely valued E; R09 |
| 1.1 | HigherLocalClassFieldTheoryFesenko §1.1 | yes, main | yes | topology and finite-extension compatibility |
| 1.3 | EtaleDualityAndPerverseSheavesPartII §1.3 | yes, main | yes, for complete traits | use the first valuation ring, R07 |
| 1.4 | HigherLocalClassFieldTheoryFoundations §0.5 | yes, main | yes | extension and residue structure |
| 1.4 | FunctionFieldArithmetic §3.1 | yes, main | yes | characteristic-p Artin–Schreier–Witt input; not Artin–Hasse integrality |
| 2.1 | HigherLocalClassFieldTheoryFoundations §0.5 | yes, main | yes | finite higher-field extensions |
| 2.1 | PadicPeriodRings §2.1 | yes, main | yes, for completion and the stated N=1 comparison | general imperfect-residue fixed-field theorem remains a target here |
| 2.3 | RamificationOfCompleteDiscretelyValuedFields §§4a.1–4a.2 | yes, supplied open head | yes, for finite separable extensions | supplier hypotheses expose R04 |
| Conventions | HigherLocalClassFieldTheoryFoundations §0.1 | yes, main | yes | recursive higher-local-field notion |
| Conventions | FilteredLocalGaloisGroups §§1.1–1.2 | yes, main | yes, as an explicitly described pattern only | real index there; J(N) version owned here |
| 2.4 Check | FilteredLocalGaloisGroups §2.2 | yes, main | yes | restriction through inverse Herbrand function |

The headline list is the co-Epp theorem, the construction and structural laws of the higher filtration, and higher Krasner's lemma (README lines 20–23); the P-topological duality is the additional interface named at lines 17–19. None has its higher-field carriers at the pins. Searching the pinned libraries found no `IsHigherLocalField`, higher P-topology or F-structure carrier that makes these headlines statable by a few simple definitions; the classical Herbrand API does not supply them. No missing headline has therefore been replaced by a scratch surrogate.

Downstream use: controlled co-Epp standardization for LocalAnabelianGeometryPartIII §§5.3–5.5, 4 clauses: higher fields and constants → Foundations §§0.1–0.5 plus §1.1 here; standard parameters → §1.1; finite separable standardization → §1.3; standardization within the specified tower → §1.4, blocked by R01 and R08.

Downstream use: filtered Galois reconstruction interfaces for LocalAnabelianGeometryPartIII §§9.1–9.3, 6 clauses: F-structured fields → §2.1; normalized valuations → §2.2; J(N)-filtration → §2.3, blocked by R02–R04; subgroup transport → §2.4; constants and residue quotients → §2.4, with the residue source limit above; Krasner approximation → §2.5, with separability correction R04.

Downstream use: P-continuous abelian quotients for LocalAnabelianGeometryPartIII §§8.1–8.2, 5 clauses: underlying higher topology → Fesenko §1.1; compact-family basis → §0.1, blocked by R06; characteristic-p duality → FunctionFieldArithmetic §3.1 and §0.2; mixed-characteristic unit quotient → §0.3, blocked by R05; functoriality → §0.4. The absent pinned carriers prevent a native Lean statement of these interfaces; the existing elementary Lean function supplies none of these clauses.

Overlap check: read LocalAnabelianGeometryPartII (main and open #6810), FieldOfNorms, LocalAnabelianGeometry, HigherLocalClassFieldTheoryFesenko and HigherLocalClassFieldTheoryKato. The shared higher topology belongs to Fesenko §1.1; one-dimensional local anabelian results belong to LocalAnabelianGeometry/PartII; one-dimensional APF field-of-norms theory belongs to FieldOfNorms; Kato's class-field/cohomological filtration is distinct. None owns the present higher nonabelian filtration or co-Epp theorem. Also read the main Artin–Hasse owner PadicDifferentialEquationsAndRigidCohomology §RD.1.63 and the PolynomialsInWittCoordinates board design, which already imports that owner; R11 records the missing citation. LocalAnabelianGeometryPartIII consumes, rather than supplies, this folder's theory.

Source independence: 18 passage comparisons across the three readable texts (Abrashkin's 2005 preprint and 2004 article, Zhukov 2000), including the 13 sampled sections and five further convention/overview/example/docstring passages; no independent expressive passage was identified as copied. Abrashkin 2007 has the largest share, 19 of 37 bracketed source mentions before References; its final text was unavailable. Comparison with the preprint's contents found no independent arrangement defect: the compactness/duality material also moves §§8.1–8.2 forward, and §1.3 → §2.2 → §2.3 → §2.5 forces standardization before filtration before Krasner. Final-edition wording and contents remain unverified.

Research link: Abrashkin's 2007 field-of-norms and higher local anabelian programme uses the co-Epp theorem, the filtration and P-topology; the readable preprint §§2–3 and §§8–9 exhibit that use. Abrashkin 2004 §2 supplies the two-dimensional filtration. LocalAnabelianGeometryPartIII §§5–9 records the corresponding consumer chain.

Scope: mainstream mathematics — Higher local ramification and local anabelian number theory. Headline sources: Abrashkin, J. Algebraic Geom. 16 (2007), verified on his [publication page](https://www.maths.dur.ac.uk/users/Victor.Abrashkin/); J. Théor. Nombres Bordeaux 16 (2004), verified through [Numdam](https://www.numdam.org/item/JTNB_2004__16_2_293_0/) and the article.

Scope evidence: the targets are mathematical existence, duality and ramification theorems. The central notions and headline theory are in the two refereed articles above; Zhukov's higher-field background is in Geometry & Topology Monographs 3 (2000), verified from the chapter. None of the cited authors or repository owners matches the contributor name `0stellensatz`; no contributor manuscript supplies a central notion. The research use is documented above. The lowest rung extends existing valuation, Witt-vector, Galois and sequential-topology APIs, through the explicitly named higher-local-field suppliers; the missing higher-field carriers explain the present Lean limit.

## Not verifiable

- Final Abrashkin 2007 theorem numbering, printed pages and wording: the author's linked final PDF returned 404; the readable arXiv:math/0503200v1 has different numbering and pagination. Its §2.6 controlled-tower result is Proposition 2.3, not the final locator stated here.
- Abrashkin 2002, especially Proposition 10 and the complete §2.4 property package: the AMS DOI endpoint did not yield readable text; no proof certified.
- Abrashkin 2003 §§1.2 and 5, including proofs of Propositions 5.2 and 5.5: the source lookup returned a different article and the author link yielded no readable text; the erroneous lookup was discarded.
- Hyodo 1986 and the imperfect-residue fixed-field proof: no readable legal text was returned; Ax 1970 was available only as a paywalled citation.
- Zhukov 2003 and Zhukov–Koroteev 1999: legal-source requests did not return readable texts, so the infernal-extension terminology and cited elimination route were not independently certified.
- Epp 1973 and Serre, Local Fields IV: primary texts were unavailable; the exact supplier statements were read, but this is not primary-source verification.
- Some displayed formulas in the Numdam extraction of Abrashkin 2004 are incomplete; no claim above depends on reconstructing a missing formula from that extraction.

## Source issues

These observations concern the readable **arXiv:math/0503200v1**, not an assertion that they persist in the final 2007 publication.

- **Error** in Abrashkin2007-preprint at §1.2, printed pp. 4–5: the coefficient recursion requires membership in the same-field family and eventual zero despite the singleton finite-field base; it should use the residue-field family and explicitly allow zero coefficients; affects a stated result.
- **Error** in Abrashkin2007-preprint at §2.1(a), printed p. 6: the E{{t}} construction is asserted also for LC(1); it should separate dimension one from the construction requiring discretely valued constants; affects a stated result.
- **Error** in Abrashkin2007-preprint at §2.1(b), printed p. 6: standardness of the larger pair is absent although standardness of the smaller pair is concluded; it should assume the larger pair is standard; affects a stated result.
- **Error** in Abrashkin2007-preprint at §3.3, printed p. 14: all extension embeddings fixing lower constants are identified with embeddings at the r-dimensional constants level; it should use restriction and count embeddings at that level; affects a stated result.
- **Misprint** in Abrashkin2007-preprint at §3.3, printed p. 14: upper groups are obtained by evaluating lower groups at the forward Herbrand function; it should use the inverse Herbrand function; affects a stated result.
- **Error** in Abrashkin2007-preprint at §3.3, printed p. 14: the multiplicity product equals the whole extension degree, including unramified constants; it should exclude the unramified constants degree, as the README does; affects a stated result.
- **Error** in Abrashkin2007-preprint at §3.3's elementary example and §3.4, printed pp. 14–15: embedding-based break formulas include purely inseparable extensions; they should require separability for these formulas; affects a stated result.

## For the human reviewers

- The final text of Abrashkin 2007, the dominant source, was unavailable. The 2005 preprint was compared instead; final-edition wording, contents and locators still need checking against a legal copy.
- Abrashkin 2002/2003 and Hyodo/Ax contain the cited proofs for the residue-field and fixed-field interfaces. Those proofs remain unverified; the source limitations and exact affected clauses are listed above.
