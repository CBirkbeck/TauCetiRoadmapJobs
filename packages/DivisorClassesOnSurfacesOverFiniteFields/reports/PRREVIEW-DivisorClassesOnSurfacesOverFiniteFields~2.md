# Review of DivisorClassesOnSurfacesOverFiniteFields (pull request #8015 at b25a4d0)
**Verdict:** needs changes

**Summary.** Changes are needed: two findings, neither of which makes a stated result false. §10.6 states and claims ownership of the resolution statements (R) and (R₀) and of the implication between them, which the open roadmap ResolutionInPositiveCharacteristic, earlier in the merge order, now states and owns; and the joint statement J7 of §8.4 is written with relative cohomology groups of a pair and "the pointed gerbe" of a relative class, which no section defines or cites. The folder is unchanged since the previous review, whose remarks on it are still open. There are five small corrections and two format notes, none blocking, and one licence question for the human reviewers.

## R01 (P2) — The resolution statements (R) and (R₀) of §10.6, with (R) ⇒ (R₀), have a second owner earlier in the merge order

A reader finds the same statement planned twice, and an implementer cannot tell which roadmap's form of (R) the hypotheses of §§10.7 and 10.8 refer to. §10.6 (lines 1798–1845) states (R) and (R₀), asks to "Prove: (R) implies (R₀)", and Scope and ownership (lines 1988–1990) lists "the resolution statements (R) and (R₀)" among what this roadmap owns. The new roadmap ResolutionInPositiveCharacteristic, added by pull request #7690 and placed before this roadmap in the merge order, defines (R)_k in its §2.3 (`TauCetiRoadmap/ResolutionInPositiveCharacteristic/README.md` at that head, line 133), defines (R₀)_k and proves (R)_k ⇒ (R₀)_k in its §8.1 (lines 627–631), and lists all three under "This roadmap owns" (lines 820 and 826). Its Downstream consumers (line 813) says of this roadmap that "Its (R), as filed, is (R)_k of 2.3 over the perfect fields of positive characteristic, clause by clause" and that its (R₀) is (R₀)_k of 8.1 with the same route. I compared the two texts: the hypotheses on `X`, `a` and the finite set of ideal sheaves, the blow-up of `I`, the dense smooth open, the normal crossings clause with monomial marked ideals and the integrally closed powers agree, and (R₀) there is the statement here for every perfect `k`.

The smallest change keeps the names and the hypotheses of §§10.7 and 10.8 and moves the ownership: in §10.6 define (R) as (R)_k of ResolutionInPositiveCharacteristic §2.3 for every perfect field `k` of positive characteristic, and (R₀) as (R₀)_k of its §8.1 for every such `k` in `Type`; replace "Prove: (R) implies (R₀)" and its route by the citation of §8.1; put `ResolutionInPositiveCharacteristic §§2.3 and 8.1` on the *Needs:* line and in the Dependencies of Layer 10; move the two statements in Scope and ownership from "This roadmap owns" to what it leaves to other roadmaps; and add the supplier contract. The sentence of §10.6 that the tree states resolution in positive characteristic only in dimensions two and three would then say also that ResolutionInPositiveCharacteristic derives (R)_k from its graded affine statement, which nobody proves. The description would name #7690 among the pull requests that merge first.

## R02 (P2) — J7 is stated with groups `H²(Y, Z; μ_n)` and `H²(X, H; ℤ_ℓ(1))` and with "the pointed gerbe of `α mod n`", none of which is defined or cited

J7 is a hypothesis of the surface statement of §9.1, and the roadmaps that are to supply it need its exact statement; as written they must guess what the relative group is, how Galois acts on it, and which gerbe with a pointing a class determines. §8.1 (lines 1369–1370) says only that "a gerbe with a pointing has a class in the relative group `H²(Y, Z; μ_n)`, mapping to its class in `H²(Y, μ_n)`", with no definition of the group and no construction of the class; its *Needs:* line (AlgebraicModuliForArithmeticGeometry §§4.1–4.3, HeightsRationalPointsAndObstructions §2.6a, SchemeAndStackFoundations §2.10) cites absolute `H²` only. §8.4 then takes `α ∈ H²(X, H; ℤ_ℓ(1))` fixed by `Gal(κ/𝔽_q)` (line 1436), "the absolute class of `α mod n`" (line 1439) and "the pointed gerbe of `α mod n`" (line 1441), which uses the converse direction, from a relative class to a gerbe with a pointing. A search of the README for the relative group, extension by zero and "pointed class" finds these lines only. The manuscript supplies both directions in a remark after its Definition 3.3 (p. 19: the relative group as the cohomology of a shifted cone of restriction, and the classification of pointed gerbes by it), which §8.1 does not carry over.

The smallest change is in §8.1: define `Hⁱ(Y, Z; A)` for a closed subscheme `Z ⊂ Y` (as the cohomology of `j_!j^*A` for the open complement `j`, with EtaleCohomologyFoundations §0.7 for `j_!`), its map to `Hⁱ(Y, A)`, the limit `Hⁱ(Y, Z; ℤ_ℓ(1))` over the `μ_(ℓⁿ)` and the action of `Gal(κ/𝔽_q)` for a pair defined over `𝔽_q`; and state as a target of §8.1, with OAI26TCD, Definition 3.3 and the remark after it, p. 19, as locator, that `μ_n`-gerbes with a pointing along `Z`, up to banded equivalence respecting the pointing, correspond to the classes of `H²(Y, Z; μ_n)`, compatibly with forgetting the pointing. TwistedBundlesAndHermitianPencils §4.3, an open roadmap earlier in the merge order, defines these groups of a pair in this form; citing it instead of defining them here would add that roadmap as a supplier.

## C01 — SchemeAndStackFoundations §2.26 is also the id of sections that three other open pull requests add

#7673, #7685 and #7710 each add a §2.26 to the same layer of SchemeAndStackFoundations. This pull request adds its own §2.26 (universe invariance of sheaf cohomology) and cites it from §10.2 (lines 1626 and 1637), the Dependencies of Layer 10 (line 1951), Scope and ownership (line 2055) and the supplier contract (line 2160). The second to merge renumbers its addition and its citations.

## C02 — The Geisser–Suzuki locator of §4.3 points to the partial L-function

§4.3 defines `L(A, s)` over all places with local factors on inertia invariants, and its locator line (line 873) reads "GS20, §2". GS20 §2 defines `P_v` at places of good reduction and the partial `L(U, A, s)` (GS20 lines 146–157); the function with all Euler factors is introduced at the start of GS20 §4, before Proposition 4.1 (GS20 lines 340–360). "GS20, §§2 and 4" would cover the definition.

## C03 — Two of the three locators of §3.4 are statements over finite fields

§3.4 is stated over a field finitely generated over `𝔽_p`, and its locators (lines 650–651) are "MIL86, Remark 8.7, p. 348; GEI21, Corollary 5.4, (1) ⇔ (3); OAI26TCD, Corollary 14.1, p. 74". MIL86, Remark 8.7 and items (1)–(3) of GEI21, Corollary 5.4 concern varieties over finite fields (MIL86 line 1535; GEI21 lines 776–782); only the third locator states the result in the generality of §3.4. Adding "over finite fields" after the first two, as §3.3 does for GEI21, would tell the reader which source carries the statement.

## C04 — The description says the Lean states definitions and theorems, but `Suggested.lean` declares nothing

The description says "the Lean states only real-bodied definitions and theorems statable against the pinned Mathlib and Tau Ceti" and that the build has "`sorry` as the only warning". At this head the file has an empty namespace and its docstring, and elaborates with no message. Text that would be right: "`Suggested.lean` declares nothing; its module docstring names each headline and what the pins lack for it."

## C05 — The description says that the diff changes no path outside the roadmap folder (it counts zero such paths), which its own paragraph on supplier additions contradicts

Against the base the pull request changes `TauCetiRoadmap/JacobianChallenge/README.md` and `TauCetiRoadmap/SchemeAndStackFoundations/README.md` besides the roadmap folder. Text that would be right: "outside the roadmap folder the diff changes only `TauCetiRoadmap/JacobianChallenge/README.md` and `TauCetiRoadmap/SchemeAndStackFoundations/README.md`, where it adds §E.8 and §2.26 and the list lines named above."

## N01 — The Check of §10.2 would read better with "`ℓ ≠ char k`" said in it

The Check at line 1644 (the inclusion of `μ_(ℓ^(n+1))` into `𝔾_m` on `ℙ¹_k̄`, multiplied by `ℓ`, is nonzero) is true under the Conventions' standing `ℓ ≠ p`, but Layer 10 defines its packages for every prime `ℓ`, and the unit-pullback Check of §10.1 states the hypothesis; for `ℓ = char k` the sheaf `μ_(ℓ^(n+1))` on the reduced `ℙ¹_k̄` is zero.

## N02 — Neither supplier's Downstream consumers names this roadmap

JacobianChallenge now has the reference entry and the Dependencies and supplier-contract lines for §E.8; its Downstream consumers and that of SchemeAndStackFoundations still have no line for this roadmap, which uses §§D.8, E.3, E.4 and E.8 of the one and twenty-six sections of the other.

## Verified sound

| statement | instances tried | values computed (this README / source or check) | result | change |
| --- | --- | --- | --- | --- |
| 2.1 (b) pole order | `ℙ²` over `𝔽_(q²)` seen over `𝔽_q` | `P_2 = 1 − q²T²`, roots `±q`, multiplicity of `q` is 1 = `ρ(Y)`; `ρ(Y_k̄) = 2` | holds; MIL86 Prop. 0.3 p. 300, Remark 8.5 p. 347 | none |
| 2.1 Check `E × E` | ordinary `E` | eigenvalues `q, q, α², q, q, ᾱ²`: multiplicity 4 = 2 + rank End | holds | none |
| 2.2 finiteness of `H²(Y, 𝔾_m)` | `Spec 𝔽_q`; `ℙ²` | both groups 0; MIL86 Lemma 9.1 (p. 349) assumes `T′(X, 1, ℓ)` at one `ℓ`, concludes `H²(X, K₁)` finite | holds | none |
| 2.3 Artin–Tate | `E × E′`, traces `a ≠ b` | `Res = (a₀−b₀)² + (a₁−b₁)(a₁b₀−a₀b₁) = q(a−b)²`; left side `(a−b)²/q`; right `#Br/q` | `#Br = (a−b)²`; holds | none |
| 2.4 (a)–(c) | `Spec k ⊔ Spec k`, `n = 1` | `H¹ = (ℤ/p)²`, trace `b₁ + b₂`, pairing `a₁b₁ + a₂b₂` perfect; MIL86 Cor. 1.12 p. 309, Thm 1.14 p. 310, Prop. 1.15 p. 310 | holds | none |
| 3.1 de Jong–Morrow | hypothesis over extensions | MOR19 Lemma 4.2 produces `Y` over `k′ = 𝔽_(p^M)`; README assumes surfaces over every finite extension | README's hypothesis covers the step | none |
| 3.3 (c) | Weil restriction of `ℙ¹` from `𝔽_(q³)`, `ℓ = 2` | char. polynomial `T³ − 1`; `T² + T + 1` has no root mod 2; `ω`-eigenline `h₁ + ω²h₂ + ωh₃` | holds | none |
| 3.3 (b) Kummer argument | `𝔾_m` | `E = ℤ_ℓ`, `P = 0`, `E/P = ℤ_ℓ = T_ℓ Br(𝔾_m)`; CTS09 §2 Remarques 2.2, 3, p. 5 | properness needed, stated | none |
| 3.4 one-cycles | `ℙ² ⊔ ℙ¹` | one-cycles give `ℚ_ℓ ⊕ 0` in degree 2 | pure dimension needed, stated; locators | C03 |
| 3.5 (b), (c) | conics over `𝔽₅`; theta divisor, genus 3 | points `(±1, ±1, 1)`, dets `−2, −6 ≢ 0`; `h⁰(O(Θ)) = 1`; MOR19 proof takes a line in the system of `Y` | holds; README's routes replace the source's step | none |
| 4.3 `L(A, s)` | `E₀ ⊗ 𝔽₂(t)`, trace 1 | `(1−α/q)(1−ᾱ/q) = N₀/q`; `L(A,1) = q/N₀² = 1/2` | holds; locator | C02 |
| 4.5 / 5.4 BSD | constant `E₀` over `𝔽_q(t)` | `χ(ℙ¹, O) = 1`: `q/N₀² = #Ш·q/N₀²`, `#Ш = 1`; OAI26TCD (1.1) p. 2 has `q^χ` | holds | none |
| 5.2 finiteness of `Ш` | elliptic curve; kernel of `i_*` | `Γ = A^∨`, `J = A`; kernel is a quotient of `(J/A)(K)`, finitely generated and torsion | holds; OAI26TCD Prop. 13.2 pp. 62–63, MILJV Thm 10.1 p. 198 | none |
| 5.3 (b) volume | `U = 𝔸¹`, `ω₀` and `tω₀` | `N₀ = 1·q·(N₀/q)`; with `tω₀`: `qN₀`, for `q = 2`: 4 against 2 | holds; exclusion needed | none |
| 6.1 `(P′)_p` | `#S = 2`; three points | rank: `a = ‖x−y‖`; flattening rank gives `a, a, 0`; OAI26TCD Def. 2.18, Thm 2.20, p. 15 | holds | none |
| 6.3 covering and `(P_L)` | `m = 0`; `π = 0` | packet `(1, z)`, `1 ≤ 2^(εn)`; library's laws: zero, nonneg, product, restriction, transaction on live sets; `d = dist` | matches the library's classes | none |
| 7.1–7.3 J6 | `diag(π₃, π₇)` against `I₂ ⊗ π_j`; `n = 27` | `(abs(j−3)+abs(7−j))/16 = 1/4` for `3 ≤ j ≤ 7`; 24 charged values; OAI26TCD Defs 2.1–2.6, Thm 2.7, pp. 8–9 | holds | none |
| 8.1 gerbes and charges | trivial gerbe | charge-`a` bundle is `V ⊗ χ^a`; relative group and pointed class not defined | OAI26TCD Defs 3.2–3.4 p. 19 | R02 |
| 8.3 source bundles | Defs 3.7–3.10 | orders prime to `p`; pieces `ρ_*(V ⊗ L)`; class `(1/m)c₁(N)` | matches pp. 20–21 | none |
| 8.4 J7 | clause by clause against Thm 3.11 | `ℓ` odd, large (Lemma 3.1 p. 18); `P ≍ t¹²d³`; `dim M_t = P²·rk T_a`; `α ∈ H²(X, H; ℤ_ℓ(1))` | matches p. 21 and §3.5.1 p. 22; groups undefined here | R02 |
| 8.5 J8 | against Thm 5.1 | `h = q + 1`, `d ≥ qAR`, workspace `O(R^(2(q+1)))`, `1 − Cs/R` against `1 − δ` | matches p. 25 | none |
| 9.1 (a) | `q = 4`, `A = C = 1`; `t = 2, 3` | `qAR < q²At¹³ ≤ t¹⁴` iff `t ≥ 16`; `Cs/R < 2t⁻¹¹ ≤ t⁻¹⁰` iff `t ≥ 2`; `s = 4, 16` | holds; OAI26TCD §12.4 p. 61 | none |
| 10.1 direction of units | `O(1)` on `ℙ¹` | file: `g i j` is frame `j` over frame `i`; `g_(∞η) = x₀/x₁`, order 1 at `∞`, degree `log q` | matches `orderAt` | none |
| 10.2 Check | `ℓ = char k` | `μ_(ℓ^(n+1)) = 0` on reduced `ℙ¹_k̄` | true under the standing `ℓ ≠ p` | N01 |
| 10.3 divisor headline | against `Comparator.tate_divisors_surface(_integral)` | `∃ P ∀ ℓ ∃ T ∀ k X f`, smooth, projective, `krullDim ≤ 2`, `∀ Ω`, `ℓ ≠ 0` in `k`: range = fixed set | same quantifiers | none |
| 10.4 / 10.5 function-field headline | against `Comparator.birch_swinnerton_dyer` and the definitions before it | `∃ P T ∀ B ∃ Good ∃ Completions d (Setup ∧ ∀ A ∃ R V …)`; inertia: `σx − x` non-unit; `L = num/den` in `q^(1−s)` | same order and clauses | none |
| 10.6 (R), (R₀) | against the library's `SupportedLogResolution`, `Resolution.Available`; smooth `X`, `a = O_X` | same clauses; `I = O_X`, `Y = X`; and against ResolutionInPositiveCharacteristic §§2.3, 8.1: same statements | second owner | R01 |
| 10.7 (a)–(c) | against the library's `KatoTrihan`, `MinSha` | one prime with finite primary part (any `ℓ`) gives the claim; `MinSha` has `ℓ ≠ p` | transcriptions match | none |
| JacobianChallenge §E.8 | `A = E₁ × E₂`; Koszul degrees | `h⁰ ≥ 5`, `Γ² ≥ 10`, genus `≥ 6`; `a + j − 1 ≤ g − 1 < g` for `a ≤ 1` | states what §5.2 uses | none |
| SchemeAndStackFoundations §2.26 | point; separably closed field | degree 0: lift of sections; higher degrees vanish on both sides | states what §10.2 uses | C01 (id) |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §1.1 | EtaleCohomologyFoundations §0.9 | yes (main) | yes | Algebraic cycle classes and the projective bundle formula |
| §1.1 | EtaleCohomologyFoundations §F.3 | yes (main) | yes | Finiteness, Artin vanishing and generic acyclicity |
| §1.1 | EtaleCohomologyFoundations §F.4.2 | yes (main) | yes | Classical realization and finite-level cohomology limits |
| §1.1 | EtaleCohomologyFoundations §F.4.4 | yes (main) | yes | Integral finiteness, perfectness and derived reduction |
| §1.1 | EtaleCohomologyFoundations §F.4.5 | yes (main) | yes | Rational realization and finite-dimensional cohomology |
| §1.1 | EtaleCohomologyFoundations §F.4.6 | yes (main) | yes | Continuous actions and finite-level operation comparison |
| §1.1 | SchemeAndStackFoundations §3.4 | yes (main) | yes | Picard groups: divisor classes, excision, Picard groupoids |
| §1.2 | MotivesAndAlgebraicCycles §2.4 | yes (main) | yes | Künneth components and cycle maps from Chern classes |
| §1.2 | MotivesAndAlgebraicCycles §2.7 | yes (main) | yes | Étale realization and all-degree comparison |
| §1.2 | MotivesAndAlgebraicCycles §7.2 | yes (main) | yes | Tate predicates, arithmetic variants and known divisors |
| §1.2 | SchemeAndStackFoundations §3.4 | yes (main) | yes | Picard groups: divisor classes, excision, Picard groupoids |
| §1.2 | SchemeAndStackFoundations §5.1 | yes (main) | yes | Rational equivalence, Chow groups and the divisor class comparison |
| §1.2 | PurityForFlatCohomology §7.4 | yes (main) | yes | Regular local rings are factorial |
| §1.2 | EtaleCohomologyFoundations §F.3 | yes (main) | yes | Finiteness, Artin vanishing and generic acyclicity |
| §1.2 | EtaleCohomologyFoundations §F.4.2 | yes (main) | yes | Classical realization and finite-level cohomology limits |
| §1.2 | EtaleCohomologyFoundations §F.4.4 | yes (main) | yes | Integral finiteness, perfectness and derived reduction |
| §1.2 | EtaleCohomologyFoundations §F.4.6 | yes (main) | yes | Continuous actions and finite-level operation comparison |
| §1.3 | MotivesAndAlgebraicCycles §7.2 | yes (main) | yes | Tate predicates, arithmetic variants and known divisors |
| §1.4 | EtaleCohomologyFoundations §0.11 | yes (main) | yes | Algebraic smooth trace and curve duality |
| §1.4 | MotivesAndAlgebraicCycles §2.7 | yes (main) | yes | Étale realization and all-degree comparison |
| §1.4 | FunctionFieldArithmetic §0.2 | yes (main) | yes | Divisors of degree one |
| §2.1 | MotivesAndAlgebraicCycles §2.2 | yes (main) | yes | Classical Weil cohomology |
| §2.1 | MotivesAndAlgebraicCycles §2.7 | yes (main) | yes | Étale realization and all-degree comparison |
| §2.1 | AlgebraicModuliForArithmeticGeometryPartII §1.2 | yes (main) | yes | Numerical Néron–Severi theorem for proper schemes over a field |
| §2.1 | AlgebraicModuliForArithmeticGeometryPartII §2.12 | yes (main) | yes | Finiteness of rational τ-classes over finite fields and torsion over l |
| §2.1 | WeilConjectures §1.4 | yes (main) | yes | The cohomological determinant comparison |
| §2.1 | WeilConjectures §3.2 | yes (main) | yes | The projective Weil factors |
| §2.2 | SchemeAndStackFoundations §2.11 | yes (main) | yes | Hilbert 90, the Kummer and Artin–Schreier sequences, finite pushforwar |
| §2.2 | SchemeAndStackFoundations §2.15 | yes (main) | yes | Étale cohomology: Gabber, fields, limits, Hochschild–Serre |
| §2.2 | SchemeAndStackFoundations §2.22 | yes (main) | yes | Sheaves of algebras, Azumaya algebras and the Brauer group of a scheme |
| §2.2 | EtaleCohomologyFoundations §F.3 | yes (main) | yes | Finiteness, Artin vanishing and generic acyclicity |
| §2.2 | EtaleCohomologyFoundations §F.4.2 | yes (main) | yes | Classical realization and finite-level cohomology limits |
| §2.2 | EtaleCohomologyFoundations §F.4.4 | yes (main) | yes | Integral finiteness, perfectness and derived reduction |
| §2.2 | WeilConjectures §3.2 | yes (main) | yes | The projective Weil factors |
| §2.3 | MotivesAndAlgebraicCycles §0.4 | yes (main) | yes | Algebraic equivalence over the ground field |
| §2.3 | SchemeAndStackFoundations §2.11 | yes (main) | yes | Hilbert 90, the Kummer and Artin–Schreier sequences, finite pushforwar |
| §2.3 | SchemeAndStackFoundations §5.10 | yes (main) | yes | Adjunction, Riemann–Roch on surfaces, Noether's formula, numerical equ |
| §2.3 | ReductiveGroupsPartII §RG2.3.7 | yes (main) | yes | Lang's theorem and lifting |
| §2.3 | AlgebraicModuliForArithmeticGeometryPartII §2.12 | yes (main) | yes | Finiteness of rational τ-classes over finite fields and torsion over l |
| §2.3 | WeilConjectures §3.2 | yes (main) | yes | The projective Weil factors |
| §2.4 | CrystallineCohomology §CR.4.7 | yes (main) | yes | The crystalline comparison, Frobenius, slopes and the Nygaard filtrati |
| §2.4 | CrystallineCohomology §CR.4.8 | yes (main) | yes | Logarithmic Hodge–Witt sheaves |
| §2.4 | SchemeAndStackFoundations §2.10 | yes (main) | yes | Comparison morphisms between the topologies of a scheme |
| §2.4 | SchemeAndStackFoundations §2.11 | yes (main) | yes | Hilbert 90, the Kummer and Artin–Schreier sequences, finite pushforwar |
| §2.4 | PadicDifferentialEquationsAndRigidCohomology §RD.7.7 | yes (main) | yes | Crystalline, rigid and `ℓ`-adic Weil factors agree for smooth projecti |
| §2.4 | MotivesAndAlgebraicCycles §2.9 | yes (main) | yes | Crystalline realization |
| §3.1 | LefschetzPencilsAndVanishingCycles §3.4 | yes (main) | yes | Existence of Lefschetz pencils |
| §3.1 | LefschetzPencilsAndVanishingCycles §3.5 | yes (main) | yes | Characteristic two, low dimension and finite fields |
| §3.1 | LefschetzPencilsAndVanishingCycles §5.11 | yes (main) | yes | Frobenius polynomials of the fibres |
| §3.1 | DeligneWeightsAndPurity §9.12 | yes (main) | yes | Invariant and vanishing cohomology of a hyperplane section are orthogo |
| §3.1 | EtaleCohomologyFoundations §F.7 | yes (main) | yes | Projective bundles, blow-ups and weak Lefschetz |
| §3.1 | CrystallineCohomology §CR.3.5 | yes (main) | yes | Computations and tests |
| §3.1 | PadicDifferentialEquationsAndRigidCohomology §RD.7.7 | yes (main) | yes | Crystalline, rigid and `ℓ`-adic Weil factors agree for smooth projecti |
| §3.1 | MotivesAndAlgebraicCycles §2.9 | yes (main) | yes | Crystalline realization |
| §3.2 | MotivesAndAlgebraicCycles §7.2 | yes (main) | yes | Tate predicates, arithmetic variants and known divisors |
| §3.2 | SchemeAndStackFoundations §0.9 | yes (main) | yes | Limits of schemes, Noetherian approximation and spreading out |
| §3.2 | SchemeAndStackFoundations §3.5 | yes (main) | yes | Norms of invertible sheaves |
| §3.2 | SchemeAndStackFoundations §4.12 | yes (main) | yes | Generic flatness, flattening, domination and Chow's lemma |
| §3.2 | SchemeAndStackFoundations §4.13 | yes (main) | yes | Regular schemes, resolution of curves, Serre's criterion, Bertini |
| §3.2 | SchemeAndStackFoundations §4.16 | yes (main) | yes | Alterations |
| §3.2 | SchemeAndStackFoundations §4.19 | yes (main) | yes | de Jong's alteration theorem over a field |
| §3.2 | EtaleCohomologyFoundations §0.8 | yes (main) | yes | Algebraic proper supports and finite traces |
| §3.2 | EtaleCohomologyFoundations §F.0.4 | yes (main) | yes | Étale topological invariance |
| §3.2 | EtaleCohomologyFoundations §F.6 | yes (main) | yes | Smooth purity, Gysin maps and cycle classes |
| §3.2 | EtaleCohomologyFoundations §G.2 | yes (main) | yes | Nagata compactification over a qcqs base |
| §3.2 | DeligneWeightsAndPurity §7.12 | yes (main) | yes | Weight bounds for `H^i_c` and `H^i` over a finite field, and purity of |
| §3.2 | DeligneWeightsAndPurity §8.3 | yes (main) | yes | Generic mixedness of `R^i f_*` over a base of finite type over `ℤ[1/ℓ] |
| §3.2 | DeligneWeightsAndPurity §9.6 | yes (main) | yes | The hard Lefschetz theorem |
| §3.3 | EtaleCohomologyFoundations §0.9 | yes (main) | yes | Algebraic cycle classes and the projective bundle formula |
| §3.3 | EtaleCohomologyFoundations §F.4.2 | yes (main) | yes | Classical realization and finite-level cohomology limits |
| §3.3 | EtaleCohomologyFoundations §F.4.4 | yes (main) | yes | Integral finiteness, perfectness and derived reduction |
| §3.3 | EtaleCohomologyFoundations §F.4.6 | yes (main) | yes | Continuous actions and finite-level operation comparison |
| §3.3 | SchemeAndStackFoundations §2.11 | yes (main) | yes | Hilbert 90, the Kummer and Artin–Schreier sequences, finite pushforwar |
| §3.3 | SchemeAndStackFoundations §2.15 | yes (main) | yes | Étale cohomology: Gabber, fields, limits, Hochschild–Serre |
| §3.3 | DeligneWeightsAndPurity §7.15 | yes (main) | yes | Purity for proper smooth varieties and rational homology manifolds ove |
| §3.4 | DeligneWeightsAndPurity §9.6 | yes (main) | yes | The hard Lefschetz theorem |
| §3.4 | EtaleCohomologyFoundations §F.0.4 | yes (main) | yes | Étale topological invariance |
| §3.4 | MotivesAndAlgebraicCycles §2.7 | yes (main) | yes | Étale realization and all-degree comparison |
| §3.5 | MotivesAndAlgebraicCycles §2.9 | yes (main) | yes | Crystalline realization |
| §3.5 | CrystallineCohomology §CR.3.2 | yes (main) | yes | Base change and perfectness |
| §3.5 | CrystallineCohomology §CR.3.3 | yes (main) | yes | Products, Chern classes and the Leray spectral sequence |
| §3.5 | CrystallineCohomology §CR.3.4 | yes (main) | yes | Frobenius |
| §3.5 | EtaleCohomologyFoundations §F.7 | yes (main) | yes | Projective bundles, blow-ups and weak Lefschetz |
| §3.5 | SchemeAndStackFoundations §0.12 | yes (main) | yes | Étale neighbourhoods and the henselization of a pair |
| §3.5 | SchemeAndStackFoundations §0.14 | yes (main) | yes | Henselian pairs: characterisations, permanence, finite étale algebras, |
| §3.5 | SchemeAndStackFoundations §0.15 | yes (main) | yes | Néron–Popescu desingularization |
| §3.5 | SchemeAndStackFoundations §3.5 | yes (main) | yes | Norms of invertible sheaves |
| §3.5 | SchemeAndStackFoundations §4.13 | yes (main) | yes | Regular schemes, resolution of curves, Serre's criterion, Bertini |
| §3.5 | SchemeAndStackFoundations §4.19 | yes (main) | yes | de Jong's alteration theorem over a field |
| §3.5 | SchemeAndStackFoundations §5.1 | yes (main) | yes | Rational equivalence, Chow groups and the divisor class comparison |
| §3.5 | SchemeAndStackFoundations §5.7 | yes (main) | yes | holds the Chow blow-up decomposition, smooth centre of constant codimension |
| §4.1 | HeightsRationalPointsAndObstructions §1.0a | yes (main) | yes | Native additive points and multiplication kernels |
| §4.1 | JacobianChallenge §E.3 | yes (main) | yes | The higher-dimensional Picard functor and dual |
| §4.1 | JacobianChallenge §E.4 | yes (main) | yes | Duality API |
| §4.1 | NeronModelsAndSemistableAbelianVarieties §1.1 | yes (main) | yes | The Néron mapping property |
| §4.1 | NeronModelsAndSemistableAbelianVarieties §1.9 | yes (main) | yes | Spreading out and the Dedekind local-to-global construction |
| §4.2 | SchemeAndStackFoundations §0.13 | yes (main) | yes | Ind-étale algebras and the properties of the henselization |
| §4.2 | SchemeAndStackFoundations §0.14 | yes (main) | yes | Henselian pairs: characterisations, permanence, finite étale algebras, |
| §4.2 | SchemeAndStackFoundations §0.15 | yes (main) | yes | Néron–Popescu desingularization |
| §4.2 | SchemeAndStackFoundations §0.31 | yes (main) | yes | G-rings under henselization and adic completion |
| §4.2 | SchemeAndStackFoundations §2.10 | yes (main) | yes | Comparison morphisms between the topologies of a scheme |
| §4.2 | SchemeAndStackFoundations §2.15 | yes (main) | yes | Étale cohomology: Gabber, fields, limits, Hochschild–Serre |
| §4.3 | ArithmeticGaloisRepresentations §6.3 | yes (main) | yes | The Tate curve and local Euler factors |
| §4.3 | NeronModelsAndSemistableAbelianVarieties §5.6 | yes (main) | yes | The local Euler polynomial at bad places |
| §4.3 | InverseGaloisAndArithmeticFundamentalGroups §IG.0.T3 | yes (main) | yes | Rational constructible trace formula for all powers |
| §4.3 | DeligneWeightsAndPurity §0.10 | yes (main) | yes | The characteristic power series `det(1 − tF)` and traces of powers |
| §4.3 | EtaleCohomologyFoundations §F.4.5 | yes (main) | yes | Rational realization and finite-dimensional cohomology |
| §4.4 | HeightsRationalPointsAndObstructions §0.10 | yes (main) | yes | Polarized function fields |
| §4.4 | HeightsRationalPointsAndObstructions §0.19 | yes (main) | yes | Néron–Tate heights |
| §4.4 | HeightsRationalPointsAndObstructions §0.21 | yes (main) | yes | The symmetric bilinear form |
| §4.4 | HeightsRationalPointsAndObstructions §1.10 | yes (main) | yes | Lang–Néron |
| §4.4 | HeightsRationalPointsAndObstructions §1.11 | yes (main) | yes | The function-field height kernel |
| §4.4 | JacobianChallenge §E.3 | yes (main) | yes | The higher-dimensional Picard functor and dual |
| §4.5 | NeronModelsAndSemistableAbelianVarieties §1.9 | yes (main) | yes | Spreading out and the Dedekind local-to-global construction |
| §4.5 | NeronModelsAndSemistableAbelianVarieties §1.11 | yes (main) | yes | The invariant-differential lattice |
| §4.5 | NeronModelsAndSemistableAbelianVarieties §2.2 | yes (main) | yes | The component group |
| §4.5 | SchemeAndStackFoundations §2.6 | yes (main) | yes | Quasi-coherent cohomology |
| §5.1 | AdicCoefficientsAndComparisonsPartII §0.11 | yes (main) | yes | Universal resolvability of quasi-excellent surfaces |
| §5.1 | JacobianChallenge §D.8 | yes (main) | yes | The Jacobian over any field |
| §5.1 | SchemeAndStackFoundations §2.1 | yes (main) | yes | Pullback and higher direct images on sites |
| §5.1 | SchemeAndStackFoundations §2.2 | yes (main) | yes | Leray and Čech spectral sequences |
| §5.1 | SchemeAndStackFoundations §2.22 | yes (main) | yes | Sheaves of algebras, Azumaya algebras and the Brauer group of a scheme |
| §5.1 | SchemeAndStackFoundations §4.9 | yes (main) | yes | The theorem on formal functions and Stein factorisation |
| §5.1 | SchemeAndStackFoundations §4.13 | yes (main) | yes | Regular schemes, resolution of curves, Serre's criterion, Bertini |
| §5.2 | JacobianChallenge §E.3 | yes (main) | yes | The higher-dimensional Picard functor and dual |
| §5.2 | JacobianChallenge §E.8 | yes (added by this pull request) | yes | Abelian varieties in Jacobians of curves |
| §5.2 | AbelianSchemesAndArithmeticModuli §A6.3 | yes (main) | yes | Images of homomorphisms over the original field |
| §5.2 | AbelianSchemesAndArithmeticModuli §A6.5 | yes (main) | yes | Poincaré complete reducibility |
| §5.3 | NeronModelsAndSemistableAbelianVarieties §1.11 | yes (main) | yes | The invariant-differential lattice |
| §5.3 | NeronModelsAndSemistableAbelianVarieties §2.2 | yes (main) | yes | The component group |
| §5.3 | NeronModelsAndSemistableAbelianVarieties §2.3 | yes (main) | yes | The Chevalley decomposition of the identity fibre |
| §5.3 | ReductiveGroupsPartII §RG2.3.7 | yes (main) | yes | Lang's theorem and lifting |
| §5.3 | SchemeAndStackFoundations §0.14 | yes (main) | yes | Henselian pairs: characterisations, permanence, finite étale algebras, |
| §5.3 | SchemeAndStackFoundations §2.6 | yes (main) | yes | Quasi-coherent cohomology |
| §5.3 | SchemeAndStackFoundations §2.7 | yes (main) | yes | Cohomology with supports and local cohomology |
| §6.1 | AsymptoticSpectra §1.2 | yes (main) | yes | The duality theorem |
| §6.1 | AsymptoticSpectra §3.1 | yes (main) | yes | Restriction and tensor rank |
| §6.1 | SpectralPointsOfPlacedTensors §1.2 | yes (open head, earlier in the merge order) | yes | Labels and wires |
| §6.2 | ArithmeticTensorPrices §8.5 | yes (main) | yes | Geometric prices |
| §6.2 | ArithmeticTensorPrices §9.2 | yes (main) | yes | Sums, labels, wires and moving legs |
| §6.2 | ArithmeticTensorPrices §9.3 | yes (main) | yes | Prices for the trivial absolute value |
| §6.3 | SpectralPointsOfPlacedTensors §1.1 | yes (open head, earlier in the merge order) | yes | Grouping along maps of party types |
| §6.3 | SpectralPointsOfPlacedTensors §1.2 | yes (open head, earlier in the merge order) | yes | Labels and wires |
| §6.3 | SpectralPointsOfPlacedTensors §1.3 | yes (open head, earlier in the merge order) | yes | Placed tensors and ordinary sums |
| §6.3 | ArithmeticTensorPricesPartII §8.4 | yes (open head, earlier in the merge order) | yes | Dual-test prices |
| §8.1 | AlgebraicModuliForArithmeticGeometry §4.1 | yes (main) | yes | Gerbes and relative locality |
| §8.1 | AlgebraicModuliForArithmeticGeometry §4.2 | yes (main) | yes | Bandings and band-preserving equivalences |
| §8.1 | AlgebraicModuliForArithmeticGeometry §4.3 | yes (main) | yes | Neutralizations and derived classification |
| §8.1 | HeightsRationalPointsAndObstructions §2.6a | yes (main) | yes | Twisted modules |
| §8.1 | SchemeAndStackFoundations §2.10 | yes (main) | yes | Comparison morphisms between the topologies of a scheme |
| §8.3 | SchemeAndStackFoundations §1.21 | yes (main) | yes | Quotient stacks, line bundles with a section, root stacks |
| §9.1 | ArithmeticTensorPrices §8.5 | yes (main) | yes | Geometric prices |
| §10.2 | EtaleCohomologyFoundations §0.9 | yes (main) | yes | Algebraic cycle classes and the projective bundle formula |
| §10.2 | EtaleCohomologyFoundations §F.1 | yes (main) | yes | holds finite-coefficient cohomology and its underlying abelian cohomology |
| §10.2 | SchemeAndStackFoundations §2.1 | yes (main) | yes | Pullback and higher direct images on sites |
| §10.2 | SchemeAndStackFoundations §2.26 | yes (added by this pull request) | yes | Universe invariance of sheaf cohomology |
| §10.3 | ArithmeticTensorPrices §8.5 | yes (main) | yes | Geometric prices |
| §10.4 | NeronModelsAndSemistableAbelianVarieties §1.1 | yes (main) | yes | The Néron mapping property |
| §10.4 | NeronModelsAndSemistableAbelianVarieties §2.2 | yes (main) | yes | The component group |
| §10.5 | NeronModelsAndSemistableAbelianVarieties §1.9 | yes (main) | yes | Spreading out and the Dedekind local-to-global construction |
| §10.6 | SchemeAndStackFoundations §4.13 | yes (main) | yes | Regular schemes, resolution of curves, Serre's criterion, Bertini |
| §10.6 | StableReduction §4.1 | yes (main) | yes | Blowups as projective morphisms |
| §10.7 | NeronModelsAndSemistableAbelianVarieties §1.9 | yes (main) | yes | Spreading out and the Dedekind local-to-global construction |

- Previous review (at 5657388): it had no finding. The folder has not changed since; of its remarks, the id collision is C01 here, the GS20 locator C02, the Check of §10.2 N01 (true under the Conventions, so wording only), the description's Lean sentence C04, and the suppliers' lists N02, of which the JacobianChallenge reference entry is now added.
- Source locators checked against the texts: 52. OAI26TCD 21 (Main Theorem, Theorems 1.1, 1.2, (1.1), pp. 1–2; Definitions 2.1–2.6, Theorem 2.7, pp. 8–9; 2.18, 2.20, p. 15; Lemma 3.1, p. 18; Definitions 3.2–3.10, pp. 19–21; Theorem 3.11, p. 21; §3.5.1, p. 22; Theorem 5.1, p. 25; §12.4, p. 61; Lemma 13.1, Proposition 13.2, pp. 62–63; Corollary 14.1, pp. 74–76); MIL86 11; MIL88 4; MOR19 7; KAH23 6; GEI21 2; GS20 3; CTS09, MILJV, TAT66 and MIL75 (two) at their printed pages.
- Formal sources read at commit 25d68c0 of openai/math: both statement files (every definition used in §§10.1 and 10.4), `Comparator.lean`, `Resolution/Statement.lean`, `FunctionFieldBSD/Resolution/Spec.lean`, `SpectralPrices/Spec.lean`, `LFunctions/KatoTrihan.lean`, `TateShafarevich/Spec.lean`, `Schanuel/TensorPrice/Basic.lean`.
- Library declarations opened at the pins: Mathlib `ContinuousCohomology.tateShafarevich` (RepresentationTheory/Homological/ContCohomology/Sha.lean), `Subspace.forall_mem_dualAnnihilator_apply_eq_zero_iff` (LinearAlgebra/Dual/Lemmas.lean); Tau Ceti `subsingleton_brauerGroup_of_finite`, `Divisor.degree_principal`, `GmEtale`, `muEtale`, `kummerSequence` (big site only), `Sheaf.H.pullback`, the ulift sheafification instance, `LineBundleClass`, `AbelianVariety`, `IsFunctionField`, `Place.Completion`, `IdealSheafData.blowup`. No dual abelian variety, twisted bundle on a gerbe or root stack at the pin: the docstring's reasons hold.
- Cross-roadmap citations: 163 section–citation pairs over 103 cited sections, all found (main; SpectralPointsOfPlacedTensors §§1.1–1.3 and ArithmeticTensorPricesPartII §8.4 at their open heads; §E.8 and §2.26 in this pull request); the opening of each cited section was read for the clause used (table above).
- Automatic checks at this head: the full run with the supplier-gap check reported every count 0. The dependency check printed `depcheck: 82 roadmaps, 324 edges, 0 problem(s)`, with no UPWARD, CYCLE or moved line. The section check reported no finding against the base. `lake env lean` on `Suggested.lean`: exit 0, no message; the file has no declaration, so there is no elaborated signature to compare and no one-tactic probe to run.
- Filed text: 14 sections compared (board issue 40539); departures: none. Filed §5 is carried in §10.6 and would, after R01, be carried as `cited: ResolutionInPositiveCharacteristic §§2.3 and 8.1`; filed §7 (a) has the wording R02 is about, and the definition R02 asks for states it precisely. Filed §12 (a) is kept and §10.7 (c) is added beside it; filed §14 is carried as the targets of Layers 2, 3 and 5.
- `metadata.toml`: `topic = "math.AG"`, `core = true`, as an arithmetic-geometry roadmap should have.

Downstream use: §10.3 (a) divisor headline, 7 clauses: Picard package → §§10.1, 10.2 (b); Kummer package → §10.1, §10.2 (b) with SchemeAndStackFoundations §2.26 and EtaleCohomologyFoundations §§0.9, F.1; finite `k`, smooth projective `X` of dimension ≤ 2 → §10.1; `Ω` → Mathlib `IsAlgClosure`; `cycleQ` → §10.1 with §1.1; Frobenius action → §10.1; equality of range and fixed space → §§1.2–1.4 with SurfaceTate(p), or §9.1 with §6.2 under (c).
Downstream use: §10.8 function-field headline on the formal route, 6 clauses: packages, bases, completions, degrees, setup → §§10.2, 10.4; `(P_L)` → §6.3 (hypothesis); (R) → §10.6, also ResolutionInPositiveCharacteristic §2.3 (R01); joints → §10.7 (a) from §5.3, (b) hypothesis; clauses (1)–(9) → §10.7; restriction and volume data → §10.4. (§10.5: the same conclusion from §§4.1, 4.3, 4.4, 5.4.)
Downstream use: §9.1 (a) SurfaceTate(p), 6 clauses: `(P′)_p` → §6.1 (hypothesis); J6 → §7.3; J7 → §8.4, whose class `α ∈ H²(X, H; ℤ_ℓ(1))` and pointed gerbe have no provider (R02); J8 → §8.5; parameter choice → route of §9.1 (computed above); conclusion `(C_ℚ)` → §1.2.
Overlap check: read TwistedBundlesAndHermitianPencils, PlanarPricesInPositiveCharacteristic, RankTestsAndBlockApproximation, TwistedBundlesAndHermitianPencilsPartII, ArithmeticTensorPricesPartII (open), LefschetzPencilsAndVanishingCycles, ArithmeticTensorPrices, MordellLawrenceVenkateshPartII (main), with ResolutionInPositiveCharacteristic, RankGapsOnThickCrosses and MotivesAndAlgebraicCycles. Shared objects and owners:
- (R), (R₀) and (R) ⇒ (R₀): ResolutionInPositiveCharacteristic §§2.3 and 8.1, earlier in the merge order (R01).
- `(P′)_p`, `(P_L)` and "geometric price ⇒ `(P′)_p`": this roadmap, §§6.1–6.3, earlier in the merge order than PlanarPricesInPositiveCharacteristic, whose §6.1 restates the forms to prove them and whose Downstream consumers names this roadmap as their owner.
- The Tate predicate and the fibred-surface equivalence: MotivesAndAlgebraicCycles §7.2, cited here; TwistedBundlesAndHermitianPencils §5.3 reaches `(C_ℚ)` from another named hypothesis.
- Cohomology of a pair `Hⁱ(X, Z; A)`: TwistedBundlesAndHermitianPencils §4.3; used and not defined here (R02).
- RankGapsOnThickCrosses, RankTestsAndBlockApproximation: nothing shared, by their own scope sections.
Source independence: 26 passages compared with 12 sources and 9 files of the formal library (every sampled locator, and §§1.2, 2.2, 3.2, 3.5, 5.1, 5.3, 6.3, 9.1); the statements of the named inputs in §§7.3, 8.4 and 8.5 keep the clause order of OAI26TCD, Theorems 2.7, 3.11 and 5.1, as lists of hypotheses must, in other words; nothing else shared beyond formulas and titles; largest share OAI26TCD, 27 of 135 mentions of a source key; contents compared with OAI26TCD (§§1–14): independent, the source's Part III being Layers 1–5 here and the order of Layers 7, 8, 9 forced by the *Needs:* lines of §§8.2 and 9.1.
Research link: Layers 1–5 state, given the surface case, the reductions and consequences of Tate (1966), Milne (1975, 1986, 1988), Morrow (2019), Ambrosi (2018), Kahn (2023), Kato–Trihan (2003) and Geisser–Suzuki (2020); Layers 6–10 state OpenAI's 2026 deduction of the surface case and its statement files. Rests on the README's references and the texts opened.
Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …"). It meets the published, personal and fit tests for §§6.1–10.8, which are carried only by OAI26TCD, OAI26CC and OAI26lib (openai/math). Field: arithmetic geometry. The other headlines are refereed: Amer. J. Math. 108 (1986), Ann. of Math. 102 (1975), Compositio Math. 68 (1988) and Sém. Bourbaki exp. 306, all verified on the texts. No author matches CBirkbeck.

## Not verifiable

- KT03, the main theorem of Chapter I, p. 541: paywalled and recorded as uncertified; read through GS20, Conjecture 2.2 and the end of §1, and OAI26TCD, §1.1, p. 2.
- GAB83: the citation is waived; the note was not opened. It is used in §2.2 only.
- OAI26lib files named in §§6.3, 10.6 and 10.7 other than those listed above (`SpectralPrices/Existence.lean`, `Assembly/TateSurface.lean`, `Resolution/Instance.lean` beyond its statement, `Blowup.lean`, `LFunctions/BirchSwinnertonDyer.lean`, `StatementComparison/BirchSwinnertonDyer.lean`): not opened, so the README's sentences on what the library's terms take were not checked.
- STACKS, Lemmas 29.38.7 and 29.40.5 (§10.6): not opened this round.

## Source issues

- **Gap** in MOR19 at Corollary 1.5, proof, pp. 8–9: the source takes a line in the linear system of `Y` as a pencil through `Y` and writes the blow-up's Picard group with one exceptional divisor; it should pass to a multiple or a cover, an ample `Y` possibly not moving, and allow one exceptional divisor per component of the base locus; affects the proof.
- **Error** in MIL86 at Theorem 0.2, p. 299: the source defines the exponent `α_r(X)` with the term `−s_(2r)(r)`; it should be `−2s_(2r)(r)`; affects a stated result; corrected in print at MIL88, §6, before Proposition 6.4, p. 94.
- **Gap** in MIL86 at Proposition 1.15, proof, p. 310: the source deduces the sequence from degeneration of the slope spectral sequence alone; it should also show that the other terms add nothing to the kernel or cokernel of the Frobenius map; affects the proof; corrected in print at MIL88, §8, p. 100.

## For the human reviewers

- Licence: README §§10.1 and 10.4 restate in prose, field by field and in the files' order, the definitions of OpenAI's `TateDivisorsSurface.lean` and `FunctionFieldBSD.lean` (Apache 2.0, OpenAI copyright line), credited as OAI26CC. No Lean text is copied.
- Licence: README §§7.3, 8.4 and 8.5 state OAI26TCD's Theorems 2.7, 3.11 and 5.1 as named inputs, clause for clause in the README's words; the manuscript is in the same Apache 2.0 repository and is not peer reviewed.
