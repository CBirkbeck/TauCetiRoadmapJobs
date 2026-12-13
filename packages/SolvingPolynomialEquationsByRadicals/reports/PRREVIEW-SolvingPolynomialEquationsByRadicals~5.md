# Review of SolvingPolynomialEquationsByRadicals (pull request #4777 at 9964dca)

**Verdict:** accepted

**Summary.** Accepted: no statement, Check or proof route was found false, every identity and numerical Check was recomputed and agrees, none of the 19 admitted statements closes with one tactic, and every supplier resolves with no upward or cyclic edge. The open-access locators this head adds were read: all 17 in Milne's notes and both in Conrad's notes say what the README attributes to them, at the pages given. There are two small corrections and one format note, none blocking. The five books and the Stevenhagen–Lenstra preprint could not be read legally, so their locators are unchecked; that, the scope of a roadmap whose sources are textbooks, and the reuse of two earlier formalisations are left to the human reviewers.

## C01 — Milne's footnote 6 gives the algebraic independence of the elementary symmetric polynomials over a field, not over every commutative ring

In 5.1 (line 496) the sentence "Over every commutative ring `R`, `s₁, …, sₙ ∈ R[t₁, …, tₙ]` are algebraically independent (Stewart, Lemma 18.13, p. 210; Milne, footnote 6, p. 81)" attaches Milne's footnote to the statement over a ring. The footnote, and the proof of Theorem 5.40 it belongs to, work over a field `F`: the footnote's argument is that `F(X₁, …, Xₙ)` is algebraic over `F(p₁, …, pₙ)`, so the latter has transcendence degree `n`, which has no meaning over a ring. The statement itself is right and is Tau Ceti's `MvPolynomial.algebraicIndependent_esymm` at the pin, so nothing depends on the locator.

Writing "Milne, footnote 6, p. 81, over a field" (as 6.1–6.3 already qualify their Milne locators) makes the citation exact.

## C02 — The inclusion statement of 3.2 carries the hypothesis `F^{×n} ⊆ B`, which neither direction uses

In `kummerField_le_kummerField_iff` (3.2, line 308, and the Lean signature) both `B` and `B'` are required to contain `F^{×n}`. Only `F^{×n} ⊆ B'` is needed: `B ⊆ B'` gives the inclusion of fields by monotonicity for arbitrary subgroups, and the README's own route for the converse takes `b ∈ B`, `βⁿ = b`, and a subgroup `F^{×n} ⊆ B₂ ⊆ B'`, never the hypothesis on `B`. For instance `B = ⟨2⟩` and `B' = ⟨2⟩ ℚ^{×2}` with `n = 2` satisfy the equivalence although `B` does not contain `ℚ^{×2}`. An implementer loses nothing, but a later user must supply a hypothesis for nothing.

The hypothesis `hB` could be dropped from the Lean statement, with the prose saying that `B'` contains `F^{×n}`; or it would stay, as Lang states it, with a clause that only the hypothesis on `B'` is used. The negative control of 3.2 (`⟨2⟩` and `⟨2, 9⟩`) is the case where the hypothesis on `B'` fails, and stays as it is.

## N01 — The `*Needs:*` line of 6.4 omits 6.1

Both statements of 6.4 are about `constructibleField`, defined in 6.1, and the composed theorem of Gauss and Wantzel uses the agreement of 6.1; the line (791) and the layer's Dependencies list only 6.2 and 6.3.

## Verified sound

Earlier remark at b60de7c (one small correction, no finding):

- C01 (the Summary asked only that `F` "contains the `n`-th roots of unity"): repaired. Both sentences of the Summary now read "where `F` contains a primitive `n`-th root of unity" and "if `F` contains a primitive `n`-th root of unity".

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 extension of isomorphisms | `ℚ(√2)`, `√2 ↦ −√2`, `f = X² − √2`; `f = 0`; Conrad Thm 3.1 | `σ(f) = X² + √2`, roots `±i·2^{1/4}`; `f = 0`: `L = K`, `τ = σ`; Conrad states exactly this extension | true; proved in Lean | none |
| 1.2 degree divides `n!` | `X³ − 2`; `(X²−s)(X²−t)` over `𝔽₂(s,t)`; `f = 0`; induction step | 6 ∣ 6; 4 ∣ 24 with group of order 1; `f = 0`: 1 ∣ 0!; `k!(n−k)! ∣ n!` | true | none |
| 2.1 resolvents, inversion | `β⁴ = 2` over `ℚ(i)`, `σβ = iβ`; arbitrary `σ`; `n = 0` | `(−i,β) = 4β`, `(i,β) = 0`, `(i,β³) = 4β³`; `∑_η η^{k−r} = n[k = r]` since `|k − r| < n`; `n = 0` excluded by `r < n` | true | none |
| 2.2 generation by a resolvent | `ℚ(i)(β)`; `ℚ(∛2)/ℚ`; Milne Prop 5.27 | `r = 4β`, `r⁴ = 256·2 = 512`; conjugates `ζ⁻ᵏr` distinct, degree `≥ n`; Milne's generator is `∑ζⁱσⁱγ` by Dedekind | true | none |
| 3.1 generation by `n`-th roots | `ℚ(√2,√3)`; `ℚ(ζ₅)/ℚ`, `n = 4` | `V₄`; degree-4 `x` with `x⁴ ∈ ℚ` would put `ix`, hence `i`, in `ℚ(ζ₅)`; so only `ℚ(√5)` | true | none |
| 3.2 inclusions, image | `⟨2⟩`, `⟨2,9⟩`; `⟨2,8⟩ℚ^{×2}`; `B = ⟨2⟩`, `B' = ⟨2⟩ℚ^{×2}`; infinite exponent | both `ℚ(√2)`; `[L:F] = [Δ:F^{×n}] = [B₂:F^{×n}]` gives `Δ = B₂`; exponent `0 ∤ n` | true; hypothesis on `B` unused | C02 |
| 3.3 Galois group, pairing | `⟨2,3⟩ℚ^{×2}`; `ℚ`, `n = 3`; product of two automorphisms | 4 characters, `V₄`; `(τ₁τ₂)β = χ₁(b)χ₂(b)β`; over `ℚ`: degree 6, `S₃`, `Hom` trivial; formula fixes `e` | true | none |
| 4.1 Cardano | expansion; resolvent form; `p = 0`; `3 = 0` | `X³ − 3uvX − (u³+v³)`; `α₁ − (ωu+ω²v) = α₀ + 2α₁`; discriminants 81, −23; `u³` root of `t² + qt − p³/27` | true; proved in Lean | none |
| 4.2 Ferrari | `X⁴ − 10X² + 1`; shift of resolvent cubic; constant term; `w = 0` | `X³−20X²+96X = X(X−8)(X−12)`; `R(X+b) = X³+2bX²+(b²−4d)X−c²`; `(p/2+u)² − q²/(8u) = r` iff cubic | true; proved in Lean | none |
| 5.1 independence | `n = 0, 2`; `𝔽₂` power sums; Milne footnote 6 | empty family; `X² − s₁X + s₂`; `p₂ = p₁²`; Milne's argument is by transcendence degree over a field | true; locator narrower | C01 |
| 5.2 fixed field of `Sₙ` | `n = 0, 1, 2`; `Aₙ` | `n = 0`: `⊥ = ⊤` in `F`; degree 2 in every characteristic; `Aₙ` fixed field of index `n!/2` | true | none |
| 5.3 group `Sₙ`, irreducibility, Abel–Ruffini | `n = 0, 1`; `(n, char) = (2,2)`; coefficient convention | `n = 0`: polynomial 1, `1 = 0!`, not irreducible; char 2 discriminant square, group `S₂`; `a_j ↦ (−1)ʲsⱼ` gives `∏(X−tᵢ)`; image `Xⁿ + t` Eisenstein | true for every `n`, `F` | none |
| 5.4 quintics | `(4,2)`, `(6,3)`, `(10,5)`; `a ≤ 60`; `(2,2)`; `X⁵+15X+12` | `−212144`, `−1737531`, `−23646875`; 430 pairs, all `3125b⁴ < 256a⁵`; `(2,2)` fails it; 427 primes: 0.515, 0.237, 0.204, 0.044 | all as stated | none |
| 6.1 ruler and compass | one step from `{0,1}`; `i`; line with itself | `−1`, `2`, `(1 ± i√3)/2`; circles of radius 2 at `∓1` meet at `±i√3`; distinctness excludes the whole line | true | none |
| 6.2 towers, degrees | `r = 0`; `X⁴ + X + 1` | `adjoin ℚ ∅ = ℚ`; discriminant `256 − 27 = 229`, group `S₄`, closure of degree 24 | true | none |
| 6.3 Galois of degree `2ᵏ` | `ℚ(ζ₁₇)`; root of `X⁴+X+1`; Milne 3.24 | degree 16; degree 4, not Galois, not constructible; Milne: real subfields only, as the README says | true | none |
| 6.4 Gauss–Wantzel | `n ≤ 100000`; `n = 0, 1, 2, 7, 9` | 147 values, equal to `2ᵏ·`(distinct among 3, 5, 17, 257, 65537); `[3,40]` list as stated; both sides false at 0; `φ(7) = φ(9) = 6` | true | N01 |
| 7.1 primes over `ℚ` | `P` = odd; `N < 2` | ideal density 1, ratio `≈ (N/2)/π(N)` unbounded; `0/0 = 0` for two `N` | true | none |
| 7.2 Frobenius density | 2262 primes below 20000; `f = 1`; inseparable `f` | `X²+1`: 0.4973, 0.5022; `X³−2`: 0.1627, 0.5022, 0.3342; `X³−3X+1`: 0.3302, 0.6693; `X⁴−10X²+1`: 0.2431, 0.7560; separability needed | all as stated | none |

Citations of other roadmaps in the `*Needs:*` lines:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.1 | PolynomialGaloisGroups Layers 3 and 6 | yes, on main (completed) | yes | discriminant test and labels of cubics; used for the classification named in the Checks only |
| 5.2 | ReflectionInvariantTheory 2.4 and Examples of Layer 2 | yes, on main | yes | named as the home of the Tau Ceti declarations; no statement of it is used in a route |
| 5.3 | PolynomialGaloisGroupsPartIII 3.2 | yes, on main | yes | all-roots form in characteristic 0, `isSolvable_gal_iff_forall_rootSet_mem_solvableByRad`; a Check only |
| 7.2 | NumberFieldArithmetic 3.10 | yes, on main (completed) | yes | Dedekind's theorem for monic `f` and `p ∤ disc f`; consumed through the Tau Ceti declaration |

Downstream use: Abel–Ruffini for the general polynomial, 5 clauses: general polynomial → 5.3 definition on Mathlib `Polynomial.freeMonic`; `n ≥ 5` → hypothesis; root in an algebraic closure → Mathlib `AlgebraicClosure`; expressible by radicals → Mathlib `solvableByRad`, `isSolvable_gal_of_irreducible`; group `Sₙ` and irreducibility → the two targets of 5.3, with Tau Ceti `Polynomial.HasFullSymmetricGaloisGroup.nonempty_mulEquiv`.
Downstream use: Gauss–Wantzel, 4 clauses: constructible point → 6.1 inductive definition; `e^{2πi/n}` → Mathlib; Fermat primes → Mathlib `Nat.fermatNumber`; equivalence → 6.1 and the two admitted halves of 6.4.
Downstream use: density of factorization patterns, 6 clauses: monic `f ∈ ℤ[X]` separable over `ℚ` → Mathlib; factor degrees → Tau Ceti `Polynomial.factorDegrees`; cycle type → Tau Ceti `Equiv.Perm.fullCycleType`; action on complex roots → Mathlib `Polynomial.Gal.galActionHom`; density → Tau Ceti Chebotarev and Dedekind declarations at the pin; proportion of rational primes → 7.1.

Overlap check: read PolynomialGaloisGroups, PolynomialGaloisGroupsPartIII, NumberFieldArithmetic, Chebotarev; nothing shared. ClassicalArithmeticCompletion 7.71, ArithmeticDynamics 5.42 and 5.59, PolynomialsOverFiniteFields 6.1 and SymmetricPolynomialsAndBinaryForms Layers 1 and 3 (all on main) were read as well: none states the field-theoretic Kummer correspondence, constructibility, Cardano or Ferrari, the fixed field of `Sₙ` on rational functions, the group of the general polynomial for every `n` and field, or the polynomial density theorem. A search of the open roadmaps for these objects found no other owner.

Dependency check: `depcheck: 31 roadmaps, 131 edges, 0 problem(s)`.

- Source locators checked against the text: 19. Milne v5.10: Lemma 1.36, Theorem 1.37, Corollary 1.38 (pp. 22–23), Proposition 2.7 (p. 29), Theorem 3.24, Lemma 3.25 (p. 44), Proposition 4.16 (p. 52), Theorem 5.12 (pp. 66–67), Proposition 5.27 (p. 74), Theorem 5.30 with its proof (pp. 75–76), Remark 5.32 (p. 76), Theorem 5.34 (p. 77), Theorem 5.38 (p. 79), Corollary 5.39, the paragraph before Theorem 5.40 (p. 80), Theorem 5.40 and footnote 6 (pp. 80–81); Conrad, *Splitting fields*, Theorem 3.1 (p. 3); Conrad, *Galois groups as permutation groups*, Theorem 3.2 (p. 4). All as cited; the printed page numbers agree.
- Library declarations opened at the pin (Mathlib `9a422c5`, Tau Ceti `f98bd9c`): every backticked library name of the README resolves (those of the Archive in the Archive); opened in particular `Polynomial.freeMonic`, `TauCeti.kummerField`, `TauCeti.kummerField_le_iff`, `TauCeti.finrank_kummerField`, `TauCeti.finrank_eq_relIndex_inf_comap`, `TauCeti.kummerField_inf_comap_eq`, `MvPolynomial.algebraicIndependent_esymm`, `Polynomial.hasFullSymmetricGaloisGroup_iff_natCard_gal_eq_factorial_natDegree`, `TauCeti.resolventCubic`; the five Archive declarations exist with the stated hypotheses (`Invertible 2`, `Invertible 3`; `hpa`, `hpb`, `hp2b`, `hab`).
- Cross-roadmap citations resolved on main: 19 (ArithmeticDynamics 5.42, 5.59; ClassicalArithmeticCompletion 7.71; PolynomialGaloisGroupsPartIII 3.1–3.3; NumberFieldArithmetic 3.10; ReflectionInvariantTheory 2.4 and Layer 2; InverseGalois IG.2.4, IG.2.6; Multiquadratic Layer 0; PolynomialGaloisGroups Layers 3, 4, 5, 6, 9; PolynomialsOverFiniteFields 6.1 and its Scope; SymmetricPolynomialsAndBinaryForms Layers 1, 3 and 3.3).
- Duplication by object: no Lagrange resolvent, constructible number, Cardano or Ferrari formula, degree bound `[L:K] ∣ n!` for splitting fields, Kummer correspondence, general polynomial or polynomial density theorem at the pinned Mathlib or Tau Ceti (Tau Ceti's `IsAlgClosed.exists_ringEquiv_extend` is Steinitz's extension to algebraically closed fields, a different statement).
- Elaboration: 19 `sorry` warnings and nothing else. A copy with each `sorry` replaced by `first | rfl | (simp; done) | infer_instance | omega | tauto | trivial | decide | (exact?; done)` gave 19 errors at the 19 sites, so none closes. The elaborated types were compared with the README; no section binder is lost.
- Counts of the description against the head: 39 theorems, 6 definitions, 19 admitted, 17 proved, 3 derived; 26 Mathlib and 5 Tau Ceti imports; pins as stated; all agree.
- Automatic checks: all passed, the targeted build and the dependency check among them. The pull request changes nothing outside the folder.

Source independence: 12 passages compared with 3 sources (Milne; Conrad's two notes), none shared beyond statements the mathematics forces; largest share Stewart, 26 of 79 source citations in the layers, text and contents not readable; contents compared with Milne instead (Layers 1, 2–3, 5, 6 draw on his Chapters 2, 5, 5 and 4, 1 and 3 and 5; Layers 4 and 7 on none): independent, and the order of Layers 2 and 3 is forced by the `*Needs:*` of 3.1 on 2.2.

Research link: Layer 7 states Frobenius's density theorem as a consequence of Chebotarev (Pohst–Zassenhaus 1989; Stevenhagen–Lenstra 1996, per the README); the general polynomial of Layer 5 is level one of Odoni's theorem (Odoni 1985, as ArithmeticDynamics 5.59 on main states it). The other layers are textbook Galois theory; rests on the README.

## Not verifiable

- Stewart, *Galois Theory*, 4th ed.: every locator (1.1, 4.1, 4.2, 5.1–5.4, 6.1–6.4, Conventions); no legal copy.
- Escofier, *Galois Theory*: every locator (2.1, 2.2, 4.1, 4.2, 5.2, 5.3, 6.1, 6.2); paywalled.
- Lang, *Algebra*: every locator (1.1, 1.2, 2.2, 3.1–3.3, 5.2–5.4); no legal copy.
- Pohst–Zassenhaus, p. 130, and Prasolov, p. 218 (7.2): no legal copy.
- Stevenhagen–Lenstra, §3, Theorem of Frobenius, p. 11 of the preprint (7.2): the publisher's copy is paywalled, and the sources service did not accept the Leiden URL the README gives as an author's page (it shows only initials), so the preprint was not read.
- The two misprints the README reports in Stewart, at (1.12) and at Theorem 20.13: not confirmed, for the same reason. The coefficient `2p² − 8r` was recomputed and is right, and `3 = 2^{2^0} + 1` needs the exponent `0`.
- The author's repository lean-POLY: not opened.

## Source issues

- none

## For the human reviewers

- Scope: the primary sources are five books, three of them textbooks (Stewart, Escofier, Lang); no research article is cited for a headline. Layers 4 and 6 are the cubic and quartic formulas and ruler-and-compass constructions. The only consumer named is the Scope of PolynomialsOverFiniteFields.
- Licence: `README.md`, *References*, cites Stevenhagen–Lenstra from `math.leidenuniv.nl/~hwl/papers/cheb.pdf`; the sources service could not classify that host as an author's page, so its status was not settled.
- Licence: `README.md`, *Prior formalization*, says the statements are proved in other forms in the author's lean-POLY (Apache-2.0); the repository was not opened, so names and statements were not compared.
- Licence: `hasFullSymmetricGaloisGroup_X_pow_five_sub_C_mul_X_add_C` has the hypotheses and binder names (`hpa`, `hpb`, `hp2b`, `hab`) of `Archive/Wiedijk100Theorems/AbelRuffini.lean` in the Mathlib repository; the README says that proof is the route of 5.4.
- Not tested: Stewart has the largest share of the locators and could not be read; neither its wording nor its table of contents was compared with the roadmap. Milne's notes, cited beside most of those locators, were read and compared instead.
