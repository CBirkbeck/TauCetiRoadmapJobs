# Review of MappingClassGroupsAndCanonicalRepresentations (pull request #4811 at 5759a5c)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 346 changed lines since `5255483`. Both findings of the previous review are repaired (the Legendre Check of §5.12 and the citation of ShimuraData §3.19 for the closedness of Hodge loci), and so are its two small corrections: André's theorem now has its own locator, and the two supplier gaps the README carried on `main` are replaced by citations of ComplexComparisonPartII §C6.7 and GlobalShtukasAndFunctionFieldLanglands §§6.1, 6.2, 6.6, with a new route for step 3 of §5.10 through local factors. That route, every changed locator and every supplier citation of the changed sections were checked and no finding remains. There are one small correction and one format note, neither blocking; nothing is left for a human to decide.

## C01 — Step 3 of §5.10 takes a global character with prescribed tame restriction from a section that states the dictionary, not the extension

In step 3 of §5.10 (lines 1607–1611): "every character of tame inertia that occurs in either sheaf at a boundary point is the restriction of a finite-order idele-class character `χ` (§AL.3.10.4)". The sentence is true, but AutomorphicLFunctionsAndLocalFactors §AL.3.10.4 states the correspondence between finite-order characters of `C_K/U_D` and rank-one lisse sheaves with their local factors; it does not state that a character of `O_v^×` trivial on `1 + 𝔪_v` extends to a finite-order idele-class character. An implementer looking there for the extension finds none.

The step is short: `O_v^×` injects into the degree-zero idele classes `C_K⁰`, which is profinite; a finite-order character of the closed subgroup `O_v^×` extends to a continuous character of `C_K⁰`, of finite order by compactness, and then to `C_K ≅ C_K⁰ × ℤ`; the extension of constants is what makes the tame character factor through `κ(v)^×` (its order must divide `q_v − 1`). One clause saying so ("it extends from `O_v^×` because the degree-zero idele class group is profinite") would close it.

## N01 — The Layer 4 Dependencies do not name ComplexComparisonPartII §C6.7

The `*Needs:*` line of §4.5 (lines 1009–1010) now cites §§C6.1 and C6.7; the Dependencies paragraph of Layer 4 still lists "ComplexComparisonPartII §§C6.1, C6.3". It could add C6.7, as the Layer 5 and Layer 6 paragraphs do.

## Questions for the author

- §5.10, steps 4–5 (carried from the earlier rounds, text unchanged): which input carries `G`-cohomological rigidity of the companions from the special fibre to the complex fibre? The surjection of §IG.1.5 preserves images, hence Zariski closures and non-conjugacy; membership of `S(G, h)` also needs `H¹(X, j_{!*} ad) = 0` on the generic side, which Klevdal–Patrikis (§6.2) obtain by specializing that cohomology group. What stopped me: I did not search every supplier for a statement of that specialization for a tame lisse sheaf along a relative strict normal crossings boundary.

## Previous findings

- R01 (previous) — repaired. The Check of §5.12 (lines 1729–1735) now reads "it is the subgroup of index two in `Γ(2)` of matrices with diagonal entries `≡ 1 mod 4`, which does not contain `−1`", with the two generators and the reason `Γ(2)` itself is excluded. Recomputed: see the table.
- R02 (previous) — repaired. §5.12 now says "by the closedness of Hodge loci (ShimuraData §3.19, applied to the weight-zero Tate twists of the tensor constructions of `V`)"; §3.19 is in the `*Needs:*` line (line 1724), the Layer 5 Dependencies (line 1763) and the ShimuraData contract (line 3504).
- C01 (previous) — repaired. "André, §5, Theorem 1, p. 10 … Corollary 1, p. 11" with a References entry; both locators read in the text (printed pages 10 and 11).
- C02 (previous) — repaired. No `gap:` token and no "must provide" contract remains in the README. `gap:local-system-direct-images` is replaced by ComplexComparisonPartII §C6.7, a section this pull request adds at the end of Layer C6; `gap:curve-companions` by GlobalShtukasAndFunctionFieldLanglands §6.2 (on `main`) for §5.9a, and for step 3 of §5.10 by a route through §§6.1, 6.6 there, ArithmeticGaloisRepresentations §5.13 and AutomorphicLFunctionsAndLocalFactors §§AL.3.10.3, AL.3.10.4, AL.3.10.13.
- N01 (previous) — repaired: the four stray source keys are gone ("Landesman–Litt 2022, §2.3, p. 13"; "Definition 3.3.1, p. 20"; "Landesman–Litt 2022, §6.4.10"; "Schnell, §9, p. 11"; "by their §4.4").
- N02 (previous) — repaired: "InverseGaloisAndArithmeticFundamentalGroups §§IG.1.3 and IG.1.5".
- The earlier question on §5.10 is carried above. The earlier question on the sign in Farb–Margalit, Proposition 6.3 (§0.3), concerns untouched text and stays open.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.5 | ComplexComparisonPartII §§C6.1, C6.7 | yes, at this head: "C6.1 Local-coefficient and constructible topological cohomology", "C6.7 Direct images of local systems along fibre bundles" | yes | C6.7: `A` equal to `ℂ` or finite-dimensional commutative over `ℂ`, `f` a smooth fibre bundle, `V` finite free; `R^q f_* V` locally constant with fibre cohomology as stalk; properness not assumed, so it covers `π°` |
| §5.4 | ComplexComparisonPartII §§C5.2, C5.6, C6.7 | yes, at this head | yes | C6.7 for `R¹π°_* V`; C5.2, C5.6 as before |
| §§5.6, 5.7, 5.9, 6.3 | ComplexComparisonPartII §C6.7 | yes, at this head | yes | stalk as group cohomology for aspherical connected fibres; projection formula for `W` finite free, the case §5.7 uses (`R¹π°_*(U ⊗ π°^*W)`) |
| §5.4 | ShimuraData §§3.1–3.3; MixedHodgeModulesAndIrregularHodgeTheory §§3.1–3.3, 5.6; LefschetzPencilsAndVanishingCycles §1.5 | yes, on `main`: headings 3.1, 3.2, 3.3; 3.1, 3.2, 3.3, 5.6; 1.5 | yes | unchanged items of a changed line |
| §5.9 | SchemeAndStackFoundations §2.2 | yes, on `main`: "2.2 Leray and Čech spectral sequences" | yes | unchanged item of a changed line |
| §5.9a | GlobalShtukasAndFunctionFieldLanglands §6.2 | yes, on `main`: "6.2 Compatible systems on curves" | yes | irreducible, finite-order determinant, rank `r ≥ 1`, smooth curve: one number field, roots pure of weight zero and units away from `p`, irreducible `λ`-adic companion for each `λ ∤ p` |
| §5.9a | AutomorphicLFunctionsAndLocalFactors §§AL.3.10.13–AL.3.10.14 | yes, on `main` | yes | rank-`r` correspondence at every level; lisse case |
| §5.9a | DeligneWeightsAndPurity §§5.5, 8.14, 8.19; InverseGaloisAndArithmeticFundamentalGroups §IG.1.3 | yes: headings 5.5, 8.14, 8.19; "IG.1.3 Specialization and base extension" | yes | unchanged items of a changed line |
| §5.10 | GlobalShtukasAndFunctionFieldLanglands §6.1 | yes, on `main`: "6.1 Constant twists and coefficient fields" | yes | constant twist to finite-order determinant; algebraic and `p`-plain when the eigenvalues are algebraic units away from `p`, which §5.9a gives |
| §5.10 | GlobalShtukasAndFunctionFieldLanglands §6.6 | yes, on `main`: "6.6 Semisimple companions on open curves" | yes | curve not assumed proper; companion of a semisimple sheaf is the sum of the companions of its constituents, multiplicities kept |
| §5.10 | ArithmeticGaloisRepresentations §5.13 | yes, at this head: "5.13 Function fields over finite fields", label *Recognition* | yes | equal Frobenius polynomials at closed points give isomorphic semisimplifications, `ℓ ≠ p` |
| §5.10 | AutomorphicLFunctionsAndLocalFactors §AL.3.10.3 | yes, on `main` | yes | Artin conductor `Sw + dim V − dim (ker N)^I`, the `ε` norm-twist law with that integer, strong multiplicity one over `𝔽_q(X)` |
| §5.10 | AutomorphicLFunctionsAndLocalFactors §AL.3.10.4 | yes, on `main` | yes for the dictionary and local factors | the extension from `O_v^×` is not stated there: C01 |
| §5.10 | AutomorphicLFunctionsAndLocalFactors §AL.3.10.13 | yes, on `main` | yes | local `L`/`ε` comparison at every place, ramified ones included, for the correspondence at every level |
| §5.10 | InverseGaloisAndArithmeticFundamentalGroups §§IG.1.3, IG.1.5 | yes, at this head: "IG.1.5 The tame specialization surjection" | yes | `sp^t` continuous and surjective; no injectivity claimed |
| §5.10 | DeligneWeightsAndPurity §§7.8, 8.14, 8.19; ComplexComparisonPartII §C6.3; ArithmeticGaloisRepresentations §1.11; LanglandsParameterStacks §2.2; ResolutionOfSingularitiesCharacteristicZero §6.2; SchemeAndStackFoundations Layer 0 | yes: each heading present at this head | yes | unchanged items of a changed line; §1.11 carries the label *Complete reducibility and closed tuples* |
| §5.12 | ShimuraData §§1.2, 1.3, 1.4, 3.3, 3.4 | yes, on `main` | yes | Mumford–Tate group, connectedness, reductivity for polarizable structures, positivity and orthogonal splitting, integral lattice |
| §5.12 | ShimuraData §3.19 | yes, on `main`: "3.19 Bounded-norm Hodge classes and orbit Hodge loci" | yes | weight-zero polarized integral variation on a smooth complex variety; `Z(u₀)` closed algebraic for rational `u₀`; countably many `u₀` give the countable union |
| §0.1 | FreeGroupsAndLimitGroups §§6.1–6.2; MordellLawrenceVenkatesh §§5.1, 5.4; AlgebraicTopology Layer 1 | yes: headings 6.1, 6.2; 5.1, 5.4; Layer 1 | yes | as in the earlier round; text of these items unchanged since |
| §0.2 | MordellLawrenceVenkatesh §§5.9, 5.16, 5.19; TeichmullerGeometry §§0.0d, 5.4; FreeGroupsAndLimitGroups §§4.7, 6.3; GeometricTopology §§1.7.2, 11.2.1 | yes: each heading present | yes | changed only in the Mathlib name it cites |
| §0.5 | GeometricTopology §1.7.2; MordellLawrenceVenkatesh §5.10 | yes | yes | Lickorish's theorem; change of coordinates |
| §§5.1–5.3, 5.8 | ComplexComparisonPartII §§C5.2, C5.6; ComplexKahlerGeometry K4–K5; Completed/HodgeStructures; ArithmeticGaloisRepresentations §1.11; LanglandsParameterStacks §2.2 | yes | yes | changes there are source locators only |
| §6.6, §7.2 | CharacterTheory Layer 2; AlgebraicTopology Layer 6; SchemeAndStackFoundations §4.15; ResolutionOfSingularitiesCharacteristicZero §6.2 | yes | yes | `StableCurves.Mbar` is the name §4.15 itself gives |
| §1.4 | LanglandsParameterStacks §2.2 | yes, on `main`: "2.2 Reductive quotients over fields and DVRs" | yes | finite generation, closed images, separation of invariant closed subsets and the unique closed orbit in every geometric fibre, for arbitrary affine schemes of finite type over a field, reducible and nonreduced allowed; covers `R_r(Γ)_χ` |
| §1.4 | ArithmeticGaloisRepresentations §1.11 | yes, at this head: label *Complete reducibility and closed tuples* in "1.11 Uniqueness of lattices and symplectic models" | yes | orbit of a finite tuple in `G(k)^m` closed exactly when the generated subgroup is `G`-completely reducible; for `GL(V)` that is semisimplicity; `k = ℂ` is algebraically closed |
| §1.4 | SchemeAndStackFoundations Layer 0 | yes, on `main`: "Layer 0: schemes and morphisms" | yes | affine schemes of finite type, closed subschemes and connected components only |
| §5.2 | ComplexComparisonPartII §C5.6 | yes, at this head: "C5.6 Regular singular connections and Deligne's Riemann–Hilbert theory" | yes | defines `CanonicalLogExtension` for a section `τ` of the exponential, with residue eigenvalues in `τ` and the strip representatives `residueStripRep`; §5.2 takes real parts in `[0, 1)` |
| §5.2 | ComplexKahlerGeometry K4–K5 | yes, on `main`: "Layer 4: holomorphic and Hermitian bundles (K4)", "Layer 5: compact Hermitian elliptic theory and Serre duality (K5)" | yes | holomorphic bundles, Hermitian metrics and degree on a compact curve; the item is unchanged in the changed section |
| §6.4 | InverseGaloisAndArithmeticFundamentalGroups §IG.5.4 | yes, at this head: label *Versal families with specified topological monodromy* in "IG.5.4 Admissible covers and versal families" | yes | `H` finite, `2g − 2 + n > 0`, `φ` surjective: dominant étale `M → M_{g,n}`, `H`-Galois cover of the punctured universal curve, fibre monodromy `φ`, section after further dominant étale base change |
| §6.4 | AlgebraicTopology Layer 6 | yes, on `main`: "Layer 6: cohomology, products, and manifold duality" | yes | Poincaré duality for a compact oriented manifold, used on the closed surface of genus `g′`; compact supports |
| §6.4 | ComplexComparisonPartII §C6.7 | yes, at this head: "C6.7 Direct images of local systems along fibre bundles" | yes | `R¹π°_*` of a finite free local system along a smooth fibre bundle is locally constant with fibre cohomology as stalk; projection formula for the constant `W_σ` |
| §§5.11, 9.6, 12.4, 12.6, 12.7 | no other roadmap | — | — | source locators and a library name only |

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §5.12 Check, Legendre monodromy | generators at `0`, `1`; their product; abelianization of `Γ(2)` | `[[1,2],[0,1]]·[[1,0],[−2,1]] = [[−3,2],[−2,1]]`, trace `−2`, diagonal `≡ 1 mod 4`; `−1` has diagonal `≡ 3`; `Γ(2)^ab = ℤ/2 × ℤ²`: 3 generators vs 2 | Check true as rewritten | none |
| §5.12: `H ⊲ M^der`, `H` semisimple, at Hodge-generic `s` | constant; Legendre; product with one constant factor; CM point `λ = −1` | `H = 1`; `H = SL₂ = M^der`; `SL₂ × 1 ⊲ SL₂ × SL₂`; `M^der = 1 ⊉ SL₂` so genericity needed | true; André §5 Thm 1 (printed p. 10), Cor. 1 (p. 11) read | none |
| §5.12: density of Hodge-generic points via ShimuraData §3.19 | `u₀ = 0`; norm `≤ 0`; norm `> 0` | `Z(0)` a component (not proper, excluded from the union); empty; image of components of a finite cover, closed | countable union of proper closed subsets; complement dense by Baire | none |
| §5.10 step 3: Swan conductor from `L`- and `ε`-factors | unramified line; tame character `≠ 1`; unipotent rank-2 block; Artin–Schreier break `m` | `a − (dim V − deg L⁻¹)`: `0 − 0 = 0`; `1 − 1 = 0`; `1 − 1 = 0`; `(m+1) − 1 = m` | `Sw = 0` exactly in the tame cases; agrees with the Checks of §AL.3.10.3 | none |
| §5.10 step 3: tame characters detected by twists | rank one, inertia character `χ` of order `n`; twist by `χ⁻¹` and by `ψ⁻¹`, `ψ ≠ χ` | invariants of dimension `1` (`L`-factor of degree 1) vs `0` (`L = 1`); pro-cyclic tame inertia: invariants `≠ 0` iff eigenvalue 1 | same characters on both sides, hence same index | none |
| §5.10 step 3: extension of constants | `χ` of order `n` on tame inertia at `v` | factors through `κ(v)^×` iff `n ∣ q_v − 1`; degree `d` with `n ∣ q_v^d − 1` exists as `p ∤ n` | true; global extension step is C01 | C01 |
| §5.10 step 3: constituents are companions | `L = L₁ ⊕ L₁`; `L = ℚ̄_ℓ ⊕ M`, Frobenius `−1` | §6.6 companion `L′₁ ⊕ L′₁`, rank kept; `(T − 1)(T − (−1)^d)` on both sides; §5.13 identifies it with the second semisimplification | true | none |
| §5.9a integrality on curves via §6.2 | finite-order rank one; constant sheaf with Frobenius `q` | roots of unity: units everywhere; `q` not a unit above `p` only, and determinant not of finite order, so outside the hypothesis | consistent with "integral over `ℤ[1/p]` with inverse" | none |
| §C6.7 as used in §§4.5–5.9 | `ℂ^× → pt`, rank one, monodromy `a`; `A = ℂ[x,y]/(x,y)²`, monodromy `1 + x`, `W = A/𝔪` | `ker(a−1)`, `coker(a−1)`: `ℂ, ℂ` for `a = 1`, `0, 0` otherwise; `f_*V = 𝔪` (dim 2), `𝔪 ⊗ W` dim 2 vs `f_*(V ⊗ W) = ℂ` dim 1 | freeness of `W` needed and assumed; §5.7 applies it to free `W` only | none |
| §5.7 Check with the projection formula | `g = 2`, `rk W = 1`; `g = 1` | image of rank `≤ 1 <` bound `2g − 2·1 = 2`; `rk W < 1` forces `W = 0` | true | none |
| §0.2 under its Mathlib name; §9.6 record line | declarations opened | `IsFreeGroup.commute_iff_exists_zpow` in `Mathlib/GroupTheory/FreeGroup/Center.lean`; `closure_nielsenGenerators_eq_top (n)`, `closure_invertAut_fin_one_eq_top` in `TauCeti/GroupTheory/FreeGroup/Nielsen/Theorem.lean` | present at the pins | none |

- Source locators checked against the text: 9 this round. And92 §5 Theorem 1 and Corollary 1 (And92 lines 397–436, printed pp. 10–11); KP20 Proposition 6.2(1), (4) and its proof (KP20 lines 682–725); LL24 Theorem 6.2.1 (line 1398); LL22 §2.3 (line 504) and §6.4.10 (line 1832). The locators whose extraction line numbers were dropped earlier in this change were read in the previous round. Of the seeded sample, §§5.2, 5.3 and 5.7 fall in changed text and were checked there; the other twelve lie in text the change does not touch.
- Library declarations opened at the pin: 3 (above).
- Cross-roadmap citations resolved: 58 section headings in 17 roadmaps, each at this head or on `main`; the new supplier GlobalShtukasAndFunctionFieldLanglands is on `main` and neither it nor AutomorphicLFunctionsAndLocalFactors cites this roadmap.
- Record: headings added: §5.12 and the contract subsection for GlobalShtukasAndFunctionFieldLanglands; none removed; 13 layers, none missing or retitled; no Lean declaration added, removed or restated.
- Dependency check: `depcheck: 30 roadmaps, 156 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: six `declaration uses sorry` warnings (lines 202, 219, 234, 250, 259, 272), nothing else; no `set_option`. The file is unchanged by the pull request, so the one-tactic probe and signature comparison of the earlier rounds stand.
- Automatic checks: all passed. Changes outside the pull request's own roadmap folders: none.
- Downstream use (the statement the change adds for its consumers): normality of `H` in `M^der`, 6 clauses: polarized integral variation → ShimuraData §3.4; Mumford–Tate group, connected reductive → ShimuraData §§1.2–1.4; Hodge-generic point and density → ShimuraData §3.19; monodromy closure `H` → §5.12; fixed part → §5.4; semisimplicity → §5.4 with ShimuraData §3.3.

Overlap check: read SurfaceGroupCharacterVarieties, MordellLawrenceVenkatesh, TeichmullerGeometry (main) and SurfaceBundlesAndMappingClassGroupsOfSpheres (open); nothing shared. Companions on curves are owned by GlobalShtukasAndFunctionFieldLanglands §§6.1–6.2, 6.6 and cited; direct images of local systems by ComplexComparisonPartII §C6.7 and cited; §5.12 is stated only here. The two other open pull requests that touch this pull request conflict only in other folders, and none of the ids added twice to a supplier is cited by this roadmap.

Source independence: changed passages only; 3 passages (§5.12 against And92 §5; step 3 of §5.10 against KP20, proof of Proposition 6.2, whose route through Deligne's theorem the README does not follow; the §5.9a integrality bullet against KP20 and the Drinfeld locators) compared with 2 sources, none shared beyond standard terms; largest share LL24, about 90 of about 210 locators; contents not compared, since no layer is added, removed or reordered.

Research link: the headline targets are the main theorems of Landesman–Litt, *Canonical representations of surface groups* (LL24); §5.10 is the integrality theorem of Esnault–Groechenig (2017) and Klevdal–Patrikis (2020); §5.12 is André's 1992 normality theorem, used by Lawrence–Sawin (2020). Rests on the README's references and on And92, KP20 as read.

## Not verifiable

- The pull request's description, in the copy read, breaks off in the sentence on this roadmap's two further gap declarations; that sentence was not compared with the head. The part that could be read (the §IG.1.5 citations, the locators, §5.12 in the list of closed gaps) agrees with it.
- Deligne, *Les constantes des équations fonctionnelles des fonctions L*, Théorème 9.8 (the statement Klevdal–Patrikis use where step 3 of §5.10 now argues through local factors): not opened; step 3 was checked on its own inputs instead.
- Magnus–Karrass–Solitar, Theorem 3.2, and Nielsen 1924 (§9.6): cited by locator only; the statement was compared with the pinned library.

## Source issues

- none

## For the human reviewers

- none
