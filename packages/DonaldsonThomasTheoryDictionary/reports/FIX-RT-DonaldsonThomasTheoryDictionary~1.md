# FIX-RT-DonaldsonThomasTheoryDictionary~1

Reviews settled: `RT-DonaldsonThomasTheoryDictionary~1a` (one finding F01, one small correction, one
format note) and `RT-DonaldsonThomasTheoryDictionary~1b` (no finding, three small corrections, two
format notes). The two C01s are the same remark and are settled once. Files changed:
`packages/DonaldsonThomasTheoryDictionary/README.md`, `packages/DonaldsonThomasTheoryDictionary/Suggested.lean`
and the unit `packages/DonaldsonThomasTheoryDictionary/additions/betti-descent-smooth-surjections.md`
(EtaleHomotopyTypes §5.4). `metadata.toml`, `sources.toml`, `additions.json`, the other four units and
`design/plan.json` are unchanged. No source was added.

## RT-DonaldsonThomasTheoryDictionary~1a/F01 (P2) — applied

4.5 "Chern classes": "is a K-theory class, and c_i(E) is its i-th Chern class" → a map
𝔛^top → BU × ℤ (TopologicalKTheory T1.6a, T1.6d); c_i(E) is the pullback of the universal class,
fixed on each BU(r) by CharacteristicClasses C3.4, through the Milnor sequence (lim¹ = 0). Needs
of 4.5, 9.2, 11.3 and the contracts: T2 → T1.6a/T1.6d; C3.4 added.

Evidence (`TauCetiRoadmap/<Name>/README.md` on main). TopologicalKTheory T2.1 (line 1210) compares
maps X → BU×ℤ with K(X) only "for compact Hausdorff X"; BU(n) and BGL_n^top are not compact. The
carrier is T1.6a (line 686, stable Grassmannian carriers) with the integer components of T1.6d
(line 1091). CharacteristicClasses C3.2 (line 1834) defines c_i of bundles; C3.4 (lines 1901–1910)
computes H^*(BU(r); ℤ) = ℤ[c₁, …, c_r] and "Compare[s] stabilization and rank restrictions"; C5.2
(line 2293) is Borel's theorem with real coefficients and gives no Chern classes. The reviewer's
repair needed one more input: a class on BU = colim BU(r) from compatible classes on the stages.
H^n(BU) → lim_r H^n(BU(r)) is onto with kernel lim¹ H^(n−1)(BU(r)) (Milnor sequence for the
restriction tower of singular cochains, as AlgebraicTopology §6.0, "Topological adapters", line
1882, applies Tau Ceti's `TauCeti.ComplexTower` sequence to skeletal towers; a compact subset of BU
lies in a stage). Since H^odd(BU(r); ℤ) = 0 by C3.4, the map is bijective in even degrees. The same
route is the one ArithmeticKTheoryPartII line 1047 uses for ch_j on BU.

Pattern: every use of the classes was updated: the 4.5 Needs line, 9.2 Needs (C3.2 kept for the
normalisation of c₁ used by the t_j sign Check; C3.4 added), 11.3 Needs (T2 → T1.6a/T1.6d, C3.4
added; 11.3 already defines ch_k as the pullback of the universal class and needed no text change),
and the `### From other roadmaps` lines for CharacteristicClasses, TopologicalKTheory and
AlgebraicTopology (§6.0). C5.2 stays for the rational first Check of 4.5, C6.2 for the Newton formula.

## RT-DonaldsonThomasTheoryDictionary~1a/C01, RT-DonaldsonThomasTheoryDictionary~1b/C01 (small correction) — applied

Unit EtaleHomotopyTypes §5.4: "Orbifolds §4.3 builds from exactly these data a weak equivalence" →
§5.4 states the topological step itself (continuous p : E → B, sections over an open cover, a
subordinate locally finite partition of unity ⇒ fat Čech realisation ≃ B), proved by §4.3's
barycentric argument; new negative Check. README 4.5 cites §5.4's topological statement.

Evidence: Orbifolds §4.3 (line 823) proves descent "for the Čech nerve of a numerable surjective
submersion"; U^an → V^an over a singular V and S^an × EG^an → (S^an × EG^an)/G^an are not
submersions. I took pass b's form of the repair (the statement moves into §5.4, which 4.5 then
cites) over pass a's rewording only, because 4.5 applies the step to spaces that are not
analytifications of schemes, so it needs a stated result to cite. The argument holds for arbitrary
spaces. Well-order the indices. The section b ↦ Σ φ_i(b)·s_i(b) is continuous near b: shrink a
neighbourhood into the W_j whose supports contain b, and off the other finitely many supports that
meet it. The straight-line homotopy in the simplex spanned by both strings is fibrewise, and p∘σ =
id. So the augmentation is a homotopy equivalence. The partition of unity 4.5 pulls back is the
locally finite ψ_i of CharacteristicClasses C1.1b (line 348); the README now says "locally finite".
Ownership: no roadmap on main or in the open heads states the step for general spaces. Orbifolds
§4.9c (line 1226) uses "the theorem on numerable Čech resolutions of a map with local sections" in
prose only, on manifold charts. EtaleHomotopyTypes §5.3a cites Orbifolds §4.3 only for submersions.

## RT-DonaldsonThomasTheoryDictionary~1a/N01 (format note) — applied

5.4 Needs: added "AlgebraicModuliForArithmeticGeometry §7.3 (Picard stacks, for the Checks)". §7.3
is on main ("Picard stack carriers and algebraic representability inputs"), is already a Layer 5
dependency and a contract line, so no edge changes (depcheck 147 edges before and after).

## RT-DonaldsonThomasTheoryDictionary~1b/C02 (small correction) — applied

`sSections_map_eq_span_idempotents`: dropped `[Algebra.FiniteType K A]`. Theorem docstring, module
docstring and README 2.1 now say "every K-algebra A, finitely generated or not". The 2.1 route no
longer uses irreducible components and smooth loci. It uses residues at primes over I and the
compactness of the constructible topology.

Proof checked (no finiteness): if df ∈ I·Ω_A and P ⊇ I is prime, then d(f mod P) = 0 in
Ω_(κ(P)/K). In characteristic 0, a transcendental t has dt ≠ 0 (it extends to a separating
transcendence basis), so f mod P is algebraic over K and lies in K. Each V(I) ∩ V(f − c) is closed
with quasi-compact open complement, hence constructible. Finitely many are nonempty and they are
clopen, so f ≡ Σ c_k e_k mod √I. Converse: idempotents lift modulo the nil ideal √I/I². Instance
A = K^ℕ, I = 0: an f with infinitely many values is transcendental at a non-principal ultrafilter
containing a set where f is injective, so df ≠ 0. Both sides are the finitely-valued sequences.

## RT-DonaldsonThomasTheoryDictionary~1b/C03 (small correction) — applied

Conventions "Descendents": "For stable pairs the two differ by (−1)^k" → "τ_k(γ) and the operator
built in the same way from ch_(k+2) of the universal sheaf 𝔽 without the sign differ by (−1)^k,
since ch_(k+2)(I) = −ch_(k+2)(𝔽)". Check: (−1)^(k+1)·(−1) = (−1)^k; for k = 0 both give D·β (11.3
Checks).

## RT-DonaldsonThomasTheoryDictionary~1b/N01 (format note) — disputed

Not applied. Pass b itself finds no sentence reproduced and calls the order of a definition's data
hard to change. Leading the 10.1 bullet with EXTⁱ would put a derived notion before the data that
define it, which makes the text less clear, not more. Format notes are applied only where they
clarify.

## RT-DonaldsonThomasTheoryDictionary~1b/N02 (format note) — applied

Module docstring of `Suggested.lean`: "It states … the headline theorem of the roadmap that is
statable there" → "Of the four headline statements of the README's summary, one is statable at the
pinned Mathlib and Tau Ceti; this file states it".

## Checks run

- **Elaboration.** `lake env lean packages/DonaldsonThomasTheoryDictionary/Suggested.lean` from the
  content checkout: one warning, `declaration uses 'sorry'` (line 70), no error. Imports unchanged.
- **Signatures.** A scratch file with `#check @sSections` and
  `#check @sSections_map_eq_span_idempotents` was elaborated once. `sSections : (K : Type u_1) →
  {A : Type u_2} → [Field K] → [CommRing A] → [Algebra K A] → (I : Ideal A) → Submodule K (A ⧸ I ^
  2)`; the theorem has binders `[Field K] [IsAlgClosed K] [CharZero K] [CommRing A] [Algebra K A]
  (I : Ideal A)`. That matches README 2.1. The only change is the dropped `Algebra.FiniteType`
  (C02). There are no section variables.
- **Dependency check** (the brief's command):

  ```
  depcheck: 38 roadmaps, 147 edges, 0 problem(s)
  ```

  No UPWARD, CYCLE or moved line. Same counts as both reviews recorded for the unedited README.
- **Scratch gate** (`gate . DonaldsonThomasTheoryDictionary --base` the unedited package, in a
  scratch repository): every count 0, `OK`.
- **Supplier additions.** The worker's `additions.package_problems` on the package against the
  content checkout reports 0 problems. The §5.4 unit keeps its id, title, heading level and place,
  carries no record line and no gap, and cites only Orbifolds §§4.3, 4.9, CharacteristicClasses
  C1.2b, ComplexComparisonPartII §C-1.1 and GeneralizedCohomology §G2.1, all on main.
- **Citations** (`roadmaps resolve`): one lead, `SchemeAndStackFoundations §5.14`, which is this
  package's own addition (`segre-class-of-cone`), as before. T1.6a, T1.6d, C3.4 and
  AlgebraicTopology §6.0 resolve.

## Citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.5 | TopologicalKTheory T1.6a | main | yes | stable Grassmannian carrier BU with its finite-rank stages |
| 4.5 | TopologicalKTheory T1.6d | main | yes | "On BO×ℤ and BU×ℤ also add the integer components" |
| 4.5 | CharacteristicClasses C3.4 | main | yes | H*(BU(r);Z) = Z[c₁,…,c_r], stabilisation and rank restrictions |
| 4.5 | CharacteristicClasses C3.2 | main | yes | c_i of bundles, normalisation of c₁ (Checks) |
| 4.5 | CharacteristicClasses C5.2 | main | yes | Borel's theorem, real coefficients: first Check only |
| 4.5 | CharacteristicClasses C1.1b | main | yes | principal charts and the locally finite ψ_i (line 348) |
| 4.5 | AlgebraicTopology §6.0 | main | yes | Milnor sequence of restriction towers of cochains (skeletal; applied to the stages) |
| 4.5 | EtaleHomotopyTypes §5.4 | addition of this package | yes | now states the topological step for continuous maps with local sections |
| 4.5 | Orbifolds §4.3 | main | yes, as the method | barycentric argument; stated there for submersions |
| 5.4 | AlgebraicModuliForArithmeticGeometry §7.3 | main | yes | Picard stacks (Checks) |
| 9.2 | CharacteristicClasses C3.2, C3.4 | main | yes | as for 4.5 |
| 11.3 | TopologicalKTheory T1.6a, T1.6d | main | yes | as for 4.5 |
| 11.3 | CharacteristicClasses C3.2, C3.4 | main | yes | as for 4.5 |
| 5.4 (unit) | Orbifolds §4.3 | main | yes, as the method | the unit proves the topological step itself |

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 4.5 universal c_i on BU × ℤ | BU(1) = ℂP^∞; BGL_n; restriction BU(r) → BU(r+1); odd degrees | c₁ restricts to the generator h of H²(ℂP^∞; ℤ) (the Check "c₁ generates H²(B𝔾_m; ℤ)" holds); BGL_n^top = BU(n) non-compact, so T2.1 does not apply while the pullback does; c_(r+1)(γ_r ⊕ ε) = 0, c_i(γ_r ⊕ ε) = c_i(γ_r); H^(2i−1)(BU(r)) = 0, so lim¹ = 0 | well defined, unique | text as above |
| 4.5 wrong variant: c_i of E − d·1 instead of E | trivial bundle | c(ε^d) = 1, so both agree on every component | no separate law needed | none |
| 9.2 t_j sign Check with the new c₁ | BGL₁, u the point class | ⟨c₁(𝒰), Du⟩ = 1 for L = O(1); −1 for O(−1) | unchanged | none |
| 11.3 ch^Z_k pulled back from universal ch_k | M = 𝔸¹, Z = 𝒳; M = B𝔾_m | ch^Z_k = pr_X^*ch_k(F); multiplication by (−1)^(k+1)∫_X ch_(k+2)(F)γ | unchanged | none |
| §5.4 topological step | B = ∅; p = id_B; {0,1} → pt; node × ℂ → node; [0,1) ⊔ [1,2] → [0,2] | ∅; constant nerve ≃ B; contractible ≃ pt; contractible = node^an; two components against connected B, no section near 1 | holds with local sections, fails without | negative Check added |
| §5.4 continuity of the barycentric section | locally finite (φ_i), index set well-ordered | near b only finitely many φ_j ≠ 0; vertices of weight 0 dropped by face maps | continuous; homotopy fibrewise | none |
| 4.5 quotient-stack atlas | G = 𝔾_m, S = pt | nerve (G^n)^an × EG^an, base BG^an = ℂP^∞ via the C1.1b ψ_i | hypotheses of the step met | "locally finite" added |
| `sSections_map_eq_span_idempotents` without FiniteType | A = K^ℕ, I = 0; A = K[x], I = (x²); A = 0; I = ⊤; char p, K[x]; K = ℝ, A = ℂ | finitely-valued sequences on both sides; K on both; ⊥ = ⊥; ⊥ = ⊥; K[x^p] ≠ K (CharZero needed); ℂ ≠ ℝ (IsAlgClosed needed) | true as typed | binder dropped |
| 2.1 route, residues | L = K(t), t transcendental | dt ≠ 0 in Ω_(L/K) in characteristic 0 | step valid for any K-algebra | route rewritten |
| Conventions, descendents | k = 0, 1; ideal sheaves vs stable pairs | (−1)^(k+1)·(−1) = (−1)^k; τ₀(D) = D·β either way | consistent with 11.3 | sentence restated |

## For the maintainer

- The unit added to EtaleHomotopyTypes as §5.4 now also states a topological lemma, for arbitrary
  spaces: a map with local sections over an open cover and a subordinate locally finite partition of
  unity has its fat Čech realisation homotopy equivalent to the base. Its id, title and place in the
  supplier are unchanged. It is the first statement of this lemma for general spaces in the
  repository. Orbifolds §4.3 has it for submersions; Orbifolds §4.9c uses it in prose.
- `sSections_map_eq_span_idempotents` lost its `[Algebra.FiniteType K A]` binder. The name is
  unchanged, and no other roadmap cites it.
- The resolver read main at a newer commit than the content checkout the depcheck used. Neither
  shows a SchemeAndStackFoundations §5.14 other than this package's addition.
- Ownership was checked by object with `roadmaps grep` over main and every open roadmap pull
  request at its head (387 in the index), not only the 40 checkouts listed in the brief.
- Nothing in either review read as an instruction.
