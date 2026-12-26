# Review of SchemeAndStackFoundations (pull request #9165 at 973b775)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 49 changed lines since `8afd7be`. The change is one supplier addition, §0.32 at the end of Layer 0, cited by ResolutionInPositiveCharacteristicPartVI §2.2. I recomputed its three statements, its routes and its four Checks, read its Stacks locators at their tags, and opened its Mathlib and Tau Ceti names at the pins. Everything holds, and there is no finding. Accepted with three small corrections, none blocking: the id 0.32 is shared with other open pull requests; the consumer cites clause letters the section does not carry; one step of a route is given without its reason. Nothing is left for a human to decide.

## C01 — Five other open pull requests also add a §0.32 to this roadmap

§0.32 is also added by #4629, whose head I could not read, and by four other pull requests, each with a different subject:

- #7685: fibres, the projection formula and duality of direct images along finite locally free morphisms;
- #7690: flat monomorphisms;
- #7710: monomial bases over `R`-th powers;
- #8268: Frobenius through a thickening.

Whichever pull request merges second renumbers its addition and its citations. If this one merges after the others, the citations of §0.32 in ResolutionInPositiveCharacteristicPartVI move with it: the opening of its Layer 2, §2.2, Layer 2's Dependencies, the supplier contract and the reference entry. The description already says this, so nothing is asked of the text at this head.

## C02 — ResolutionInPositiveCharacteristicPartVI cites "§0.32(b)", but §0.32 labels none of its statements

The consumer's §2.2 (its README, line 296) cites "SchemeAndStackFoundations §0.32(b)". Its supplier contract describes the section as clauses (a), (b), (c). §0.32 itself names its three statements *separable_elements_subalgebra*, *idempotent_mem_separable_tensor* and *geometrically_connected_of_separably_closed*, and its routes refer to "the second statement" and "the third statement". It carries no letters, so a reader following "(b)" has to guess what it points to.

The order of the statements matches the consumer's letters. The smallest repair would be to put (a), (b), (c) before the three "Prove" clauses in the first paragraph of §0.32 (lines 2665–2667). Alternatively, the consumer could cite *idempotent_mem_separable_tensor* by name.

## C03 — The route to the second statement asserts, without a reason, that the separable part of a finitely generated algebra is finite

The route asserts that a finitely generated `S′` has a "finite product of finite separable field extensions `K_i`" as its separable elements (lines 2687–2688). This is the only step of the routes that is not routine, and neither the text nor the *Needs:* line says what proves it. It does hold:

- A finite étale subalgebra `E = ∏ K_i` of `S′` splits `S′` into that many nonzero factors. So `E` has at most as many factors as `Spec S′` has connected components, and there are finitely many because `S′` is Noetherian.
- Each `K_i` embeds in the fraction field of `S′/𝔭`, for 𝔭 a minimal prime of its factor. It therefore lies in the algebraic closure of `K` in that field, which is finite over `K` by Tau Ceti `TauCeti.finiteDimensional_algebraicClosure` (an instance for field extensions essentially of finite type).
- Hence such `E` have bounded dimension. `S′_s` is the directed union of the `K[x_1, …, x_n]` with the `x_i` separable, so it is one of them.

A sentence to this effect, with that declaration on the *Needs:* line, would close the route. The Galois descent in the first route (the Galois-stable subalgebra descending to `S`) is Tau Ceti `TauCeti.GaloisDescent.span_invariants_eq_top`, which could go on the same line.

## Previous findings

The previous AI review of this folder read another pull request (#8268) and raised no finding. Its sections §2.26, §3.10 and §4.26 are not at this head.

- C01 of that review (ids shared with other open pull requests): it recurs here, for §0.32, as C01.
- N01 of that review (the title of §2.26): the text is not in this pull request, so it does not apply.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.32 *separable_elements_subalgebra* | `ℚ(√2, √3)`; `K[x]/(x²)`; `S = 0` | `√2 + √3` is a root of `X⁴ − 10X² + 1`, roots `±√2 ± √3` distinct; `a + bx`, `b ≠ 0`, has min. poly `(X − a)²`, so `S_s = K`; `S = 0`: min. poly `1`, separable | holds | none |
| route of the subalgebra | `K[x] ≅ K[X]/(f)`, `f` separable | `K[x] ⊗ K[y]` étale, quotient a product of some of its factors, subalgebras of étale algebras étale, so `x + y`, `xy` separable | holds | none |
| 0.32 *idempotent_mem_separable_tensor* | `K = ℚ`, `S = ℚ(i) × ℚ[x]/(x²)`, `T = ℚ(i)` | `S ⊗ T ≅ ℚ(i)² × ℚ(i)[x]/(x²)`: 8 idempotents; `S_s = ℚ(i) × ℚ`, `S_s ⊗ T ≅ ℚ(i)³`: 8, injecting | holds | none |
| same, infinite `S` | `S = ∏_ℕ K`, `T = L` finite Galois | `S ⊗ L ≅ ∏ L`; idempotents are 0/1 sequences, finitely valued, hence algebraic with separable min. poly, so in `S_s ⊗ L` | holds | none |
| 0.32 *geometrically_connected_of_separably_closed* | `K = ℝ`, `S = ℝ[x, y]/(x² + y²)`, `T = ℂ`, `ℂ × ℂ` | graded domain: algebraic elements in degree 0, `S_s = ℝ`; `S ⊗ ℂ`: two lines meeting at 0, connected; `T = ℂ²`: 4 idempotents both sides | holds | none |
| same, hypothesis needed | `S = ℚ(∛2)` | `S_s = S ≠ ℚ`; `S ⊗ ℚ(∛2, ω)` splits into three factors, disconnected | consistent | none |
| route, finite Galois step | `W` = `L`-span of the conjugates of `e` | `W ≅ L^m`, `G`-stable, `W = W^G ⊗ L`, `W^G` étale `⊆ S_s = K`, so `W = L`, `e ∈ {0, 1}` | holds | none |
| route, finite `κ` step | `K = 𝔽_p(t)`, `κ = S = K(t^(1/p))` | `κ′ = K`, `q = p`; `(Σ s_i ⊗ c_i)^p = Σ s_i^p ⊗ c_i^p ∈ S ⊗ K = S` | holds | none |
| route, arbitrary `Ω` step | `R ⊆ Ω` f.g. domain, `e ≠ 0, 1` | images of `D(e)`, `D(1 − e)` open, nonempty, meet; Jacobson gives maximal `m` there; primes over `m` contain `m(S ⊗ R)`, so `ē ≠ 0, 1` | holds | none |
| route, idempotents of `S ⊗ T` | open surjective map, connected fibres `Spec(S ⊗ κ(𝔭))` | clopen `U`: `f(U)`, `f(Uᶜ)` open, disjoint, covering; `U = f⁻¹(f(U))`, `D(1 ⊗ t) = f⁻¹(D(t))` | holds | none |
| route, second statement | `S′` f.g.; `S′_i` over `K_i` | `S′_s` finite étale (C03); separable over `K_i` implies separable over `K`, so `(S′_i)_s = K_i` | holds | C03 |
| Check 1 | `K = ℚ`, `S = T = ℚ(i)` | `e² = (2 − 2 i ⊗ i)/4 = e`; under `a ⊗ b ↦ (ab, a b̄)`, `e ↦ (1, 0)`: not `1 ⊗ t` | true | none |
| Check 2 | `K[x]/(x²)`; `K(t^(1/p))` over `𝔽_p(t)` | `Ω[x]/(x²)` local; `S ⊗ S = S[X]/(X^p − t) = S[X]/((X − t^(1/p))^p)` local; `S_s = K` both | true | none |
| Check 3 | `S = 0` | `S ⊗ T = 0`, idempotents `{0} = {1 ⊗ t}`; `Spec 0 = ∅`, not connected (Mathlib `ConnectedSpace` includes `Nonempty`) | true | none |
| Check 4, comparisons | Stacks 037S, 037W; Tau Ceti theorem | 037S: all extensions iff finite separable ones; 037W: `R → R ⊗ S` bijective on idempotents; Tau Ceti: `[IsAlgClosed k]`, `Spec A` preconnected, `c ⊗ₜ 1` | true (factors swapped) | none |
| consumer use, RPCVI §2.2 | char `p`, `S`, `T` commutative `K`-algebras | §0.32's second statement holds in every characteristic, for all commutative `S`, `T` | covered | C02 |

Supplier citations of the changed section. §0.32 cites no other roadmap; its library citations are:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.32 | Mathlib `PrimeSpectrum.isOpenMap_comap_algebraMap_tensorProduct_of_field` | yes (`RingTheory/Spectrum/Prime/Chevalley.lean`) | yes: `Spec(A ⊗_K B) → Spec A` open for any `K`-algebras | applied to the right factor; commutativity |
| 0.32 | Mathlib `AlgebraicGeometry.GeometricallyConnected` | yes (`AlgebraicGeometry/Geometrically/Connected.lean`) | yes: every field-valued fibre is a `ConnectedSpace` | matches the section's "that is" clause |
| 0.32 | Mathlib `IsJacobsonRing`, `Algebra.Etale`, `IsGalois`, `IsIdempotentElem`, `TensorProduct` | yes | yes | |
| 0.32 (Check) | Tau Ceti `IsIdempotentElem.exists_isIdempotentElem_eq_tmul_one` | yes (`RingTheory/Idempotents/Connected/ScalarExtension.lean`) | yes: the case of an algebraically closed field | |

- Placement and form: §0.32 directly follows §0.31 and precedes Layer 0's Examples. The id 0.32 is the next free one; on main "0.32" occurs only inside `10.32.1`, `10.32.2` and `10.32.5`. No old line is changed, the change adds no list line, and adds no Lean declaration; Layer 0's sections carry no signatures in `Suggested.lean`.
- Source locators checked against the text: 3, at the Stacks tags 037T (Definition 10.48.3), 037S (Lemma 10.48.2) and 037W (Lemma 10.48.6), Algebra chapter, printed pp. 115–116. All three are already given in the consumer's reference entry, and each states what §0.32 cites it for.
- Library declarations opened at the pins: 2 Mathlib files, plus 4 Tau Ceti files (the Check's comparison, and those named in C03). The Tau Ceti files hold the algebraically closed case, the rational-point criterion `TauCeti.geometricallyConnected_of_section`, finiteness of algebraic closure, and Galois descent of spans. None states §0.32.
- Duplication: Mathlib and Tau Ceti have no subalgebra of separable elements of a commutative algebra, and no separable-closure criterion for geometric connectedness. GroupSchemesOverABase §4.7 (π₀ for schemes of finite type) covers the finite-type case, but it cites SchemeAndStackFoundations 22 times and is its consumer. So the general statement belongs here.
- Automatic checks: all passed at this head. Dependency check: `depcheck: 154 roadmaps, 821 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 8afd7be9a1db (CYCLE, UNRESOLVED and HELD block)`. No gap introduced, and no fingerprint change (§0.32 is new).
- Elaboration: `lake env lean` on `TauCetiRoadmap/SchemeAndStackFoundations/Suggested.lean` gives 66 diagnostics, all `declaration uses sorry`, and no error. The file is unchanged since the merge base.
- Seeded sample: §0.32 was checked in full. The other fourteen sampled targets are untouched text that the change does not affect, so a review of the change does not re-check them.
- Pull request's text: checked against this head. Its sentences on this folder hold (a new section at the end of a layer, nothing else changed, the next free id, §0.32 shared with other open pull requests, cited by the roadmap), and no change to this folder goes unstated.
- Filed text: none found.

Overlap check: read the scope of PurityForFlatCohomology, EtaleCohomologyFoundations and VirtualFundamentalClassPartII, and GroupSchemesOverABase §4.7. Nothing is shared, apart from the finite-type special case in GroupSchemesOverABase §4.7, which is downstream of this roadmap; the general statement is owned here. The §0.32 sections of #7685, #7690, #7710 and #8268 have other subjects.

Source independence: changed passages only. I compared 6 passages (the statement paragraph, the three route steps, Check 4, and the definition clause) with 1 source: Stacks Algebra §10.48 and the proof of Varieties Lemma 33.7.17 (04PZ). At most five consecutive words are shared ("induces a bijection on idempotents"), and that wording is forced by the mathematics. The routes argue differently from Stacks (Galois descent and closed points of Jacobson rings, against Stacks' reduction to finite type). Largest share: stacks-project, 3 of 3 locators in the changed text. The arrangement was not compared, since no layer is added, removed or reordered.

Research link: the README's Summary makes this roadmap the general algebraic geometry the arithmetic roadmaps stand on, de Jong's alterations (1996) among its headlines; §0.32, the separable-closure criterion for geometric connectedness, is also the step in Stacks' proof of Gabber's Varieties Lemma 33.7.17, and it feeds ResolutionInPositiveCharacteristicPartVI §2.2. Rests on the README and Stacks.

Scope: mainstream mathematics — headlines include de Jong's alterations, Publ. Math. IHÉS 83 (1996) (venue from the README's Numdam link); the added §0.32 is commutative algebra, its parts stated in Stacks Algebra Lemmas 10.48.2, 10.48.6 and the proof of Varieties Lemma 33.7.17, read at stacks.math.columbia.edu; nothing rests on the author's own work.

## Filed text

Filed text: none found.

## Not verifiable

- #4629 also changes this roadmap and adds a §0.32. Its head is not among the checkouts I could read, so its §0.32 was not compared.

## Source issues

- none

## For the human reviewers

- none
