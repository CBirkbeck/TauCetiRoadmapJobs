# Review of AdelicUnitaryGroupsAndAlgebraicModularForms (pull request #7292 at 3559791)
Folder: `TauCetiRoadmap/ShortGRH/AdelicUnitaryGroupsAndAlgebraicModularForms/`
**Verdict:** accepted

**Summary.** Accepted: the smoothness requirement and the nonzero qualification repair the previous finding, and the revised proof routes introduce no blocking problem. The three previous small corrections and one format note are also repaired; there are no new small corrections or format notes, and no question remains for human reviewers beyond final approval.

## Previous findings

- R01 — repaired: §6.1, lines 1429–1432, takes the character space inside the smooth carrier, restricts the stabiliser assertion to nonzero vectors, and gives the zero space for non-open kernel.
- C01 — repaired: §6.1, lines 1423–1433, explicitly names algebraic modular forms of weight `(κ, e)`, forms of level `(K, χ)`, and forms of level `K`.
- C02 — repaired: §§1.1 and 6.3 restore the formal-proof labels, separate them from the proposed routes, and identify `[ShortProof]` in §1.1.
- C03 — repaired: §1.1, lines 172–180, restricts the supplied quotient formula to matching modular characters and retains fundamental-domain unfolding for general discrete subgroups.
- N01 — repaired: §1.4, lines 478–480, no longer lists `DoubleCoset.multiplicity_def`; the route still uses `HeckeCosetModule.mul` and the supplied action on invariants.

## Verified sound

| Statement | Instances tried | Values computed (both sides) | Result | Change |
|---|---|---|---|---|
| §1.1 (d), general discrete-subgroup route | Affine group, `Γ=⟨(2,0)⟩`, `dμ=da db/a²`, `f=1_[1,2)×[0,1)` | `Δ(2,0)=2`; group integral `1/2`; unfolded integral on `[1,2)×ℝ` also `1/2` | General unfolding retained; invariant-quotient shortcut excluded | none |
| §1.1 (f), supplied periodic-mean route | `B=ℝ`, `B₀=2ℤ`, `F=1_[0,2)` | Periodisation `G=1`; mean `1`; `vol⁻¹∫F=2⁻¹·2=1` | Normalisations agree | none |
| §1.1 (g), cutoff comparison; §8.1 | `G=S₃`, `H=C₂`, counting measures, `β=1/2`, quotient function `1` | Orbit integral `2·1/2=1`; quotient integral `3`; ambient weighted integral `6·1/2=3` | Same quotient measure | none |
| §1.4, retained finite-coset action; §8.4 | `K=1`, permutations `a=(01)`, `b=(12)` acting on `e₀` | `π(a)π(b)e₀=e₁=π(ab)e₀`; reverse product gives `e₂` | Composition direction remains fixed without the removed citation | none |
| §6.1, directed union and ordinary levels | Trivial weight, constant form `1`; any compact open `H` | `R_h1=1`; stabiliser `G_f`; union contains `1`; covariance gives `1=1` | Same smooth carrier as the base | none |
| §6.1, nonzero character vector | Abstract finite test `K=C₂`, `χ(u)=−1`, `φ(k)=χ(k)` | `R_uφ=−φ`; `Stab(φ)∩K={1}=ker χ`; zero vector instead has stabiliser `K` | Nonzero qualification necessary and now present | none |
| §6.1, non-open kernel | `K=∏ℕ C₂`, ultrafilter character; smooth vectors | Finite-support elements map to `1`; every basic identity neighbourhood contains an element mapping to `−1`; smooth character space `0` | No compact open subgroup is asserted for the zero vector | none |
| §6.3 (a), evaluation condition | One class, stabiliser `C₂`, `W=ℂ`, `χ(u)=−1` | Sign coefficient: `−v=−v`, dimension `1`; trivial coefficient: `v=−v`, dimension `0` | Twisted stabiliser condition has the correct sign | none |
| §6.3 (b), finite-dimensional restriction | Two class factors, coefficients of dimension `1`, stabiliser actions trivial and sign | Invariants have dimensions `1,0`; level dimension `1≤2`; imposing further covariance cannot increase it | Restriction to one compact open subgroup suffices | none |
| §6.3 (d), inverse-coset adjoint route | Translation `T` on `ℂ[C₃]`, standard inner product | `T*=T⁻¹`; `TT*=T*T=I`; eigenvalues `1,ω,ω²`, inverse eigenvalues their conjugates | Adjoint convention agrees | none |
| §§6.2 (a), 6.4 (a), dependent uses of §6.1 | `E=ℚ(i)`, rank `1`, trivial weight, constant form `1` | At a maximal-level class: stabiliser `μ₄`, pairing weight `1/4`; highest-vector transform `1`, inverse `1·∫_U(1)1=1` | Smooth carrier preserves pairing and comparison | none |
| §8.6 (a), dependent coefficient change | Scalar covariance test `ρ(h)=3`, `ρ(u)=2`, `F(h)=F(hu)=6` | `f(h)=6/3=2`; `f(hu)=6/6=1=ρ(u)⁻¹f(h)` | Inverse-action convention preserved | none |
| IntegralRepresentationsOfGeneralLinearGroups §2.3, clarified supplier route | `E=ℚ(i)`, `γ=i`, rank-one weight `e=1`, `ξ=3+4i` | Embeddings give `±i`; both unitary since `conj(±i)(±i)=1`; squared norms before and after are `25` | CM embeddings preserve the required unitary identity | none |

Rows for untouched, unaffected statements stand as in the previous review of `c2639da`.

All supplier citations below were opened at main, except the sibling IntegralRepresentationsOfGeneralLinearGroups, opened at this pull request's head.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | AnalyticNumberTheoryPartII §5.3k | yes | yes: Weil integration with matching modular characters; Borel and integrable functions | General discrete-subgroup unfolding separately uses fundamental domains |
| 1.1 | AdelicAlgebraicGroups §2.3 | yes | yes: Borel fundamental domains and finite covolume implies unimodularity | Countability follows from discreteness and second countability |
| 1.4 | AutomorphicFormsOnReductiveGroups §0.6 | yes | yes: mixed-level finite-coset operators and composition | `Γ₁=1` gives the coset module |
| 1.4 | SmoothRepresentationsOfLocalGroups §SR.1.2 | yes | yes: convolution and right action by inverse double cosets | Haar normalisation `vol(K)=1` retained |
| 6.1 | AutomorphicFormsOnReductiveGroups §§7.4–7.5 | yes | yes: rational covariance, restriction, finite stabilisers, dual coefficient in automorphic realisation | Definite unitary group satisfies compactness and central-discreteness assumptions |
| 6.1 | IntegralRepresentationsOfGeneralLinearGroups §1.1 | yes | yes: coefficient module, weight representation and evaluation vector | Read in the chosen frame |
| 6.1 | IntegralRepresentationsOfGeneralLinearGroups §2.1 | yes | yes: integral Gram matrix and positive definite form | Same minor-product coordinates |
| 6.1 | IntegralRepresentationsOfGeneralLinearGroups §§2.3–2.4 | yes | yes: conjugate-unitary invariance and highest coefficient of a unit vector | Sibling clarification preserves these inputs |
| 6.1 | GaloisRepresentationsOfUnitaryEigenforms §1.1 | yes | yes: Hecke eigenforms and sphericity off a finite set | Its weight convention explicitly requires open right stabiliser |
| 6.3 | AutomorphicFormsOnReductiveGroups §7.5 | yes | yes: finite direct sum of stabiliser invariants | Choose a compact open subgroup of the open kernel |
| 6.3 | DiscreteSeriesCoefficientsAndAutomorphicMetrics §7.5a | yes | yes: inverse-double-coset adjoints | Additional route for the unchanged pairing |
| 6.3 | DiscreteSeriesCoefficientsAndAutomorphicMetrics §7.5c | yes | yes: dimension equals class number times coefficient dimension for trivial stabilisers | `mass` equals class number in this case |
| 6.3 | WeilRepresentationsOnBanachSpacesOfData §9.2 (a), (b) | yes | yes: adjoints, commutation and joint eigenvectors | The split places outside `S∪S̄` are conjugation-stable |

- Changed material: four sections; all five previous remarks checked. The seeded sample's affected uses in §§6.2, 6.4, 8.1 and 8.6 retain the same objects and hypotheses; no sampled external-source locator changed.
- Library declarations opened: `MeasureTheory.IsFundamentalDomain.lintegral_eq_tsum''` and `integral_eq_tsum''` (`Mathlib/MeasureTheory/Group/FundamentalDomain.lean`, lines 238, 382); `HeckeCosetModule.mul` (`TauCeti/NumberTheory/HeckeRing/Multiplication.lean`, line 95); `NumberField.IsCMField.complexEmbedding_complexConj` (`Mathlib/NumberTheory/NumberField/CMField.lean`, line 153).
- Record and fingerprints: all eight layer ids and subjects retained; four editorial entries compared with `a47988c`; no changed hypothesis or conclusion. The smooth carrier is the same open-stabiliser carrier as the base.
- Automatic checks: all worker checks passed, including the targeted module build; no real failure found. Independent dependency check: `depcheck: 54 roadmaps, 193 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Independent section check: `sections: 0 finding(s) against ead597911165 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: the original `Suggested.lean` and a separate `#check @name` probe for its three actual declarations both passed with only the expected `sorry` warning; all field, number-field and CM binders remain. No Lean statement changed.
- Pull request text: title and description match this revision, including the nonzero qualification and modular-character restriction; no undeclared outside-folder change. The sibling's CM-embedding clarification was checked only as an input here; its separate review remains its own.
- Core status: the family metadata has `topic = "math.NT"` and `core = true`; the nested folder correctly has no separate metadata.

Overlap check: read the main scopes of HermitianFormsAndLattices, ThetaLiftsForDefiniteUnitaryGroups, WeilRepresentationsOnBanachSpacesOfData, SiegelWeilAndRallisFormulasOnUnitaryGroups, ThetaLiftChainsAndTheSeesawIdentity and GaloisRepresentationsOfUnitaryEigenforms. The shared algebraic-form carrier and finite-stabiliser decomposition belong to AutomorphicFormsOnReductiveGroups §§7.4–7.5; its §0.6 owns the general Hecke action. These changes cite those owners. The object search and overlap inventory disclose no new conflicting ownership or dropped citation from this repair.

Source independence: changed passages only; five passages compared with three cited supplier texts (AnalyticNumberTheoryPartII, AutomorphicFormsOnReductiveGroups, DiscreteSeriesCoefficientsAndAutomorphicMetrics), plus the sibling clarification against the pinned CM-field identity; no copied prose found. Largest source remains `[ShortProof]` (45 explicit file-citation blocks; citation inventory unchanged). Arrangement not compared again: no layer was added, removed or reordered. Original external-source proofs were not reopened.

Research link: Layer 6 is Gross's algebraic modular forms (Gross 1999) on definite unitary groups over a CM field, and Layer 7 a comparison of traces for unitary groups (Labesse 2011; Harris and Labesse 2004); they supply the forms and Hecke eigenforms used by the argument of `[ShortProof]`. Rests on the README's overview and references.

Scope: mainstream mathematics — the change adds no section, target or source, so the check passes without more; the changed passages rest on Gross, Israel J. Math. 113 (1999) and Shimura (1971), venues as the README's references give them, not reopened here.

## Not verifiable

- Gross (1999), Shimura (1971), ch. 3, and `[ShortProof]`: original texts not reopened; no external-source locator changed, and this round checks the repairs against the named suppliers and pinned libraries.

Automatic checks set aside as false positives: signature extraction treated “structure on these carriers” in the module docstring as a declaration named `on`; the actual file and the three-declaration signature probe elaborate.

## Source issues

- none

## For the human reviewers

- none
