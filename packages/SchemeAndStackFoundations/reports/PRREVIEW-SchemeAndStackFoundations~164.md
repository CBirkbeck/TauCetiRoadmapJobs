# Review of SchemeAndStackFoundations (pull request #7685 at 2ce376f)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 334 changed lines since `784cd2c`. I recomputed every statement and Check of the seven supplier sections (§§0.32–0.34 at the end of Layer 0, §§2.26–2.29 at the end of Layer 2) on explicit instances, read the Stacks tags they cite, opened the Tau Ceti and Mathlib declarations they name at the pins, followed their use in RankGapsOnThickCrosses, ran the dependency and section checks and elaborated the Lean file: every statement holds as written, so there are no findings. Accepted, with four small corrections (the new ids collide with three other open pull requests; §0.32's finite-flat `ω_f` is §2.20's dualising module with no comparison; §2.29(b) carries a hypothesis it does not use; one sentence of §2.27 is ambiguous) and two format notes, none blocking. Nothing is left for a human to decide.

## C01 — Three other open pull requests also add §§0.32–0.34 or §2.26 to this README, each on another subject

- #7690 adds "### 0.32 Flat monomorphisms induce isomorphisms of local rings".
- #4629 adds §0.32 "G-rings under strict henselization", §0.33 "Universal injectivity tested at closed points" and §0.34 "Weakly normal and absolutely weakly normal rings".
- #7673 adds "### 2.26 The ℓ-adic Kummer sequence and the Tate module of the cohomological Brauer group".

Main has none of these ids. Whichever pull request merges second renumbers its addition and its citations. For this pull request that means about sixty citations in RankGapsOnThickCrosses: Convention (iii), §§1.3, 1.4, 2.1–2.10, 3.2, 4.1, 4.2, 5.1, 5.2, 6.2, 6.3 and 7.2, and its supplier contracts.

The description's merge-order paragraph names these pull requests under "Also changed by", but it does not say that their ids collide with this one's. One sentence there would warn whoever merges second.

## C02 — §0.32's `ω_f` is the dualising module §2.20 already constructs, and neither section says so

§2.20 already constructs this module and does not mention §0.32:
- §2.20 (line 6228) constructs a relative dualising complex for every flat, locally finitely presented `f`.
- For Noetherian `Y` it defines `relativeDualizingModule f d hd hCM = H^{−d}(f^! O_Y)` (line 6285). A finite, flat, finitely presented `f` has `d = 0` and artinian fibres.
- For finite `f` the right adjoint is `RHom(f_*O_X, −)` (Stacks, Lemma 48.11.4 (0AX2)). Since `f_*O_X` is finite locally free, `f^!O_Y` is `Hom(f_*O_X, O_Y)` in degree 0: exactly the `ω_f` of *finiteFlatDualizing*.
- §2.20's own Check (line 6325) computes the example that §0.32's third Check computes: `Spec k[x, y]/(x, y)²`, `Hom_k(A, k)`, two generators.

So a reader meets two constructions of one module with no comparison. The first two isomorphisms of *finiteFlatDualizing* are also the finite case of `sheafified_grothendieck_duality` (line 6308) when `Y` is Noetherian.

Repair: one sentence in §0.32, outside its *Needs:* line, for example: "For `Y` Noetherian, `ω_f` is §2.20's `relativeDualizingModule` in relative dimension 0, and the first two isomorphisms are the finite case of `sheafified_grothendieck_duality`; this section states them over any base and without the derived category."

## C03 — §2.29(b) assumes `dim X ≤ 1`, which neither its statement nor its route uses

Take an injection `A → B` of coherent modules on `X` proper over `k` whose cokernel has finite support. Then `χ(B) − χ(A) = h⁰(B/A)` in every dimension: the cokernel lives on finitely many closed points, so it has no higher cohomology. For example, on `ℙ²` the ideal sheaf of a point gives `χ(O) − χ(I_p) = 1 − 0 = 1 = h⁰(k(p))`.

The hypothesis narrows a supplier statement to the consumer's case. Would drop "with `dim X ≤ 1`" from (b) (line 7006). (c) keeps the hypothesis where it is needed: there it is what makes the support of the cokernel finite.

## C04 — "The four statements above" in *etaleGodement_pointSystem* follows five statements, and the fifth is not defined for a general point system

The sentence is at line 6921. Read literally, the four bullets just above it are:
- acyclicity;
- cohomology;
- local triviality of 1-cocycles;
- strict functoriality.

Functoriality has no meaning for an arbitrary `P′`, because `f ∘ q` need not lie in `P′`. Example: take one geometric point over the separable closure of each residue field, and `f : Spec k(t^{1/3}) → Spec k` with `k = 𝔽₃(t)^sep`. Then `f ∘ q` has the field `k(t^{1/3})^sep ≠ k`.

Would write "The first four statements (resolution, acyclicity, cohomology and local triviality of 1-cocycles) hold for `G′ = ∏_{p ∈ P′}`."

## N01 — `## Downstream consumers` (line 10380) does not name RankGapsOnThickCrosses, which uses all seven new sections

For example: "RankGapsOnThickCrosses uses §§0.32–0.34 and 2.26–2.29: direct images, Frobenius on thickenings, Godement cochains on the étale site and Euler characteristics on thickenings."

## N02 — `GL_I(O_X)` in *etaleGodement_groups* (line 6914) is notation defined nowhere in this README

It is RankGapsOnThickCrosses' index-set notation. Either `GL_n(O_X)` or "the general linear group on a finite index set `I`" would read without the consumer.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §0.32 *pushforward_fibre* | `Spec B → Spec A` at `𝔭`; `Spec ℤ[t] → Spec ℤ`, `M = O`, `y = (2)` | `M ⊗_A κ(𝔭)` on both sides; `𝔽₂[t] = Γ(Spec 𝔽₂[t], O)` | holds | none |
| §0.32 *affineProjectionFormula* | Check 1 (`G = ℤ/2`); Check 2 (`j : 𝔸² ∖ 0 → 𝔸²`, `G = O/(x)`); `G = 0` | `𝔽₂[t] = 𝔽₂[t]`; `k[y] → k[y, y⁻¹]`, not onto; `0 = 0` | holds for affine `f`; affineness needed | none |
| route of the projection formula | `V = Spec A`, `f⁻¹V = Spec B` | `G(V) ⊗_A M ≅ (B ⊗_A G(V)) ⊗_B M`, `g ⊗ m ↦ (1 ⊗ g) ⊗ m` | holds | none |
| §0.32 *rank_pushforward* | `t ↦ t^p`, `m = 2`; `Spec ℂ → Spec ℝ`, `m = 1`; `r = 0` (`X = ∅`) | `2p`; `2`; `0 = 0·m` | holds | none |
| §0.32 `ω_f` | `k[s,t]/(s,t)²`; `k[t]/(t²)`; `f = id` | `A^∨` needs 2 generators (`s·s* = 1*`), `≇ A`; `t*` generates, `≅ A`; `O_X` | holds | C02 |
| `(f_*M)^∨ ≅ f_*(M^∨ ⊗ ω_f)` | `A = k[s,t]/(s,t)²`, `M = O` | `A^∨ = f_*ω_f`; `f_*(O^∨) = A ≇ A^∨` | holds; naive rule fails | none |
| `ω_{g∘f} ≅ ω_f ⊗ f^*ω_g` | `k ⊂ k[u]/(u²) ⊂ k[t]/(t⁴)`, `u ↦ t²` | all three free of rank one (Gorenstein algebras); both sides `≅ O_X` | holds | none |
| coherence of `ω_f` | Noetherian `Y` | `f_*ω_f = Hom(f_*O_X, O_Y)` finite locally free, so `ω_f` of finite type, coherent | holds | none |
| §0.33 diagonal | `t ↦ t^p`; `Spec k ⊔ Spec k → Spec k` | ideal `(u − t)`, `(u − t)^{p−1} ≠ 0`, order `p`; diagonal is 2 of 4 points, not surjective | holds; universal injectivity needed | none |
| §0.33 finite type, local nilpotence | Stacks 29.10.2 (01S4), 29.22.12 (0818) | `Δ` surjective; `Δ` locally of finite presentation; a finitely generated ideal inside the nilradical is locally nilpotent | holds | none |
| §0.33 first consequence | `t ↦ t^p`, `M = O` | `f^*f_*O = k[t,u]/((u − t)^p) = pr₁* O_{X ×_Y X}`, rank `p` | holds | none |
| §0.33 sections | `j` against the equaliser of `j∘p` and `id`; `Spec k → Spec k[ε]` | `x = j(p(x))` iff `x` factors through `j`; ideal `(ε)`, `ε² = 0` | holds | none |
| §0.34(a) | local section `fs`; `ℙ¹`, `p = 2` | `(fs)^{⊗p^e} = f^{p^e} s^{⊗p^e}`, well defined; `F^*O(1) = O(2)` | holds | none |
| §0.34(b) | `𝔸¹`, `x = t`, `p = 2`, `e = 1`, `m = 1, 2` | `V(t²)`, `V(t⁴)` | holds | none |
| §0.34(c) | `𝔸¹` at `0`, `k` perfect; `k = 𝔽₂(s)` | `k[t]/(t^p)`, dimension `p`; dimension 4, basis `1, s, t, st` | holds | none |
| §0.34(d) | `e = 0`; `e = 1` | `𝔪 ↦ 𝔪`, not in `𝔪²`; `a ↦ a^p ∈ 𝔪^p ⊆ 𝔪²` | holds | none |
| §0.34(e) | surface and curve over perfect `k`; `𝔸¹` over `𝔽₂(s)` | `p^{2e}`, `p^e` (iterate by Tau Ceti `Scheme.Hom.finrank_comp`); rank 4, not 2 | holds; perfectness needed | none |
| §2.26 *integral_pushforward_exact* | Stacks 59.43.5 (04C2); `Spec k → 𝔸¹` | parts (1) and (4) as stated; `H^q(𝔸¹, i_*F) = H^q(Spec k, F)` | holds | none |
| §2.26 *integral_geometricLifts* | `Spec ℂ → Spec ℝ`; `k(t^{1/3})/k` with `Ω = k̄`; `Spec k ⊔ Spec k → Spec k` | 2 lifts (fibre `Spec ℂ × ℂ`); 1 lift; 2 lifts | holds | none |
| §2.26 *finite_pushforward_stalk* | Stacks 59.55.2 (03QP); `Spec ℂ → Spec ℝ`, `ℤ`; `k = 𝔽₃(t)^sep`, point `id` | `ℤ²`; with field `k` the empty sum `0` against stalk `ℤ`; with `k̄`, `ℤ` | holds for algebraically closed fields | none |
| §2.26 *integral_pushforward_offImage* | `{0} → 𝔸¹`; `X = ∅` | restriction to `𝔸¹ ∖ 0` final; `f_*F` final | holds | none |
| §2.26 *integral_universallyInjective_pushforward* | Stacks 59.47.1 (04FZ); `Spec k ⊔ Spec k → Spec k`, `ℤ` | counit iso, essential image as stated; counit `ℤ² → ℤ`, not iso | holds | none |
| §2.27 resolution and cohomology | `Spec k`, `k` separably closed, `{id}`, `ℤ` | differentials `0, id, 0, …`; `H⁰ = ℤ`, `H¹ = 0`, `H² = ℤ/ℤ = 0` | holds | none |
| §2.27 *etaleGodement_acyclic* | étale `U → X`, `Ω` separably closed | `U ×_X Spec Ω = ⊔ Spec Ω`; `Γ(U, p_*A) = ∏_{lifts} A`; products of exact complexes exact | holds | none |
| §2.27 *etaleGodement_groups* | stalk at `p` | counit gives an extra codegeneracy; contractible, so cocycles are coboundaries stalkwise, then on an étale neighbourhood | holds | none |
| §2.27 *etaleGodement_functorial* | `q ∈ P(Y)` | `f ∘ q ∈ P(X)` (same universe, algebraically closed); `(g∘f)∘q = g∘(f∘q)` | holds | none |
| §2.27 *etaleGodement_pointSystem* | `P″ ⊆ P′`; one point per residue field with `f : Spec k(t^{1/3}) → Spec k` | projection respects units and multiplications, so identity on `H^q`; `f ∘ q ∉ P′` | holds for the first four | C04 |
| §2.27 *etaleGodement_structureSheaf* | Stacks 59.33.1 (04HX); `X = Spec ℂ` | `Γ(X, p_*A) = A` (one lift of `p`); `C⁰ = ∏_p ℂ` | holds | none |
| §2.27 Checks 1, 3, 4 | equaliser; skyscraper at a missed closed point; `k = 𝔽₃(t)^sep` | `Γ(X, O_X)`; `G′(i_*ℤ) = 0`; unit `−1 ≠ 1` (characteristic 3) pulls back to `1` | true | none |
| §2.28 *thickDivisor_filtration* | `ℙ²`, a line, `n = 2`; `a = 0`; `b = 0` | `1 + 0 = 1 = 1 − χ(O(−2))`; sign error gives `3`; trivial sequences | holds | none |
| §2.28 *eulerChar_nilpotentIdeal* | `k[ε]/(ε²)`; `k[t]/(t³)`; `I = 0` | `2 = 1 + 1`; `3 = 1 + 1 + 1`; `χ(M) = χ(M)` | holds | none |
| §2.29(a) | `ℙ¹`, `O(−2) → O`; `e = 0` | `H¹(O(−2)) = k → H¹(O) = 0`, onto; finite discrete space, `H⁰` exact | holds | none |
| §2.29(b) | `ℙ¹`, `O(−2) ⊂ O`; `ℙ²`, `I_p ⊂ O` | `1 − (−1) = 2 = h⁰`; `1 − 0 = 1 = h⁰(k(p))` | holds, also in dimension 2 | C03 |
| §2.29(c) | `O(−2) → O`; `O → O(1)`; `r = 0`; `O ⊕ k(p) → O` on `ℙ¹` | `1 ≥ 0`; `1 ≤ 2`, `χ`: `1 ≤ 2`; `0 ≤ h^e(A)`; `h⁰ = 2 > 1` (not a vector bundle) | holds; vector-bundle hypothesis needed | none |
| placement and ids | Layers 0 and 2 at the merge base | last units §0.31 and §2.25, then Examples; no earlier token `0.32`–`0.34` or `2.26`–`2.29` | correct | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.32 | SchemeAndStackFoundations §§0.2, 0.4 (own) | yes | yes: `relativeSpec_modulesEquiv`; `f_*` of a quasi-coherent module along a qcqs `f` is quasi-coherent | |
| §0.32 | Tau Ceti `tensorPushforwardHom`, `isIso_tensorPushforwardHom`, `pushforwardTensorPullbackIso` and eight more | yes, `Modules/Pullback/Basic.lean`, `VectorBundle/ProjectionFormula.lean`, `VectorBundle/Pushforward.lean` | yes; `M ⊗ f_*N → f_*(f^*M ⊗ N)`, as the text says | |
| §0.32 | Mathlib `Scheme.Hom.finrank`, `IsAffineHom` | yes, `Morphisms/FlatRank.lean` | yes | |
| §0.33 | SchemeAndStackFoundations §§0.23, 0.32 (own); Mathlib `universallyInjective_eq_diagonal` | yes, `Morphisms/UniversallyInjective.lean` | yes: `UniversallyInjective = diagonal Surjective` | |
| §0.34 | SchemeAndStackFoundations §§0.29, 0.32 (own) | yes | yes: iterated Frobenius, `a ↦ a^{p^r}` on sections, rank `p^n` of the relative Frobenius | iterate by Tau Ceti `Scheme.Hom.finrank_comp` |
| §2.26 | SchemeAndStackFoundations §§2.1, 2.2, 2.11 (own); Mathlib `pointSmallEtale`; Tau Ceti `TauCeti.IsStrictlyHenselianLocalRing` | yes | yes: `f_*`, Leray, the finite case | |
| §2.27 | SchemeAndStackFoundations §§0.12, 2.1, 2.5, 2.15, 2.26 (own) | yes | yes: strict henselization at a geometric point; Godement on spaces; sheaves on a separably closed field | |
| §2.27 | Mathlib `isConservative_pointSmallEtale`, `skyscraperSheafAdjunction`; Tau Ceti `NatTrans.resolution`, `quasiIso_toResolution_app`, `GeometricPoint.ofPoint` | yes | yes: a family meeting every point is conservative; fibre ⊣ skyscraper; iterated-cokernel resolution | |
| §2.28 | SchemeAndStackFoundations §§2.5, 2.6 (own); Tau Ceti `shortExact_mulSequence`, `eulerCharBelow_pullback_subschemeι_mul` | yes | yes: the sequence for all ideal sheaves; additivity with `J` Cartier | |
| §2.29 | SchemeAndStackFoundations §§2.5, 2.6 (own); Tau Ceti `Scheme.Modules.Cohomology` | yes, `Cohomology/Basic.lean` | yes: `noetherianSpace_vanishing` | |

- **Source locators.** Checked against the Stacks book: Definition 59.29.1 (03PO), Lemma 59.33.1 (04HX), Lemma 59.43.5 (04C2), Proposition 59.47.1 (04FZ) and Proposition 59.55.2 (03QP), pp. 4800–4848. Each supports its statement as written.
  - For the routes of §§0.32–0.33 and for C02 I also read Lemmas 29.10.2 (01S4), 29.22.12 (0818), 48.11.1 (0BUZ) and 48.11.4 (0AX2).
  - Every locator the change uses is already given here (04HX) or in RankGapsOnThickCrosses (03PO, 04C2, 03QP, 04FZ).
- **Library declarations.** Opened at the pins: 20 in Tau Ceti and 6 in Mathlib (those in the table above, with `Scheme.Hom.finrank_comp`). Names, namespaces and the directions of the maps match the text. Tau Ceti's `Sites/Etale/FiniteStrictSections.lean` proves only that the closed geometric stalk of a finite direct image preserves finite colimits; it does not give §2.26's stalk formula.
- **Duplication.** I searched main and the open heads by object: integral and finite étale direct images, Stacks 04C2/03QP/04FZ, étale Godement cochains, the affine projection formula, finite-flat dualizing modules, the diagonal of a universally injective morphism, `F^*L ≅ L^{p^e}`, and divisor filtrations. Results:
  - No other roadmap states these.
  - Inside this README, §2.20 overlaps §0.32's `ω_f` (C02).
- **Record.** From merge base to head: 334 insertions, 0 deletions; no layer or item removed or retitled; §2.11's `finite_pushforward_exact` is untouched, and §2.26 extends it to integral morphisms.
- **Automatic checks.** All passed; I reran two:
  - dependency check: `depcheck: 70 roadmaps, 266 edges, 0 problem(s)`;
  - section check: `sections: 0 finding(s) against 784cd2cc8ac9 (CYCLE, UNRESOLVED and HELD block)`.

  `TauCetiRoadmap/SchemeAndStackFoundations/Suggested.lean` elaborates with exit 0 and 66 `sorry` warnings, nothing else; the change adds no declaration. The added lines contain no hidden character, link, HTML comment, gap wording, process word or TeX, and nothing changes outside the four folders the pull request names.
- **Seeded sample and earlier review.** None of the 15 sampled targets lies in or is affected by the change. §2.1 is cited by §§2.26–2.27, and I read it for the table above. The previous review on the board was of #7673's change, not of this head. It had no findings, and its C01, the colliding §2.26, is repeated here in C01.
- Downstream use: RankGapsOnThickCrosses §2.1, cochain rings `C^i(X) = Γ(X, G^{i+1}(O_X))`, 6 clauses:
  - Godement functor over algebraically closed points → §2.27 *etaleGodement*;
  - `C⁰ = ∏ O^sh` → *etaleGodement_structureSheaf*;
  - strict functoriality → *etaleGodement_functorial*;
  - the equaliser is `Γ(X, O_X)` → *etaleGodement_resolution* with §2.27's first Check;
  - units compute `H^q(X, 𝔾_m)` → *etaleGodement_cohomology*;
  - local triviality of `GL_I`-cocycles → *etaleGodement_groups*.
- Downstream use: RankGapsOnThickCrosses §3.2, radicial trade, 4 clauses:
  - `P = S ×_Y X` finite, flat, universally injective → base change;
  - the section `j` is a surjective closed immersion with nilpotent ideal → §0.33, second consequence (locally nilpotent; nilpotent because `P` is finite over the proper `S`);
  - `q^*f_*A` as a direct image from `P` → Tau Ceti `isIso_pushforwardBaseChange_app_of_isAffineHom`, cited in §0.32;
  - `χ_P(N) = Σ_k χ_S(j^*N ⊗ I^k/I^{k+1})` → §2.28 *eulerChar_nilpotentIdeal* (`P` proper over `k`).
- Downstream use: RankGapsOnThickCrosses §§1.4, 2.5, 2.8 and 7.2, 7 clauses:
  - `F^*L ≅ L^{p^e}`, `𝔪 ↦ 𝔪^{[p^e]}`, rank `p^{2e}` → §0.34(a), (d), (e);
  - `rank f_*A = r·rank A` → §0.32 *rank_pushforward*;
  - projection formula → *affineProjectionFormula*;
  - one lift with the same field → §2.26 *integral_geometricLifts*;
  - stalks at the lifts → *finite_pushforward_stalk*;
  - `χ` under subframes on an integral curve → §2.29(c), last clause;
  - top cohomology under subframes on the surface → §2.29(c), `e = 2`.
- Filed text: none found.

Overlap check:
- Read:
  - on main: PurityForFlatCohomology, StackPointsAndResidualGerbes, FunctorOfPoints, EtaleCohomologyFoundations, ModularCurves, StableReduction, AdicCoefficientsAndComparisonsPartII;
  - open, at their heads: TannakaDualityForStacks, QuasicoherentSheavesOnPrestacks, TwistedBundlesAndHermitianPencils.
- The list by results was empty.
- Shared: the affine projection formula. TannakaDualityForStacks §0.1 states it for algebraic stacks, and QuasicoherentSheavesOnPrestacks §4.2 states it for prestacks in the derived setting. Both consume this roadmap, which is the earlier owner of the scheme case (§0.32).
- EtaleCohomologyFoundations uses separably closed geometric points. §2.26 scopes its algebraically closed convention to itself, and its third Check gives the reason.
- Nothing else is shared. Only the ids collide (C01).

Source independence: 9 passages compared, changed passages only:
- the statements of §0.33;
- §2.26's exactness, stalk and universally-injective bullets;
- §2.27's point set and structure-sheaf bullet;
- the routes of §§0.32 and 2.27;
- §2.27's opening, against Tau Ceti's functorial-resolution and geometric-point docstrings.

They were compared with 3 sources: Stacks chapters 29, 48 and 59, and those two Tau Ceti docstrings. The longest shared run is 6 words, forced by the mathematics ("fully faithful and its essential image"). Largest share of the change's locators: Stacks, 5 of 5. The arrangement was not compared, since no layer is added, removed or reordered.

Research link: these sections are the scheme and étale foundations on which RankGapsOnThickCrosses builds its Godement-cochain model of twisted bundles and its Euler-characteristic comparisons on thickenings. Through a proposed continuation, that roadmap serves Tate's conjecture for divisors on surfaces over finite fields and the finiteness of Sha over function fields. This rests on the consumer's README and this README's Summary.

Scope: mainstream mathematics — seven standard sections of scheme theory and étale cohomology; Stacks tags 03PO, 04HX, 04C2, 04FZ, 03QP, 01S4, 0818 read in the Stacks book, which credits EGA I (Springer Grundlehren 166, 1971), SGA 4 (Springer LNM 269/270/305) and Godement (Hermann 1973), venues read from its bibliography; CBirkbeck authors none.

## Filed text

Filed text: none found.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
