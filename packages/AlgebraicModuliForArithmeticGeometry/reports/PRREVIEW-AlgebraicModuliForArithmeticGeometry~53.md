# Review of AlgebraicModuliForArithmeticGeometry (pull request #6706 at bc395f8)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 132 changed lines since `2eed295`. I checked the three new sections (§§7.10.6, 8.4, 9.12), the new definition of nefness in §9.10, the five rewritten *Needs:* lines and the new `Suggested.lean` docstring against their sources, the suppliers on main and the pinned libraries. The statements and Checks are correct as written. Two proof routes are not, and those are the two blocking findings:
- §7.10.6's route names two ingredients, Oort's dévissage and nonflat descent, that nothing in Tau Ceti provides;
- §8.4's route asserts openness of versality without an input, and the only obstruction theory it points to needs flatness of f, which the statement drops.

There are also two small corrections and one format note, none blocking. Nothing is left for a human to decide.

## R01 (P2) — The proof route of §7.10.6 rests on two inputs that no section provides, and its *Needs:* line omits them

An implementer of §7.10.6 gets a correct statement but no plan they can follow. The route paragraph (line 9477) only says that the source gives no proof and "names the two main ingredients, Oort's dévissage along nilpotent thickenings and descent of invertible sheaves along the nonflat surjection g". The *Needs:* line (line 9479) lists only §7.6.1 and Mathlib `AlgebraicGeometry.Scheme.IsQuasiAffine`.

Neither ingredient is a target of this README. No unit treats nilpotent dévissage of Picard sheaves, or descent of invertible sheaves along a non-flat surjection; the only "nonflat" units are §2.1a and `hilbertDegreeOneAndNonFlatBase`. No roadmap on main or in an open pull request states either ingredient (I searched for Oort, nonflat descent and relative representability). Kleiman, p. 35, confirms that the proof is Raynaud's (SGA 6, Exposé XII, Theorem 1.1) and names the same two ingredients.

The smallest repair has three parts:
- State the two ingredients as targets with their hypotheses, inside §7.10.6 or as units just before it. Give each a locator in Raynaud's exposé, which Kleiman cites as [Ra71], and add the exposé to the References.
- Write the route through them, and through whatever Hom/Isom representability it uses. §7.3's `coherentModuleHom` and `coherentModuleIsom` are the natural carriers.
- List all of these in the *Needs:* line.

## R02 (P2) — The route of §8.4 gives no input for openness of versality, and the obstruction theory it relies on needs the flatness of f that the statement drops

The statement of §8.4 explicitly allows non-flat f (line 9872), and for such f the route (line 9876) does not reach it. Of the hypotheses of `artin_space_criterion`, the hardest is disposed of by the bare clause "versality is open". §7.1 offers two ways to get openness, and the route sets up the hypotheses of neither:
- `openness_of_versality` needs a module-valued obstruction theory together with the product conditions;
- `openness_of_versality_strongEffective` needs strong formal effectiveness.

The obstruction theory the route alludes to ("obstructions come from flat quotients") is Stacks Remark 99.7.9 (tag 0CZU), and it assumes that the module, here O_X, is flat over B. So do the other Stacks routes through obstructions:
- the sketch of Quot via Artin's axioms, Remark 99.8.5 (tag 0CZW);
- the openness lemma for Coh, Lemma 99.5.11.

For the general case Stacks gets openness differently. The last step of Theorem 99.6.1 (tag 09DS) uses strong formal effectiveness (Artin's Axioms, Lemma 98.20.3, through Flatness on Spaces, Theorem 12.8). Proposition 99.9.4 is then deduced from that theorem through Proposition 99.8.4. So the stated result is true and sourced; it is the plan that stops at non-flat f.

Would one of these do?
- Cite `openness_of_versality_strongEffective`, and add as a target here the strong formal effectiveness of T-flat quotients of O_X with proper support, with its Stacks locator.
- Deduce §8.4 from algebraicity of `Coh_{X/B}`, as Stacks does: Hilb, as the Quot of O_X, is representable over Coh by open subspaces of `coherentModuleHom`. Algebraicity of Coh would then be stated here; `cohStackFiniteTypeModel` is already its reduction step.
- Keep the obstruction route for flat f only, and say how the general case is reached.

In each case, name the §7.1 openness target in the route and in the *Needs:* line.

## C01 — The description does not mention that the change also edits existing text of this roadmap

For this roadmap, the description lists only the three new sections. The change also does two other things:
- It adds to §9.10 (line 10105) a definition of nefness for invertible sheaves and ℚ-divisors, identified with Tau Ceti's `LineBundleClass.IsNef`.
- It rewrites five *Needs:* lines. In §5.1, `affineKernelRigidification`'s line now reads "groupoids and their stabilizers". In §9.10, the lines of the log Frobenius quasi-isomorphisms, `algebraicAdjointVanishing`, `algebraicMultiplierIdeal` and `uniformAdjointVeryAmpleness` move the projection formula from SchemeAndStackFoundations §2.6 to §2.18 and cite §5.3 for the degree on curves.

One clause under the roadmap's bullet would cover it: "also defines nefness in §9.10 and corrects five *Needs:* lines in §§5.1 and 9.10".

## C02 — §§9.12 and 8.4 use inputs that their *Needs:* lines do not list

The route of §9.12 (lines 10245–10254) uses two inputs that neither its *Needs:* line (line 10261) nor the Layer 9 Dependencies sentence added for it (line 10297) lists:
- the projection formula (SchemeAndStackFoundations §2.18), to identify global sections on Y with those of the statement;
- bigness (§1.6 `bigLineBundle`), for the claim that f*(A − ℓD) ⊗ N^{ℓ−p} is nef and big.

In §8.4, the reduction "étale-locally on B" uses Artin's bootstrap (SchemeAndStackFoundations §1.14a), which line 9878 omits. Adding these three items is the repair.

## N01 — The README names a Tau Ceti commit hash, which goes stale at the next pin bump

§9.10 (line 10105) and the Tau Ceti supplier contract (line 10476) name commit `f98bd9c` "that `lake-manifest.json` pins". Naming the declaration and its file is enough, since every contract is read at the pin.

## Questions for the author

- §9.12 is stated for a smooth complex projective X, which is Ein–Lazarsfeld's setting. Its route uses only §9.10's algebraic vanishing and multiplier ideals, and those hold over any characteristic-zero field (with X geometrically integral). Is the restriction to ℂ intended? I did not raise it as a remark because the cited source states the result over ℂ only, so the wider statement would rest on the route alone.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §7.10.6 relative representability | g = id; g : Spec k → P¹ (not surjective); ν : P¹ → nodal, cuspidal cubic | id: fibre is T itself; point: fibre over 0 is ℤ_k, not quasi-compact; ν: fibres G_m-, G_a-torsors, affine of finite type | statement and both Checks hold (Kleiman Thm 4.18.5, p. 35) | R01 (route only) |
| §7.10.6 field corollary | S = Spec k; T = P′ with universal point | nonempty open of a point is the point; fibre product = Pic_{X/k}; P′ locally finite type, so an admissible locally Noetherian test scheme | holds | none |
| §8.4 algebraicity of Hilb_{X/B} | X = B; X = Spec k over B = Spec k[ε] (non-flat f) | Hilb_{B/B} = B ⊔ B (open-closed subsets of T); Hilb_{Spec k/k[ε]} = Spec k[ε] ⊔ Spec k (Hilb⁰ ⊔ Hilb¹) | holds without flatness (Stacks 0D01) | R02 (route only) |
| §8.4 tangent space Hom(I_C, O_C) | point of P¹; line in P²; integral C with C² < 0; C = Spec k over k[ε] | dims 1 = dim P¹, 2 = dim P²∨, H⁰(O_C(C)) = 0 by negative degree; non-flat case Hom(0, k) = 0 = actual tangent | holds (0CZV applied over Spec K) | none |
| §9.12, k = 1, ℙ¹, J = O, s = x, y, ℓ = 2 | deg A = a ∈ {2, 3, 4} | a ≥ 3: degree a−2 forms = x·h₁ + y·h₂; a = 2: 1 ≠ x·h₁ + y·h₂, h_i ∈ H⁰(O(−1)) = 0; A − 2D trivial, not big | holds; bigness needed | none |
| §9.12 induction k−1 → k | bound; ℙ¹, m = 2, k = 2 | ℓ−1 ≥ min(m+k−2, n+k−1); (A−D)−(ℓ−1)D = A−ℓD; ℓ ≥ 3: a = 4 works, a = 3 fails (h of degree −1) | holds; bound sharp here; matches EL Prop 1.2(ii) | none |
| §9.12 Koszul terms | degree p term | Λ^pP ⊗ Q ⊗ f*(K_X+A) = O(K_Y) ⊗ f*(A−ℓD) ⊗ N^{ℓ−p}, using O(−F) = N ⊗ f*L⁻¹ | matches; H^{p−1} vanishing for 2 ≤ p ≤ min(m, n+1) | C02 (Needs) |
| §9.12 reduced-point Check | blow-up of a point in an n-fold | K_{Y/X} = (n−1)E; I_ℓ = m^{ℓ+1−n} (ℓ ≥ n), O (ℓ ≤ n−1); ℓ = n+k−1 gives I_Z^k and I_{n−1} = O | holds (ELS proof of Thm 2.2) | none |
| §9.12 m = 1 Check | ℙ¹, J = I_P, k = ℓ = 1, deg A = j+2 | I_1 = J, I_0 = O; degree-j forms vanishing at P = s·(degree j−1); j = 0 gives 0 = s·0 | holds | none |
| §9.10 nefness definition | O(n) on ℙ¹; A = ½P on ℙ¹ | χ(O(n)) − χ(O) = n, nef iff n ≥ 0; 2A = P, O(P) nef, so A nef | agrees with Tau Ceti `IsNef` (Euler degree) | N01 |
| Changed *Needs:* lines (§5.1, §9.10) | SchemeAndStackFoundations on main | §1.14 "Groupoids … and stabilizers"; §2.18 lists `projectionFormula`, §2.6 does not; §5.3 has `c1_degree_curve` | now accurate | none |
| `Suggested.lean` docstring | pins | Mathlib `AlgebraicCycle X R`; Tau Ceti `WeilDivisor`, `CartierDivisor`, `LineBundleClass.IsNef`; no multiplier ideal or big divisor at either pin | true | none |
| R02: openness routes in the source | Stacks 0CZU, 0CZW, Lemma 99.5.11, Thm 99.6.1 | first three assume flatness over the base; general case uses strong effectiveness | route gap for non-flat f | R02 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §5.1 `affineKernelRigidification` | SchemeAndStackFoundations §§1.1, 1.14, 1.15, 1.18, 1.21 | yes (main) | yes | §1.14 title is "Groupoids in algebraic spaces and stabilizers" |
| §8.4 | SchemeAndStackFoundations §0.9 | yes (main) | yes | limits and Noetherian approximation |
| §8.4 | SchemeAndStackFoundations §§1.9–1.11 | yes (main) | yes | separation, small étale site, quasi-coherent modules |
| §8.4 | EnhancedDerivedSheaves §E1.9 *spaceProperSupport_coherent* | yes (main) | yes | Noetherian target, coherent module with proper support; used over Spec K |
| §9.10 `logDeRhamComplex` | CrystallineCohomology §CR.5:log-algebra.4 (*Divisorial log structures*), §CR.5.1 (*Logarithmic differentials*, *Log de Rham complexes*) | yes (main) | yes | M_D on regular Noetherian X with SNC D, étale-local fs chart ℕ^s; Ω^q_log = ∧^q Ω¹_log, d(dlog m) = 0; line unchanged by the diff |
| §9.10 `logDeRhamComplex.compactBoundaryTensor` | CrystallineCohomology §CR.5:log-algebra.4 (boundary chart), §CR.5.1 (*Logarithmic differentials*) | yes (main) | yes | chart ℕ^s → O_X from the local equations; *Needs:* line unchanged by the diff |
| §9.10 `logFrobeniusSplitting` | CrystallineCohomology §CR.5.1 (*Logarithmic Cartier isomorphism*) | yes (main) | yes | fine log smooth of Cartier type in characteristic p, C⁻¹ an isomorphism in every degree; covers a smooth SNC pair over perfect k; *Needs:* line unchanged |
| §9.10 `logHodgeDegeneration` | StableReduction Layer 2 (§2.1 *Coherent cohomology in families*) | yes (main) | yes, for the coherent modules | cohomology and base change, Grauert and semicontinuity for proper morphisms over locally Noetherian bases; *Needs:* line unchanged by the diff |
| §9.10 log Frobenius splitting | SchemeAndStackFoundations §0.29, §2.18 | yes (main) | yes | §2.18 `projectionFormula` |
| §9.10 `algebraicAdjointVanishing` | SchemeAndStackFoundations §§2.2, 2.6, 2.20, 5.3 | yes (main) | yes | §5.3 `c1_degree_curve` |
| §9.10 `algebraicMultiplierIdeal` | SchemeAndStackFoundations §§2.6, 2.18, 2.20 | yes (main) | yes | |
| §9.10 `uniformAdjointVeryAmpleness` | SchemeAndStackFoundations §§2.6, 5.3, 5.8 | yes (main) | yes | |
| §9.10 nefness paragraph | SchemeAndStackFoundations §5.3 | yes (main) | yes | degree on proper curves is χ(L) − χ(O_C) |
| Downstream consumers | AlgebraicModuliForArithmeticGeometryPartII §§2.1, 2.5, 4.7 | yes (this head) | yes | they cite §7.10.6 and §8.4 |

- Source locators checked against the text:
  - kleiman_picard Theorem 4.18.5, p. 35, lines 1672–1678, plus the standing locally Noetherian convention, line 749;
  - stacks_quot Proposition 99.9.4 (0D01), line 1177, and Remark 99.7.10 (0CZV), line 969;
  - for R02, stacks_quot Remark 99.7.9, Remark 99.8.5, Lemma 99.5.11 and Theorem 99.6.1, lines 942, 1095, 621, 721–763;
  - ein_lazarsfeld_nullstellensatz Propositions 1.1(ii) and 1.2(ii) with proofs, lines 382–494;
  - els_symbolic_powers, proof of Theorem 2.2, lines 281–300.
- Library declarations opened at the pins:
  - Mathlib `AlgebraicGeometry.Scheme.IsQuasiAffine` (AlgebraicGeometry/QuasiAffine.lean) and `AlgebraicGeometry.AlgebraicCycle` (AlgebraicCycle/Basic.lean);
  - Tau Ceti `TauCeti.koszulComplex` and `TauCeti.koszulComplex.smul_homology_eq_zero` (RingTheory/KoszulComplex/Basic.lean);
  - Tau Ceti `LineBundleClass.IsNef` (IntersectionNumber/Nef/Basic.lean), `LineBundleClass.intersectionNumber` (IntersectionNumber/Basic.lean) and `InvertibleSheaf.eulerDegree` (LineBundle/Degree.lean).
- Cross-roadmap citations resolved: 15 SchemeAndStackFoundations sections, EnhancedDerivedSheaves §E1.9, CrystallineCohomology §§CR.5:log-algebra.4 and CR.5.1, and StableReduction §2.1 on main; 3 Part II sections at this head. Internal citations resolved: §§2.1, 7.1, 7.3, 7.6.1, 7.8, 8.1, 9.4, 9.10.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with only five `sorry` warnings. The change touches only the module docstring, so no declaration or binder changed.
- Dependency check output: `depcheck: 37 roadmaps, 146 edges, 0 problem(s)`.
- Record: compared with the merge base, no heading, layer or item is removed or retitled.
- Overlap: #4856 adds §§7.10.4–7.10.5 to this README, and §7.10.6 leaves those ids free. The two heads conflict textually; the description's merge-order block says that whichever merges second is rebased onto the first. This folder is identical to its copy in #3027.
- Seeded sample: no sampled target lies in changed or affected text. §4.22 is cited by the changed *Needs:* line of §5.1, but that change does not concern it.

Downstream use: §9.12 division theorem, 7 clauses:
- smooth projective X: the standing hypotheses of §9.10;
- multiplier ideals I_ℓ: §9.10 `algebraicMultiplierIdeal`;
- principalization: §9.4;
- nef and big: the §9.10 nefness paragraph and §1.6 `bigLineBundle`;
- vanishing: `algebraicAdjointVanishing`;
- Koszul exactness: Tau Ceti `TauCeti.koszulComplex.smul_homology_eq_zero`;
- projection formula: SchemeAndStackFoundations §2.18, not listed in the Needs line (C02).

Overlap check: I read SchemeAndStackFoundations, FunctorOfPoints, FunctionFieldArithmeticPartII and ResolutionOfSingularitiesCharacteristicZero, plus ComplexComparisonPartII C7.6 (Skoda's analytic division on pseudoconvex domains, a different object).
- SchemeAndStackFoundations §4.14 owns projective Hilbert and Quot schemes. The algebraic-space Hilbert space of §8.4 and the relative representability of §7.10.6 are owned here under "Hilbert functors" and "Picard sheafification".
- The global division theorem of §9.12 is owned here. The open MultiplierIdealsOfPairsAndPointSeparation cites it as a consumer.

Source independence: changed passages only. I compared 10 passages with 4 sources (kleiman_picard, stacks_quot, ein_lazarsfeld_nullstellensatz, els_symbolic_powers) and with the pinned Tau Ceti `IsNef` docstring. No wording is shared beyond forced formulas; the longest run is 9 words, the conclusion of Stacks Proposition 99.9.4. The changed passages carry 7 locators, and the largest share is 2 each for ein_lazarsfeld_nullstellensatz and stacks_quot. No layer is added, removed or reordered, so the arrangement was not compared.

Research link: §9.12 is the global division theorem of Ein–Lazarsfeld (1999), behind their geometric effective Nullstellensatz. §7.10.6 is Grothendieck–Raynaud relative representability, which underlies the existence of Picard schemes (Kleiman 2005, Theorem 4.18.5). Layer 9's uniform very ampleness is the input Charles (2016) uses for boundedness of K-trivial varieties (README §9.11; the sources read).

## Not verifiable

- Lazarsfeld 2004, *Positivity in Algebraic Geometry II*, §9.6, cited in §9.12: the manifest records it as uncertified (paywalled), so I did not read it. §9.12 was checked against Ein–Lazarsfeld 1999 instead.

Automatic checks set aside as false positives: my own run of the checks counted the other roadmap folders that this pull request changes as changes outside this folder. They are this pull request's own folders, each with its own review.

## Source issues

- **Misprint** in stacks_quot at Remark 99.7.9 (tag 0CZU), Quot and Hilbert Spaces p. 21: the source writes the article "an" before "first order thickening"; it should be "a"; affects nothing.
- **Misprint** in stacks_quot at Remark 99.7.10 (tag 0CZV), Quot and Hilbert Spaces p. 22: the source spells "quotients" without its "u"; it should read "quotients"; affects nothing.

## For the human reviewers

- none
