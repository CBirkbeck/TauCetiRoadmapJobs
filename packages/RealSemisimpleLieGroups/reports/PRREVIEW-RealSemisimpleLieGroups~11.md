# Review of RealSemisimpleLieGroups (pull request #8513 at ee76a09)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 86 changed lines since `3842257`. The added Jordan decomposition, projection identities and asymptotic displacement formula survive the source and example checks, but the unique Jordan decomposition is missing from `Suggested.lean` even though its full statement elaborates at the pins. There are four small corrections and one format note, none blocking; the dependency and section checks and the existing Lean file pass. The most-cited background source remains uncertified; the changed passages were compared with accessible sources.

## R01 (P2) — The new Jordan decomposition theorem is statable at the pins but absent from the acceptance test

The acceptance test does not cover the principal theorem added in §2.6 of `TauCetiRoadmap/RealSemisimpleLieGroups/README.md`, lines 589–591: “every `g ∈ G` is in exactly one way a product”. `TauCetiRoadmap/RealSemisimpleLieGroups/Suggested.lean` has no corresponding target. This is an omission caused by the addition, rather than a defect inherited from `main`.

The following complete signature elaborates under the existing `Group` section's variables and imports, with only the expected `sorry` warning. Complexification uses native `LinearMap.baseChange`; diagonalizability, eigenvalues, nilpotence and the exponential already have carriers. Its elaborated type retains finite dimension, Hausdorffness, boundarylessness, connectedness and semisimplicity, and imposes no finite-centre hypothesis. Add this theorem, or the same statement using simple real-bodied predicates, at the end of that section, and name it in §2.6.

```lean
theorem review_jordan [ConnectedSpace G] [IsSemisimple ℝ (LeftInvariantDerivation I G)]
    (g : G) :
    ∃! p : G × G × G,
      g = p.1 * p.2.1 * p.2.2 ∧
      Commute p.1 p.2.1 ∧ Commute p.1 p.2.2 ∧ Commute p.2.1 p.2.2 ∧
      (let f := (TauCeti.Lie.Ad (I := I) p.1).toLinearMap.baseChange ℂ
       (⨆ z : ℂ, Module.End.eigenspace f z) = ⊤ ∧
         ∀ z : ℂ, Module.End.HasEigenvalue f z → ‖z‖ = 1) ∧
      (∃ X : LeftInvariantDerivation I G,
        (⨆ c : ℝ, Module.End.eigenspace (ad ℝ _ X) c) = ⊤ ∧ lieExp X = p.2.1) ∧
      (∃ N : LeftInvariantDerivation I G, IsNilpotent (ad ℝ _ N) ∧ lieExp N = p.2.2) := sorry
```

## C01 — Kostant supplies the general decomposition that the citation to Quint does not cover

The citation in §2.6, lines 617–619, expressly covers real points of reductive algebraic groups, whereas the section also covers nonlinear groups with infinite centre. Kostant1973, Proposition 2.1, printed p. 419, gives the unique three-factor decomposition using exactly the adjoint definition of ellipticity used here; its proof continues on p. 420. The route in §2.6 supplies the general argument, so this is a citation correction, not an unsupported theorem. Add this exact locator beside Quint; Kostant §2 is already in the References.

## C02 — The addition leaves its new source and interfaces out of the corresponding lists

Readers of the lists cannot find the source and consumer of the new sections. In `TauCetiRoadmap/RealSemisimpleLieGroups/README.md`, References starts at line 1492 but contains no Quint entry; Downstream consumers, lines 1239–1244, does not name NonpositiveCurvatureAndDiscreteGroupsDictionary; From Mathlib, lines 1373–1381, omits `Module.End.exists_isNilpotent_isSemisimple`, used at line 595. Append the Quint reference with §§II.2.4–II.2.5 and the author's-copy version, the consumer's §§3.1–3.2 using §§2.6 and 5.8, and the named Mathlib declaration. These additions fit the supplier's permitted lists.

## C03 — Both pull requests add §5.8, so the second to merge must renumber its addition and citations

Pull request #6774 adds “5.8 Quaternionic hyperbolic space” in `TauCetiRoadmap/RealSemisimpleLieGroups/README.md`, line 1131 at that head; this pull request adds a different §5.8 at line 1187. The description already states the collision and orders #6774 first. On that order, rebase this addition as the next free section, §5.9, and update its citations in `TauCetiRoadmap/NonpositiveCurvatureAndDiscreteGroupsDictionary/README.md`. No change to the agreed order is requested.

## C04 — Untouched text: the overview and inventories in `README.md` still stop before the added sections

The overview in `TauCetiRoadmap/RealSemisimpleLieGroups/README.md`, line 53, says Layer 5 is “ending with complex hyperbolic space”; the Examples at line 1220 end at §§5.2–5.7. The ordering paragraph at lines 1236–1237 and the ownership inventories at lines 1260–1283 also omit the additions. These old passages should mention the new endpoints in a separate revision; a repair of this supplier addition should leave the protected old text alone.

## N01 — The module docstring does not account for the new asymptotic displacement headline

In `TauCetiRoadmap/RealSemisimpleLieGroups/Suggested.lean`, lines 29–40, add §5.8 to the list of headlines not statable at the pins, naming the missing general symmetric-space and vector-valued-distance constructions already needed by §5.5.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §2.6 elliptic and unipotent definitions | Rotation; `u = I + E₁₂` in `SL₂(ℝ)` | Rotation: adjoint eigenvalues `1,e^{±2it}`. Unipotent: all eigenvalues `1`, eigenspace dimension `1 < 3`; `exp E₁₂ = u`. | Semisimplicity distinguishes the two | none |
| §2.6 existence and uniqueness; R01 | `g = [[−2,−2,0],[0,−2,0],[0,0,¼]]` | Factors `diag(−1,−1,1)`, `diag(2,2,¼)`, `I+E₁₂`; product `g`, determinants `1`, pairwise commutators `1`. | Full three-factor case | Add Lean target |
| §2.6 degenerate case | Trivial group, zero Lie algebra | Factors `(1,1,1)`; `Σ = ∅`, `𝔞 = 0`, `λ = 0`; adjoint eigenvalue multiset empty. | holds | none |
| §2.6 infinite centre | Nonidentity central `z` in the universal cover of `SL₂(ℝ)` | `Ad(z)=1`; `X=N=0`; decomposition `(z,1,1)`; `λ(z)=0`; `⟨z⟩ ≅ ℤ` is closed and noncompact. | No linearity or finite-centre assumption needed | none |
| §2.6 compact case | `SU(2)`, diagonal rotation | Adjoint eigenvalue moduli `(1,1,1)`; `𝔞=0`, `dim 𝔪=3`, `λ=0`; factors `(g,1,1)`. | holds | none |
| §2.6 commutation requirement | `h=diag(2,½)`, `u=I+E₁₂` | `(hu)₁₂=2`, `(uh)₁₂=½`; thus this factorization fails `Commute`, although both individual factors have the required types. | Excludes wrong decomposition | none |
| §2.6 adjoint decomposition route | `Ad(I+E₁₂)` on `𝔰𝔩₂` | `s=h=e=1`, `u=exp(ad E₁₂)`; `log u=ad E₁₂`, `(ad E₁₂)³=0`. | Nilpotent logarithm and polynomial route agree | none |
| §2.6 logarithms are derivations | `E₁₂,E₂₃` under conjugation by `diag(6,3,1)` | Bracket `E₁₃` has eigenvalue `6`; `log6=1.791759=log2+log3`; differentiating polynomial automorphisms `uᵗ` gives the nilpotent logarithm. | Product-to-sum identity supplies derivation law | none |
| §2.6 uniqueness via adjoint map | `h=diag(2,½)`, central lifts | `log Ad(h)` has eigenvalues `2 log2,0,−2 log2`; injective `ad` determines `X`; central ambiguity remains only in the determined elliptic factor. | holds | none |
| §2.6 chamber definition; §2.4 input | `X=diag(−log2,log2)` | Weyl orbit has two points; only `diag(log2,−log2)` is dominant. | Unique representative | none |
| §2.6 conjugacy invariance | `S=[[1,−⅔],[0,1]]`, `D=diag(2,½)` | `SDS⁻¹=[[2,1],[0,½]]`; both projections `diag(log2,−log2)`. | holds | none |
| §2.6 power identity | `D=diag(2,1,½)`, `n=0,2` | `λ(D⁰)=0=0λ(D)`; `λ(D²)=diag(2log2,0,−2log2)=2λ(D)`. | holds | none |
| §2.6 inverse and opposition | `diag(e²,e⁻¹,e⁻¹)`; `diag(e²,1,e⁻²)` | First inverse projects to `(1,1,−2)=−w₀(2,−1,−1)`; second gives `(2,0,−2)` in both directions. | Opposition is necessary | none |
| §2.6 adjoint eigenvalue moduli | `diag(2i,−i/2)` in `SL₂(ℂ)` viewed as real | Moduli `4,4,¼,¼,1,1`; restricted multiplicities `2,2`, zero-root dimension `2`. | Matches non-split multiplicities | none |
| §2.6 dependence only on Ad | `D` and `−D` in `SL₂(ℝ)` | Same `Ad`, same `λ=(log2,−log2)`; elliptic parts `1` and `−1`. | Centre does not affect projection | none |
| §2.6 special-linear formula and hyperbolic Check | `diag(2,1,½)`; `[[2,1],[0,½]]` | Eigenvalue logarithms `(log2,0,−log2)` and `(log2,−log2)`; sums `0`. | Lies in trace-zero chamber | none |
| §2.6 Jordan versus Cartan Check | `g=[[2,1],[0,½]]` | `tr(gᵀg)=21/4`; `σ²=(21+√377)/8`, `σ=2.247679`; eigenvalue maximum `2`. | Projections differ | none |
| §5.8 reduction through Ad | `SL₂(ℝ)→PSL₂(ℝ)`; compact factor | Kernel `{±1}⊆SO(2)`; same `KAK` exponent; Killing form transported unchanged. Compact factor contributes `𝔞=0` and distance `0`. | Preserves both sides | none |
| §5.8 spectral radius formula | `g=[[2,1],[0,½]]`, `n=1,10,30` | `log σ₁(gⁿ)/n=0.809898,0.711533,0.699276 → log2=0.693147`. | Matches `λ(g)` | none |
| §5.8 norm consequence; §5.5 input | `D=diag(2,½)`, Killing metric | `B(log D,log D)=8(log2)²`; `‖λ(D)‖=2√2 log2=1.960516`; `d(i,4ⁿi)/n=2√2 log2`. | Normalization agrees | none |
| §5.8 diagonal Check | `D=diag(2,1,½)`, `n=1,2` | `d_𝔞(o,Dⁿo)=n(log2,0,−log2)`; division gives `λ(D)` for each positive `n`. | holds | none |
| §5.8 unipotent Check | `u=I+E₁₂`, `n=10,100,1000` | `σ₁=10.0990195,100.009999,1000.001`; gaps minus `2log n`: `0.0197065,0.000199970,0.000001999997`; normalized logs tend to `0`. | Matches `λ(u)=0` | none |
| §5.8 triangular Check | `g=[[2,1],[0,½]]`, `n=5,10,30` | Off-diagonal `(2/3)(2ⁿ−2⁻ⁿ)`; `σ₁/(2ⁿ√13/3)=0.999699722,0.999999707,1.000000000`. | Claimed leading term agrees | none |
| Source analyticity assertions | `a(t)=diag(eᵗ,e⁻ᵗ)`, `t=−ε,0,ε` | Both projections `(ε,−ε),(0,0),(ε,−ε)`; first-coordinate one-sided derivatives `−1,+1`. | Not differentiable at zero | Source issues only |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.6 | LieGroups Layer 9 | yes, on main, §§9.2 and 9.5 | yes: compact adjoint datum, reflection representatives and chamber coverage | General covers use this through §§2.2–2.4; no compactness of their own `K` is assumed. |
| §5.8 | LieGroups Layer 9 | yes, on main, §§9.2 and 9.5 | yes: the compact-fixed-group datum and `KAK` decomposition | `TauCetiRoadmap/RepresentationTheory/LieGroups/README.md`, lines 2141–2172 and 2282–2295. |

- Sources: 4 locators read in 2 legal cached texts: Kostant1973 Proposition 2.1, pp. 419–420, and Proposition 2.4, pp. 422–423; Qui02 author's-copy §§II.2.4–II.2.5, pp. 14–16. These cover the two seeded targets in the change; untouched sampled sections were context, not re-reviewed. Quint's journal, volume and pages were independently verified on the [EMS Press publication page](https://ems.press/journals/cmh/articles/369).
- Library inputs opened at the pins: `Module.End.exists_isNilpotent_isSemisimple` and uniqueness (`Mathlib/LinearAlgebra/JordanChevalley.lean`, lines 79 and 88); `LieDerivation.IsKilling.exists_eq_ad` (`Mathlib/Algebra/Lie/Derivation/Killing.lean`, line 108); Cartan's criterion (`Mathlib/Algebra/Lie/CartanCriterion.lean`, line 257); `LinearMap.baseChange` (`Mathlib/LinearAlgebra/TensorProduct/Tower.lean`, line 654); eigenspaces and eigenvalues (`Mathlib/LinearAlgebra/Eigenspace/Basic.lean`, lines 423 and 443).
- Duplication candidates opened: algebraic-point Jordan decomposition (`TauCeti/Algebra/AlgebraicGroup/Representation/JordanDecomposition/Basic.lean`, lines 98 and 222), Lie-algebra additive decomposition (`TauCeti/Algebra/Lie/Killing/JordanDecomposition/Canonical.lean`, lines 38–50), and the discriminant predicate (`Mathlib/LinearAlgebra/Matrix/GeneralLinearGroup/FinTwo.lean`, line 135). None is the real three-factor decomposition for arbitrary connected semisimple Lie groups. Board packages and main/open roadmap object searches found no second owner of the additions.
- Signatures and padding: all 22 actual existing declarations were inspected with `#check @name`; the purported declaration `on` is prose in the docstring. `groupRealRank` needs no finiteness or separation assumptions to define its supremum; its compactness theorem retains them. None of the 12 existing theorems closed with `simp`, `rfl` or `infer_instance`; the candidate library statements do not supply them by `exact`. The new full decomposition probe elaborated and retained its necessary binders (R01).
- Record and scope of edits: removing only §§2.6 and 5.8 recovers the merge-base README byte for byte. Six layers and every old unit survive; 86 insertions, zero deletions, zero Lean changes, zero added list lines, zero fingerprint transitions. No changes outside the two declared folders; `core = true` is present. Both added units use source locators already present in the consumer.
- Automatic checks: every supplied check passed, including the targeted build and supplier-gap check; independent elaboration of `Suggested.lean` exited 0 with 12 `sorry` warnings only. Independent dependency output: `depcheck: 157 roadmaps, 819 edges, 0 problem(s)`. Independent section output: `sections: 0 finding(s) against 3842257c70d2 (CYCLE, UNRESOLVED and HELD block)`.
- Cross-roadmap citations: both changed-section supplier citations resolved above; the consumer’s §§3.1–3.2 and HigherTeichmullerTheoryDictionary §3.2 use the same chamber and projection conventions.
- Filed text: none found.

Downstream use: NonpositiveCurvatureAndDiscreteGroupsDictionary §3.1, 3 clauses: Jordan projection → §2.6; adjoint moduli → §2.6 second bullet; special-linear eigenvalue gaps → §2.6 fourth bullet.

Downstream use: NonpositiveCurvatureAndDiscreteGroupsDictionary §3.2, 4 clauses: connected semisimple group with Cartan datum → §5.8 hypotheses; `μ(g)=d_𝔞(o,go)` → HigherTeichmullerTheoryDictionary §3.2 using §5.5; `λ` → §2.6; limiting identity → §5.8. No mathematical clause is missing; R01 concerns the Lean acceptance test.

The README's original headline list is unchanged: conjugacy of Cartan involutions, the restricted root system and rank criteria, the Bruhat/Tits-system and parabolic theorems, Cartan's fixed-point theorem and maximal compact subgroups, and symmetric-space geometry. Its existing statable headlines have signatures; the docstring identifies the missing geometric carriers. The addition supplies two further major results: unique Jordan decomposition (statable, R01) and its asymptotic displacement comparison (missing general geometric carriers, N01).

Previous review: there were no blocking findings. Its C01 is not repaired: §2.6 still cites only “§II.2.4” beside the general decomposition; retained as C01. Its C02 is unchanged (“where the formula is Quint's”), but is not retained: Quint states precisely the reduced theorem, and a roadmap need not expand the cited theorem's proof to validate its target. Its C03's missing list entries are not repaired and are C02. Its C04's collision remains and is C03; the description already says “whichever of the two merges second renumbers its section and the citations of it.” Its C05 is not repaired (“ending with complex hyperbolic space”) and is C04. Its N01 is unchanged but §1.2 is already reached through the cited §§2.3–2.4, so no prerequisite is unowned; its N02 is unchanged but the root, projection and eigenvalue uses of `λ` are distinguished by context. Neither notation suggestion is retained.

The pull request's prose accurately identifies the supplier addition, both new section numbers, the unchanged existing material, and the order with #6774. The generated `roadmap-summary` describes the consumer and does not contradict the supplier change. The other overlapping revision, #6810, merges cleanly and introduces no competing Jordan projection target.

Overlap check: read LieGroups, LieGroupsPartII and BallQuotientsAndComplexHyperbolicLattices on main and at the listed open heads (#6810 and #5447), HigherTeichmullerTheoryDictionary (#6376), and ReductiveGroups §4.1. LieGroups owns global Cartan/Iwasawa/KAK decompositions; LieGroupsPartII owns the broader reductive parabolic variants; RealSemisimpleLieGroups owns the semisimple geometry and the new real Jordan theory; BallQuotients consumes its complex-hyperbolic geometry; HigherTeichmullerTheoryDictionary names the Cartan projection via §5.5; ReductiveGroups owns the algebraic semisimple/unipotent point decomposition. None duplicates the additions. #6774's other §5.8 is C03.

Source independence: changed passages only. Eight passages compared with two sources, Kostant1973 and Qui02; no copied exposition, tables or examples found. The common steps of the Jordan proof are mathematical identities and the standard lifting argument. Largest share in the README: Knapp2002, 18 of 57 named-source mentions, text uncertified. No layer was added, removed or reordered, so arrangement comparison is outside this change review.

Research link: The Jordan projection and asymptotic displacement formula are inputs to Benoist's limit-cone theory and Quint's growth indicator (Quint 2002, Comment. Math. Helv.). NonpositiveCurvatureAndDiscreteGroupsDictionary §§3.1–3.2 uses them for proximality and limit cones. This follows from the consumer's README and Qui02 §§II.2.4–II.2.7.

Scope: mainstream mathematics — §2.6's decomposition is Kostant, Ann. Sci. ÉNS (4) 6 (1973), Prop. 2.1 (read on Numdam). §§2.6 and 5.8 are stated in Quint, Comment. Math. Helv. 77 (2002) 563–608, §§II.2.4–II.2.5 (venue on EMS Press; text from the author's page). Neither author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The published-version text and numbering of Qui02 were not verified: the source service did not classify the EMS PDF host; the legal author's copy was read instead. No claim is made that its two analyticity errors also appear in the published version.
- Knapp2002 remains settled as uncertified. Its text and contents were not compared; neither new section cites it directly.

## Source issues

- **Error** in Qui02 at §II.2.4, author's copy, printed p. 15: the source says the Jordan projection is globally real analytic over ℝ or ℂ; it should be continuous globally, with `λ(diag(eᵗ,e⁻ᵗ)) = diag(|t|,−|t|)` disproving differentiability at zero; affects nothing.
- **Error** in Qui02 at §II.2.5, author's copy, printed p. 15: the source says the Cartan projection is globally real analytic over ℝ or ℂ; it should be continuous globally, with `μ(diag(eᵗ,e⁻ᵗ)) = diag(|t|,−|t|)` disproving differentiability at zero; affects nothing.

## For the human reviewers

- **Not tested:** Knapp2002 supplies the largest share of background citations; its text remains uncertified. Wording of the changed passages was checked against Kostant1973 and Qui02, and no layer arrangement changed.
