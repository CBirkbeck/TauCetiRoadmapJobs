# Review of QuadraticLieAlgebras (pull request #10633 at 9416c4a)
**Verdict:** needs changes

**Summary.** Changes are needed: six findings, all P2. The mathematics of the layers checks out on every instance I computed, with two statements that lack a hypothesis (inversion as an isometry in 4.1, and the Killing-form Check of 0.2 in characteristic `p`). The other four findings concern the plan: one Lean target and several clauses of Layer 0 are already proved in the pinned Tau Ceti, the Lean statement for the nilpotent headline has a form clause that holds automatically, the Medina–Revoy theorem is statable at the pins and absent from `Suggested.lean`, and no layer carries a source locator. There are four small corrections and two format notes; nothing is left for a human to decide beyond the final approval.

## R01 (P2) — The pinned Tau Ceti already proves that the centre is the orthogonal of the derived algebra, and Mathlib and Tau Ceti already have three further clauses of Layer 0.

An implementer of 0.1–0.2 would re-prove library results, and the first theorem of `Suggested.lean` tests nothing. `LinearMap.BilinForm.orthogonal_derivedSeries_one_eq_center` in `TauCeti/Algebra/Lie/InvariantForm/Basic.lean` states, for a right-separating invariant form over a commutative ring, that `LieAlgebra.InvariantForm.orthogonal B hinv (derivedSeries K L 1) = center K L`; `center_eq_orthogonal_derived` follows from it in one line (`rw [← LinearMap.BilinForm.orthogonal_derivedSeries_one_eq_center Q.form Q.nondegenerate.2 Q.lieInvariant]; rfl` elaborates, with no use of `FiniteDimensional`). The same file has `LinearMap.BilinForm.lieInvariant.compl₁₂` (the pullback of an invariant form along a Lie homomorphism is invariant, 0.1) and `LinearMap.BilinForm.lieInvariant.baseChange` (0.2), and Mathlib's `LieAlgebra.InvariantForm.orthogonal` in `Mathlib/Algebra/Lie/InvariantForm.lean` is by construction a Lie ideal, which is the first clause of 0.1.

Smallest change: delete `center_eq_orthogonal_derived` from `Suggested.lean`; in 0.1 and 0.2 cite these four declarations by name (and under `## Exact supplier contracts`, which has no Mathlib or Tau Ceti entry) and keep as targets only what is new: descent to `L ⧸ I`, the radical of a pullback, the dimension formula, the splitting off of a nondegenerate ideal.

## R02 (P2) — The Lean statement for the nilpotent headline, `exists_surjective_freeNilpotent`, says only that a nilpotent Lie algebra is a quotient of a free nilpotent one; its clause about the form holds for every surjection.

The README's 3.1 is a correspondence: quotients `n_{d,t} ⧸ rad B` with `rad B ≤ [n_{d,t}, n_{d,t}]` and `C^t(n_{d,t}) ⊄ rad B`, and conversely every such `B` gives a nilpotent quadratic algebra of type `d` and index `t`. The Lean conclusion is `∃ f` surjective with `∀ x, (∀ y, Q.form (f x) (f y) = 0) ↔ f x = 0`. For any surjective `f : M →ₗ⁅K⁆ L` and any `Q` that equivalence is immediate from nondegeneracy (I proved it in two lines, for arbitrary `M`), so the theorem holds for every finite-dimensional nilpotent `L` whether or not `Q` is there; `[CharZero K]` is not used either. The hypothesis is index at most `t`, not index `t`, the condition `C^t ⊄ rad B` is absent, and the converse is not stated.

Smallest change: state the two directions on `FreeNilpotent K d t`. For instance: for a symmetric invariant `B` on `FreeNilpotent K d t` whose radical lies in the derived ideal and does not contain `lowerCentralSeries … (t - 1)`, the quotient by the radical with the descended form is an `InvariantScalarProduct` on an algebra with `finrank (L ⧸ [L, L]) = d` and index exactly `t`; and every `(L, Q)` of type `d` and index `t` is isometric to such a quotient. Both are statable with Mathlib's quotient by a `LieIdeal`.

## R03 (P2) — The Medina–Revoy theorem, the headline of Layer 2, is statable at the pins and is not in `Suggested.lean`.

The acceptance file states the double-extension bracket and its Jacobi identity but not the theorem the roadmap is named for, and the module docstring ("suggested forms, not an exhaustive checklist") names no headline as missing. By 1.2 a double extension by `s` is the same as an isotropic ideal `I` with a subalgebra `s` complementary to `Iᗮ`, and that form needs no new carrier. The following elaborates against the file's own `InvariantScalarProduct` (`sorry` the only warning):

```lean
def IsIndecomposable {K L : Type*} [Field K] [LieRing L] [LieAlgebra K L]
    (Q : InvariantScalarProduct K L) : Prop :=
  Nontrivial L ∧ ∀ I : LieIdeal K L,
    Disjoint I (LieAlgebra.InvariantForm.orthogonal Q.form Q.lieInvariant I) → I = ⊥ ∨ I = ⊤

theorem medina_revoy {K L : Type*} [Field K] [CharZero K] [LieRing L] [LieAlgebra K L]
    [FiniteDimensional K L] (Q : InvariantScalarProduct K L) (h : IsIndecomposable Q) :
    LieAlgebra.IsSimple K L ∨ Module.finrank K L = 1 ∨
      ∃ (I : LieIdeal K L) (s : LieSubalgebra K L), I ≠ ⊥ ∧
        I ≤ LieAlgebra.InvariantForm.orthogonal Q.form Q.lieInvariant I ∧
        IsCompl s.toSubmodule
          (LieAlgebra.InvariantForm.orthogonal Q.form Q.lieInvariant I).toSubmodule ∧
        (LieAlgebra.IsSimple K s ∨ Module.finrank K s = 1) := by
  sorry
```

Smallest change: add the theorem in this or an equivalent form (the indecomposability predicate is the one Medina and Revoy use, §0.2: no proper nonzero ideal is nondegenerate), or build the double extension as a Lie algebra and state it on that carrier.

## R04 (P2) — No statement of Layers 0–4 carries a source locator.

The references are a list at the end; no theorem in the layers says where it is proved, so a reader cannot check a hypothesis against its source and the statements are unsupported as written. The locators I verified against the texts, which the layers can take as they are: Medina–Revoy, §0.2 (the construction of 1.1, pp. 553–554), Proposition 1.2 and the remark after it (the dimension formula of 0.2, pp. 554–555), Proposition 1.3 (2.1, p. 555), Corollaire 1.4 (the decomposition of 0.2), Théorème I (2.2, p. 554), Théorèmes II and III (the inductive descriptions of 2.2), §3.3 (the oscillator algebras of 2.3, their isometry classes and the statement of the Lorentzian classification, p. 558); Figueroa-O'Farrill–Stanciu, Theorem 3.9 (2.2, arXiv numbering); Benito–de-la-Concepción–Laliena, Proposition 4.1 and Theorem 4.2 (3.1), Corollary 4.3 (3.2), Corollary 5.3 (the Checks for `d = 2`), Theorem 5.5(i) and Corollary 5.7(i) (the Check for `d = 3`, `t = 2`), in the numbering of arXiv v2. Layer 4 needs locators into O'Neill, Chapter 11, and Milnor, which I could not open.

## R05 (P2) — In 4.1, inversion is an isometry of the left-translated metric only when the metric is bi-invariant.

4.1 takes `G` to be any Lie group with Lie algebra `L` and asks to prove of the left translate of `B` "that it is bi-invariant iff `B` is `Ad`-invariant, which holds for connected `G`; and that inversion is an isometry". Inversion carries the left-invariant metric to the right-invariant one with the same value at `1`, so it is an isometry iff the two agree. Instance: `G = ℝ² ⋊ ℤ/2` with the swap `σ`, `B = diag(1, 2)`. On the non-identity component the curve `(v + tσw, σ)` has squared speed `B(w, w)` and its inverse `(−σv + tσ(−σw), σ)` has squared speed `B(σw, σw)`; for `w = e₁` these are 1 and 2.

Smallest change: "and that inversion is then an isometry", or assume `G` connected in 4.1.

## R06 (P2) — The first Check of 0.2 fails in characteristic `p`: a semisimple Lie algebra can have zero Killing form.

The Conventions put Layer 0 over a commutative ring or a field, and the Check says without restriction that the Killing form of a semisimple algebra is a quadratic structure. For `psl₃` over a field of characteristic 3, which is simple of dimension 7, the Killing form of `sl₃` is `6 tr(xy) = 0` and it descends to zero on the quotient by the centre. Smallest change: "in characteristic zero", or "of an algebra whose Killing form is nondegenerate" (Mathlib's `LieAlgebra.IsKilling`).

## C01 — `expMetric_zero` and `expMetric_neg` close in one line each, and the identity of 4.2 they stand for is not stated.

`expMetric` is defined as the series `∑ 2 B(u, (ad x)^{2n} v) / (2n+2)!`, so at `x = 0` only the term `n = 0` survives (`tsum_eq_single 0` then `simp`) and evenness is termwise (`simp [expMetric, pow_mul]`); both elaborate, with no finite-dimensionality, which the `tsum` would otherwise need to be meaningful. The content of 4.2 is that `B(θ_x u, θ_x v)` equals this series and that it is nondegenerate off the stated eigenvalues. Would you mark the two as sanity checks of the definition, or replace them by the comparison with `θ_x` under `[FiniteDimensional ℝ L]`?

## C02 — The module docstring of `Suggested.lean` does not say which headline theorems are not stated and what each lacks.

The Lorentzian classification needs the oscillator algebras as Lie algebras (the double extension as a carrier, not only its bracket), and the bi-invariant metric on a group needs the comparison between a Lie group and a given Lie algebra; neither is stated and the docstring names neither. A sentence for each would tell a reader what the file does not test.

## C03 — Two `*Needs:*` lines omit inputs their statements use.

4.1 deduces `Ad`-invariance on a connected group from `ad`-invariance, which uses `Ad (lieExp X) = exp (ad X)`, RepresentationTheory/LieGroups §1.3, and the exponential of §0.2; the line lists §§0.1, 1.1, 1.2 only. The route of 2.3 uses that a positive-definite quadratic algebra is its centre plus a semisimple ideal and that derivations of that ideal are inner, and lists only §§1.1, 1.2, 2.1, 2.2; Tau Ceti's `LinearMap.BilinForm.isCompl_center_derivedSeries_one_of_adjointClosed` (`TauCeti/Algebra/Lie/Reductive/AdjointClosed.lean`) gives the first.

## C04 — The scope section does not mention that RepresentationTheory/LieGroups §7.4 already states the compact semisimple case of 4.3.

That section, on main, takes minus the Killing form of a compact semisimple algebra, states that the geodesics are the one-parameter groups and that `Ric = ¼ g`; the second Check of 4.4 repeats the last. One clause in `## Scope and ownership` ("the compact semisimple case is LieGroups §7.4; 4.3 is the general signature") would tell a reader the two are meant to coexist.

## N01 — The Lean names `InvariantScalarProduct`, `cocycle`, `bracket`, `FreeNilpotent` and `expMetric` appear nowhere in the README, so a section cannot be matched to its declaration; name each once where it is defined.

## N02 — The Conventions say Layers 0 and 1 hold "over a commutative ring or a field as each target states", but no target of those layers names its base; 0.1 could say "commutative ring" and 0.2, 1.1–1.3 "field".

## Questions for the author

- 2.3, simple case: which route shows that `sl(2, ℝ)` is the only simple real Lie algebra with an invariant form of index one? The proof paragraph treats only the non-simple case. The argument I know uses the Cartan decomposition (the index of `cκ` is `dim k` or `dim p`) and Medina–Revoy Proposition 1.6 for the simple algebras that are not absolutely simple; I did not check which roadmap section would supply these (LieGroups §9.2 is a candidate).
- 4.2: is the bi-invariant metric on a connected Lie group with prescribed Lie algebra statable against `TauCeti.Manifold.ContMDiffNondegenerateMetric` and Mathlib's `GroupLieAlgebra` today? I did not attempt the statement.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.1 descent, radical of pullback | `I ≤ rad B`; `f` surjective | descends iff `I ≤ rad`; nondegenerate iff `I = rad`; pullback radical is preimage (uses surjectivity) | true | R01 (cite library) |
| 0.2 centre = `[L,L]ᗮ`, dimension formula | `⁅x,y⁆ = y`; Heisenberg | 0 + 1 ≠ 2; 1 + 1 ≠ 3: no structure, as the Checks say | true | R01 |
| 0.2 Check, Killing form | `psl₃`, char 3 | Killing form 0 on a simple algebra | false as written | R06 |
| 1.1 construction | Jacobi on `(x,x',x'')`, `(a,x,x')`; invariance on `(x,x',a)` | cyclic sum `2[B(π[x,x'],x'') + B([x,x'],πx'')] = 0`; `−B([πa,πa']x,x')` both sides | true | none |
| 1.1 Check, diamond | `e,p,q,c` | `⁅e,p⁆=q`, `⁅e,q⁆=−p`, `⁅p,q⁆=B(q,q)c=c`; every ideal contains `c` | true | none |
| 1.2 recognition | `w = (s ⊕ I)ᗮ`, `B|_s ≠ 0` | `s ⊕ I` nondegenerate; `B(⁅a,x⁆,a') = −B(x,⁅a,a'⁆) = 0` so no `I`-component | true, `s` need not be isotropic | none |
| 1.3 one-dimensional extensions | solvable non-abelian; abelian dim 2 | centre `= [L,L]ᗮ ≠ 0`; a non-isotropic central `z` splits off | true | none |
| 2.1 minimal ideals | `I ∩ Iᗮ ∈ {0, I}` | `0` forces `I = L`; else `⁅I,I⁆ ⊆ ⁅I,Iᗮ⁆ = 0` | true | none |
| 2.2 Medina–Revoy | source Théorème I; line case | character `χ` of `I`: `χ(l)B(i,l) = 0` forces `χ = 0` | true, matches source | R03 (absent in Lean) |
| 2.3 Lorentzian classification | `sl(2,ℝ)`; `d(λ)`; `ℝ²` by 0; `γ ≠ 0` | `κ(h,h)=8`, `κ(e+f,e+f)=8`, `κ(e−f,e−f)=−8`: index 1; `e ↦ e/μ, c ↦ μc` scales `λ`; `e − (γ/2)c` kills `γ` | true | C03, question |
| 3.1 correspondence | `d=1`; `t=1`; `d=2,t=2` | `C^t(n_{1,t})=0` for `t≥2`: none; `B(z,·)=0` on Heisenberg | true, matches Prop. 4.1, Thm 4.2 | R02 (Lean) |
| 3.2 isometry classes | `n_{2,3}`; `n_{3,2}` | `λ ↦ det(g)²λ`, shifts kill `B(x,x), B(x,y), B(y,y)`: `Kˣ/(Kˣ)²`; `c ↦ det(g)c`, `S ↦ S + T + Tᵗ`: one class | true, matches Cor. 5.3, Thm 5.5 | none |
| 4.1 metric on the group | `ℝ² ⋊ ℤ/2`, `B = diag(1,2)` | speeds 1 and 2 under inversion | false without bi-invariance | R05 |
| 4.2 local metric | series; `x = 0`; `−x` | `(e^A−1)(1−e^{−A})/A² = 2(cosh A−1)/A² = 1 + A²/12 + A⁴/360`; zero of `(1−e^{−μ})/μ` iff `μ ∈ 2πiℤ∖0` | true | C01 |
| 4.3 connection, curvature | convention of the README | `¼⁅X,⁅Y,Z⁆⁆ − ¼⁅Y,⁅X,Z⁆⁆ − ½⁅⁅X,Y⁆,Z⁆ = −¼⁅⁅X,Y⁆,Z⁆`; `Ric = −¼ tr(ad Z ad Y)` | true | C04 |
| 4.4 symmetric, Ricci-flat | nilpotent; compact with `B = −κ` | `κ = 0`; `Ric = B/4` | true | none |
| `center_eq_orthogonal_derived` | pinned Tau Ceti lemma | closes in one rewrite | duplicate | R01 |
| `bracket_leibniz` | third component against README | `−f'∘ad a + f∘ad a' + φ(x,x')` equals `a·f' − a'·f + φ` | agrees with 1.1 | none |
| `exists_surjective_freeNilpotent` | arbitrary surjection `M → L` | form clause proved from nondegeneracy alone; `t = 0` gives `L = 0`, `d = 0` | true, vacuous clause | R02 |
| `expMetric_zero`, `expMetric_neg` | one-tactic probe | both close | padding | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.1 | NilpotentLieHeightsAndFiltrations §5.3 | yes, on main | yes: free nilpotent algebra as `FreeLieAlgebra R X ⧸ lowerCentralSeries R _ _ s`, universal property | index convention agrees (`s = t`) |
| 4.1 | RepresentationTheory/LieGroups §§0.1, 1.1, 1.2 | yes | yes: Lie algebra, `Ad`, `ad` as its derivative | §1.3 used and not listed (C03) |
| 4.2 | RepresentationTheory/LieGroups §§1.4, 3.3, 4.2, 5.3 | yes | yes: left-trivialized `d exp` with `(1 − exp(−ad X))/ad X`, BCH germ, Lie's third theorem, nilpotent BCH group | sign convention of §1.4 is the README's `θ_x` |
| 4.3 | SemiRiemannianFoundations §§2.4, 2.5, 3.2 | yes | yes: Levi-Civita connection at any signature, Ricci contraction, geodesic predicate | none |
| 4.3 | RepresentationTheory/LieGroups §0.3 | yes | yes: one-parameter subgroups | none |

- Downstream use: Medina–Revoy theorem (README 2.2), 6 clauses: quadratic structure → 0.2; indecomposable → Conventions; double extension → 1.1; simple → Mathlib `LieAlgebra.IsSimple`; characteristic zero, finite dimension → Mathlib; Levi complement → Tau Ceti `TauCeti.exists_leviComplement`.
- Downstream use: bi-invariant metric and its exponential-coordinate formula (Summary, 4.1–4.2), 6 clauses: Lie group and its Lie algebra → LieGroups §0.1; metric → Tau Ceti `ContMDiffNondegenerateMetric`; `Ad` → LieGroups §1.1; `Ad ∘ exp` → LieGroups §1.3 (not on the Needs line, C03); `d exp` → LieGroups §1.4; local group → LieGroups §3.3.
- Downstream use: nilpotent correspondence (3.1), 4 clauses: free nilpotent algebra → NilpotentLieHeightsAndFiltrations §5.3; lower central series → Mathlib `LieModule.lowerCentralSeries`; radical → 0.1; type and index → Layer 3 opening.
- Source locators checked against the text: 13 (Medina–Revoy 7, Benito–de-la-Concepción–Laliena 5, Figueroa-O'Farrill–Stanciu 1); the README itself gives none (R04).
- Library declarations opened at the pin: `LinearMap.BilinForm.lieInvariant`, `LieAlgebra.InvariantForm.orthogonal` (`Mathlib/Algebra/Lie/InvariantForm.lean`); `TauCeti.LieModule.invariantForms`, `orthogonal_derivedSeries_one_eq_center`, `lieInvariant.compl₁₂`, `lieInvariant.baseChange` (`TauCeti/Algebra/Lie/InvariantForm/Basic.lean`); `TauCeti.exists_leviComplement` (`TauCeti/Algebra/Lie/LeviDecomposition/Solvable.lean`); `TauCeti.lieLocalBCH`; `ContMDiffNondegenerateMetric`.
- Cross-roadmap citations resolved on main: 12 section ids in 3 roadmaps, plus LieGroups Layer 5A and AffineLieAlgebras in the scope section; all exist.
- Automatic checks: all passed. Dependency check: `depcheck: 160 roadmaps, 1111 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`. `Suggested.lean` elaborates with `sorry` as the only warning (5 declarations); `#check` types compared with the README, no binder lost.
- Overlap check: read LorentzianGeometry, SemiRiemannianFoundations, RepresentationTheory/LieGroups (with AdoIwasawa under it), AffineLieAlgebras; nothing shared except the compact semisimple case of 4.3, owned by LieGroups §7.4 (C04). No roadmap on main or open states double extensions, quadratic Lie algebras or oscillator algebras.
- Filed text: none found.
- Pull request text: title and description agree with the head; `metadata.toml` has `math.RA` and `core = true`; nothing changes outside the folder.

Source independence: 13 passages compared with 3 sources, none shared (the main source is in French and the statements are reformulated); the README has no locators, the source its layers rest on most is Medina–Revoy; contents compared with Medina–Revoy §§1–4: independent (Layers 3 and 4 are not in it, its §4 is not in the roadmap, and the order of Layers 0–2 is forced by the Needs of 1.2 and 2.2).

Research link: Layer 2 is the structure theorem of Medina and Revoy (1985), refined by Figueroa-O'Farrill and Stanciu (1996) for conformal field theory; Layer 3 is the equivalence of Benito, de-la-Concepción and Laliena (2017); the Lorentzian case is Medina (1985). Rests on the sources read, not on the README alone.

Scope: mainstream mathematics — Medina–Revoy, Ann. Sci. École Norm. Sup. (4) 18 (1985), read on Numdam; Benito–de-la-Concepción–Laliena, Linear Algebra Appl. 519 (2017) 296–326, and Medina, Tôhoku Math. J. 37 (1985) 405–421, both confirmed through their DOI records; Figueroa-O'Farrill–Stanciu, J. Math. Phys. 37 (1996).

## Filed text

Filed text: none found.

## Not verifiable

- Medina, *Groupes de Lie munis de métriques bi-invariantes* (the primary source of 2.3): the journal's page offered no file to the sources service; the classification was checked by my own argument and against the statement in Medina–Revoy §3.3.
- O'Neill, Chapter 11, and Milnor (Layer 4): not openly available; 4.1–4.4 were checked by computation only.
- Cahen–Wallach, Favre–Santharoubane, Atiyah–Bott, Goldman, Witten: cited in the Summary for context only; not opened.

## Source issues

- none

## For the human reviewers

- none
