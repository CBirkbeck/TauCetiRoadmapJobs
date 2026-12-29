# Review of LocallyCompactAbelianGroups (pull request #10125 at 79af058)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 86 changed lines since `95d44bd`. Accepted: the narrowed citations supply the same mathematical inputs, including unrestricted LCA biduality and the Fourier normalization; no findings, small corrections or format notes remain. The supplier statements, affected routes, fingerprints, previous correction and Lean signatures were checked, and the automatic checks pass. The unavailable textbook comparisons remain a limitation for human reviewers.

## Verified sound

The preceding report contained no blocking findings. Its C01 is repaired: README §0.4, lines 353–357, now says “*In Tau Ceti:* `TauCeti.HasNoSmallSubgroups` (the predicate)” and names the five implementations it requested. The declarations and their hypotheses agree at the pin, including `NormSMulClass ℤ E` for the normed additive result. The earlier boundary repair remains in the scope paragraph: “beyond the commutative case of §2.5”; `Suggested.lean` line 218 still uses `continuous_subtypeVal`.

The headline families checked against the unchanged Lean file are annihilator duality and character extension (§§1.2–1.6), structure and splitting (§§0.7, 2.2–2.6), elementary approximation (§2.7), connectedness and torsion (§3.1), and Weil, dual measures and Poisson summation (§§4.1–4.5). Biduality itself is the supplier's theorem. The module docstring distinguishes the additional prose targets from the headline signatures; this change adds or removes no signature.

| Statement | Instances tried | Left side computed | Right side computed | Result; change |
|---|---|---|---|---|
| Conventions and §1.1: evaluation, point separation | `G=C₃`, `ζ=exp(2πi/3)` | `ev(j)(χ_k)=ζ^(jk)`; `χ₁(1)=ζ≠1` | Three distinct bidual characters; `ev` is bijective | Agrees; citation only |
| §1.1: naturality | `f:C₃→C₃`, `f(j)=2j` | `f̂̂(ev(j))(χ_k)=ζ^(2jk)` | `ev(f(j))(χ_k)=ζ^(2jk)` | Equal; citation only |
| Hausdorff convention | Indiscrete additive `ℝ` | Every continuous circle character is `1` | Bidual is trivial, not `ℝ` | Hausdorff restriction retained |
| Fourier convention and supplier contract | `C₃`, counting measure, `f=δ₁` | `f̂(k)=ζ^k` | `(1/3)Σₖζ^(k(1−j))=δ₁(j)` | Conjugation correct; citation only |
| §0.1: strictness and properness | Identity `ℝ_d→ℝ`; projection `ℝ²→ℝ` | First not strict; second strict with kernel `ℝ` | Neither proper; second kernel noncompact | Context unchanged |
| §0.2: compact generation | `ℤ`; discrete `ℚ` | `{1}` generates `ℤ`; finite rational sets generate cyclic subgroups | `ℤ` compactly generated; `ℚ` not | Context unchanged |
| §0.4: repaired implementation references | `ℝ`; `ℤ₂` | `(-1,1)` contains no nonzero real subgroup; `2ⁿℤ₂` are nontrivial | NSS true; NSS false | Previous C01 repaired |
| §0.5: closed subgroups of vector groups | `ℤ×ℝ≤ℝ²`; zero-dimensional space | Basis coordinates: one integer, one unrestricted; empty basis | Subgroup `ℤ×ℝ`, quotient `𝕋`; trivial subgroup and quotient | Context unchanged |
| §0.7: discrete free cocompact subgroup | `ℝ×𝕋`; trivial group | `N=ℤ×{1}`, rank `1`; `N=1`, rank `0` | Quotients `𝕋²`; `1`, both compact | Headline unchanged |
| §1.2: both bi-annihilators | `2ℤ≤ℤ`; dense `ℚ≤ℝ` | Annihilators `{±1}`; `{1}` | Coannihilators `2ℤ`; `ℝ` | Closure essential; inputs preserved |
| §1.3: quotient duality | `ℝ/ℤ`; `ℝ/ℚ` | Characters indexed by `2πℤ`; only trivial character | Annihilators `2πℤ`; `{1}` | Context unchanged |
| §1.4: character extension | `H={0,2}≤C₄`, `χ(2)=−1` | Extensions take values `i` or `−i` at `1` | Restriction has two-element fibres, kernel `{χ₀,χ₂}` | Biduality input preserved |
| §§1.5–1.6: dual exactness | `2ℤ→ℤ→C₂` | Kernel of quotient is `2ℤ` | Dual maps `C₂→𝕋→𝕋`, last map `z↦z²`, kernel `{±1}` | Strict exactness preserved |
| §1.8: countability dictionary | Uncountable discrete `ℝ_d` | Metrizable: yes; σ-compact: no | Dual compact: yes; metrizable: no | Biduality input preserved |
| §2.1: compact NSS groups | `𝕋×C₂`; `ℤ₂` | NSS yes; no | Duals `ℤ×C₂` finitely generated; `ℤ[1/2]/ℤ` not | Inputs preserved |
| §2.2: structure and rank | `ℝ×𝕋`; `ℤ²×C₂` | `(a,b,K)=(1,0,𝕋)`; `(0,2,C₂)` | Cocompact free ranks `1`; `2`, equal to `a+b` | Biduality route preserved |
| §2.3: injectivity and projectivity | `2ℤ→ℝ`, `2n↦n`; projection `ℝ²→ℝ` | Extension `x↦x/2`; lift `t↦(t,0)` | Restriction gives `n`; projection of lift gives `t` | Naturality input preserved |
| §2.3: proper splitting | Projection `ℝ×𝕋→ℝ`; projection `ℝ²→ℝ` | Kernels `𝕋`; `ℝ` | First proper and compact elements `𝕋`; second not proper | Hypotheses retained |
| §2.4: vector factor | `ℝ×ℚ₂`; `ℝ_d` | `a=1`, residual `ℚ₂`; `a=0`, residual `ℝ_d` | Compact open subgroups `ℤ₂`; `{0}` | Headline unchanged |
| §2.5: NSS versus compactly generated dual | `ℝ×ℤ`; `ℚ₂` | NSS yes; no | Dual `ℝ×𝕋` compactly generated; `ℚ₂` not | Biduality input preserved |
| §2.6: elementary duality | `ℝ×𝕋²×ℤ³×C₂` | Invariants `(m,n,k,F)=(1,2,3,C₂)` | Dual invariants `(1,3,2,C₂)` | Inputs preserved |
| §2.7: elementary approximation | `Γ=ℤ₂`, neighbourhood `2ʳℤ₂` | Choose `N=2ʳℤ₂`; intersection over `r` is `{0}` | `Γ/N=C_(2ʳ)`, elementary; inverse limit `ℤ₂` | Headline unchanged |
| §3.1: connectedness and compact elements | `𝕋`; `ℤ₂` | Connected: yes; no | Duals `ℤ` torsion-free; Prüfer 2-group torsion | Headline unchanged |
| §3.2: torsion and powers | `C₆`, powers `n=0,2` | Torsion annihilators `{0}`; `{0,2,4}` in character indices | Power ranges `{0}`; `{0,2,4}` | Context unchanged |
| §3.3: compact monothetic groups | `𝕋`; `C₂×C₂` | Irrational rotation dense; cyclic subgroups have order at most `2` | Dual `ℤ` embeds in `𝕋`; `C₂²` cannot embed in `𝕋` | Context unchanged |
| §4.1: Weil compatibility | `C₆`, subgroup `{0,3}`, counting measures, `f=1` | Integral over `C₆` is `6` | Fibre integral `2` on three cosets: `3·2=6` | Headline unchanged |
| §4.2: dual Haar uniqueness and scaling | `C₃`, `μ=c·count`, `f=δ₀`, `c>0` | `f̂=c`; dual mass per point `1/(3c)` | `Σ₃ c²/(3c)=c=∫|f|²dμ` | Normalization preserved |
| §4.2: dual of the dual | `C₃`, `μ=c·count` | Dual point mass `1/(3c)` | Second dual point mass `1/(3/(3c))=c` | Route preserved |
| §4.2: Plancherel on `L¹∩L²` | `C₃`, `f=(1,i,0)`, counting measure | `Σ|f|²=2` | `Σ|f̂|²=6`; dual integral `6/3=2` | Full integrable domain supplied |
| §4.3: subgroup Poisson formula | `C₆`, `H={0,3}`, `f=δ₁` | Fibre integral `1` on coset `1+H`, else `0` | `(1/3)Σₖ₌₀²exp(2πik(1−x)/3)` has identical values | Quotient inversion supplied |
| §4.4: compatibility of dual measures | Same `C₆,H`, counting measures | Dual point masses: `Ĝ:1/6`, `H^⊥:1/3`, `Ĥ:1/2` | Weil product mass `(1/3)(1/2)=1/6` | Inversion input preserved |
| §4.5: covolume factor | `ℤ`, `H=2ℤ`, `f=δ₁` | Sum on odd cosets `1`, even cosets `0` | `(1/2)(1−(−1)^x)` gives `1`, `0` | Headline unchanged |

Every external supplier citation in the twelve changed numbered sections resolves on `main`. The following rows include the unchanged BanachAlgebras citations on their needs lines. Supplier file locations are `TauCetiRoadmap/VonNeumannAlgebras/README.md`, lines 3815 and 3895, and `TauCetiRoadmap/BanachAlgebras/README.md`, lines 1664 and 1707.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | VonNeumannAlgebras V11.DoubleDualEmbedding | yes | yes: closed evaluation embedding | Arbitrary Hausdorff LCA group |
| 1.1 | VonNeumannAlgebras §11.12 | yes | yes: biduality and naturality | No countability assumption |
| 1.1 | BanachAlgebras A7.StandardDuals | yes | yes: duals of `ℝ`, `ℤ`, `𝕋` | Formula `γ_y(x)=exp(ixy)` |
| 1.2 | VonNeumannAlgebras V11.DoubleDualEmbedding | yes | yes: point separation | Applies to Hausdorff quotient by closure |
| 1.2 | VonNeumannAlgebras §11.12 | yes | yes: biduality | Supplies the second annihilator identity |
| 1.4 | VonNeumannAlgebras §11.12 | yes | yes: biduality and naturality | Applies to `Ĝ/H^⊥` |
| 1.8 | VonNeumannAlgebras §11.12 | yes | yes: topological biduality | No metrizability imposed |
| 2.1 | VonNeumannAlgebras V11.DoubleDualEmbedding | yes | yes: point separation | Compact case included |
| 2.1 | VonNeumannAlgebras §11.12 | yes | yes: biduality | Identifies the dual of the discrete dual |
| 2.2 | VonNeumannAlgebras §11.12 | yes | yes: biduality without LCA structure theory | Its needs do not use this roadmap |
| 2.3 | VonNeumannAlgebras §11.12 | yes | yes: biduality and naturality | Dualizing a lift produces the required extension |
| 2.5 | VonNeumannAlgebras §11.12 | yes | yes: biduality | General LCA scope retained |
| 2.6 | VonNeumannAlgebras §11.12 | yes | yes: biduality | Dualizing classification and quotient maps |
| 4.2 | VonNeumannAlgebras §11.12 | yes | yes: inversion, Plancherel, dual Haar and rescaling | `L¹∩L²` transform extends to the stated unitary |
| 4.2 | BanachAlgebras A7.CharactersAndUniqueness | yes | yes: positive-character transform and uniqueness | Finite regular measures; no countability restriction |
| 4.2 | BanachAlgebras A7.StandardDuals | yes | yes: standard dual identifications | Compatible sign and `2π` convention |
| 4.3 | VonNeumannAlgebras §11.12 | yes | yes: inversion for integrable function and transform | Applied on `G/H`, with its quotient measure |
| 4.4 | VonNeumannAlgebras §11.12 | yes | yes: Fourier inversion | Continuous integrable case follows from a.e. equality and full support |

- Source locators checked: Jakobsen, arXiv v2, §3, printed p. 8 (lines 350–392), supports §4.2's normalization and the `L¹∩L²` extension; Bruhat §9, printed pp. 60–61 (lines 766–795), supports the downstream research link. The seeded targets with changed needs are §§1.2, 1.4, 1.8, 2.1, 2.2, 2.3, 2.5 and 4.2; their supplier inputs were checked directly. The remaining seven sampled targets are unchanged context, with computations above; their external locators were not recertified.
- Library declarations opened: `PontryaginDual`, its compact/discrete instances and `map` (`Mathlib/Topology/Algebra/PontryaginDual.lean`, lines 40, 70, 92, 111); `TauCeti.PontryaginDual.continuous_coe_eval_const` and `eventually_forall_norm_coe_eval_sub_le` (`TauCeti/Analysis/Fourier/Pontryagin/DualEval.lean`, lines 32, 39); the six §0.4 declarations (`TauCeti/Topology/Algebra/Group/NoSmallSubgroups.lean`, lines 71, 144, 151, 164, 246; `TauCeti/Geometry/Lie/NoSmallSubgroups.lean`, line 116).
- Cross-roadmap inputs: 18 citations on the changed sections' needs lines resolved, to four supplier targets on main; supplier conventions and proof routes impose no additional hypothesis or reverse edge.
- Automatic checks: all passed, including the targeted build and supplier-gap check. Independent reruns: `depcheck: 169 roadmaps, 1171 edges, 0 problem(s)`; `sections: 0 finding(s) against 95d44bdaa37f (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: lake env lean on Suggested.lean passed with 63 sorry warnings only; the unchanged file with `#check @name` appended for all 75 actual declarations elaborated with 63 `sorry` warnings and no errors. All nine binder leads concern definitions whose bodies need none of the omitted assumptions; the theorems retain the required LCA and Borel hypotheses. No Lean declaration changed, so no new padding was introduced.
- Record and fingerprints: all five layers and all numbered items retain their ids, statements and order; no Lean declaration changes. The merge-branch README equals the merge-base README. All 44 recorded transitions are editorial: a supplier result is located more precisely, and none is lost or strengthened. `metadata.toml` has `core = true`; no outside changes besides the permitted fingerprint record.
- Pull-request text: “The mathematical targets and their proof inputs are unchanged” agrees with the diff and supplier contents. The title and first paragraph identify the existing roadmap's citation revision; no supplier, section or target is added or dropped. The parallel revision in #6810 retains the older broad citations; comparison shows no competing change to these targets and the heads merge cleanly.
- Filed text: none found.

Downstream use: character extension, four clauses: closed subgroup of an LCA group → §1.4; quotient dual → §1.3; biduality and naturality → VonNeumannAlgebras §11.12; open restriction map → `isOpenQuotientMap_map_subtype` in `Suggested.lean`.

Downstream use: principal structure theorem, four clauses: compact generation → §0.2; discrete free cocompact subgroup → §0.7; splitting after dualizing → §§0.6, 1.3–1.4; compact factor and isomorphism → §2.2 and `exists_continuousMulEquiv_real_int_compact`.

Downstream use: subgroup Poisson summation, five clauses: compatible quotient measure → §4.1; quotient dual equals annihilator → §1.3; normalized dual measure → §4.2; integrable inversion on the quotient → VonNeumannAlgebras §11.12; a.e. and continuous pointwise conclusions → §4.3 and the two `poisson_summation` signatures.

Overlap check: read GlobalFields (main, #6810, #9539), OperatorAlgebraDynamics (main, #6810), AmenableGroups (main, #6810, #8410), LocallyCompactGroupsAndGleasonYamabe (main), and HeisenbergImprimitivity (main). GlobalFields consumes this roadmap's annihilators and dual measures; OperatorAlgebraDynamics consumes VonNeumannAlgebras' biduality and Plancherel; AmenableGroups owns amenability, with no shared new target; LocallyCompactGroupsAndGleasonYamabe leaves the commutative NSS classification here; HeisenbergImprimitivity owns the Schwartz–Bruhat lattice specialization. No ownership changes or duplicate targets are introduced.

Source independence: changed passages only. Seven prose passages (overview, Hausdorff convention, evaluation, Fourier convention, dual measure convention, §4.2 and supplier contract) compared with one literature source, Jakobsen §3, and two supplying READMEs; no borrowed expression beyond standard mathematical language and formulas found. Hewitt–Ross has the largest share, 23 of 80 grouped literature-locator occurrences before References (22 volume I, one volume II). Its text is uncertified. Arrangement was not rechecked: no layer was added, removed or reordered.

Research link: the README's downstream-consumer paragraph connects elementary approximation to Bruhat's Schwartz–Bruhat functions and distributions on LCA groups. Bruhat (1961), §9, pp. 60–61, constructs them from compact kernels inside open compactly generated subgroups; Jakobsen (2016), §3, uses the same dual Haar and Plancherel framework for the Feichtinger algebra.

Scope: mainstream mathematics — the change adds no section, target or source. The headline targets are stated in Hewitt–Ross (Springer, 1979 and 1970), Weil (Acta Math. 111, 1964) and Bruhat (Bull. Soc. Math. France 89, 1961, verified on Numdam). The textbook venues are as the README gives them.

## Not verifiable

- Hewitt–Ross I §§9, 23–25, II §31; Deitmar–Echterhoff §§3.6, 4.2; Weil 1964 §§2–4 and Weil 1974 VII §3 remain settled as uncertified; their text was not available for comparison.
- The unchanged Rudin, Morris, Armacost and Moskowitz locators were not recertified; no readable copy is among the supplied source texts. The present citation edits were verified against their named roadmap suppliers on main.

## Source issues

- none

## For the human reviewers

- Hewitt–Ross supplies the largest share of literature locators. Its text and contents were unavailable (hewitt-ross1979; hewitt-ross1970), so wording was not compared against it; this citation-only revision does not change the arrangement.
