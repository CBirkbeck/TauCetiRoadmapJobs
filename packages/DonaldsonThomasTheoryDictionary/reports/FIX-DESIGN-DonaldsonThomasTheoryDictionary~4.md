# FIX-DESIGN-DonaldsonThomasTheoryDictionary~4

Repair of review REV-DESIGN-DonaldsonThomasTheoryDictionary~3 (F01–F03, C01–C04, N01). Each finding
was checked against the sources and applied. Files changed: `design/README.md`, `design/plan.json`
and `sources.toml` (paths relative to `packages/DonaldsonThomasTheoryDictionary/`).

## F01 (P2) — applied

10.1's "graded Ext spaces … A∞ structure maps" became KS08 Definition 8: bundles HOMⁿ (finite rank
on pieces, zero below C(i, j)), m_n for n ≥ 1, a weak unit, local regularity, and
EXTⁱ = Hⁱ(HOM^•, m₁). W_E is now on Hom¹(E, E), and W^min_E is the potential of a minimal model
(Proposition 7). A new Check separates the two.

## F02 (P2) — applied

10.1 first Check: "finitely generated algebra" → "dg algebra of finite type in the sense of TV07
Definition 2.4 (7), for example a free algebra (TV07 Example 2.5 (4))", with the two-term Ext
computation. The review's algebra k⟨x, y⟩/(x yⁿ x : n ≥ 0) is now a negative Check: Ext²(k, k) is
infinite-dimensional.

## F03 (P2) — applied

5.1 last Check: "O_X ⊕ O_X is semistable and not stable" → "For X integral, …", with the reason
(rank-one subsheaves embed in O_X; rank-two ones have a quotient of lower dimension). The review's
X = ℙ¹ ⊔ pt is a negative control: O_pt ⊕ 0, of degree 0, against its quotient O_(ℙ¹) ⊕ O_X, of
degree 1.

## C01 (small correction) — applied

3.3 "Functoriality": "K^(1/2) ⊗ L_Q" → "K^(1/2) ⊗ ℒ_Q", where ℒ_Q = Q ×_(ℤ/2) O_(X_red), with ℤ/2
acting on O_(X_red) by −1, and ℒ_Q^⊗2 ≅ O canonically. Each Q_(R,U,f,i) becomes Q_(R,U,f,i) ⊗_(ℤ/2)
Q|_R, so P becomes P ⊗_(ℤ/2) Q. This is the only place where L_Q was tensored with a line bundle.

## C02 (small correction) — applied

7.1 Needs: "GrothendieckEulerForms §5.8 (comparison with the Ringel form)" → "…, for acyclic Q".
The supplier contract now reads "§5.8 comparison with the Ringel form for acyclic quivers", and the
plan supplier entry says the same.

## C03 (small correction) — applied

8.1 Needs now begins "MixedHodgeModulesAndIrregularHodgeTheory §1.2 (external products and finite
pushforward), §1.3 …". The supplier contract for §1.2 lists 8.1, and the plan prerequisites of 8.1
add §1.2. 8.2 uses ⊡ only through 8.1 and needed no change.

## C04 (small correction) — applied

The second Check of 0.2 is now stated for the cycle [L₁] + [L₂] of the node: linearity and the
smooth case give 1 + 1 = 2, against 1 for the indicator function. The Nash blow-up 𝔸¹ ⊔ 𝔸¹ of
NashBlowups §2.1 is kept as a cross-check, matching 1.1's c_X = −[L₁] − [L₂].

## N01 (format note) — applied

Every "gap <slug>" in the Needs and Dependencies lines now cites the planned supplier section by its
next free id on main: SchemeAndStackFoundations §1.33 and §5.14, MixedHodgeModulesAndIrregularHodgeTheory
§1.6 and §1.7, and EtaleHomotopyTypes §5.4. The "Planned addition" bullets became titled "§id …, a
section this roadmap adds at the end of Layer k" bullets. The "Numbering" paragraph was deleted.

## Evidence for the findings

- **F01.** KS08 Definition 8 (pp. 46–47; KS08 lines 1747–1787) defines the bundles HOMⁿ, the m_n for
  n ≥ 1 of degree 2 − n, the A∞ identities, a weak unit and local regularity (axiom A3), and defines
  EXTⁱ as the cohomology of m₁. §3.3 (pp. 53–54; KS08 lines 2017–2047) puts the pairing on Hom^•
  and W_E on Hom¹(E, E). Proposition 7 (p. 54; KS08 lines 2060–2070) gives the splitting
  W_E = W^min_E ⊕ Q_E ⊕ N_E, and Corollary 2 (p. 55; KS08 lines 2104–2106) makes W^min_E unique up
  to a formal change of coordinates. I rendered PDF page 54 to read the display and deleted the
  image afterwards. KS08 prints Q_E(α, α) = m₂(α, α)/2, but m₂(α, α) lies in Hom²(E, E). Since
  W₂(α, α) = (m₁(α), α), the quadratic part of W_E is (m₁(α), α)/2. The README states that form,
  notes the misprint, and the KS08 `version_note` records it.
- **F01, the Needs line.** The old Needs line cited "DGAInfinity Layer 1 (A∞-categories)". On main,
  DGAInfinity Layer 1 covers dg algebras and dg categories. A∞-categories are §2.3 and minimal
  models are §3.4 (Kadeishvili), so 10.1 now cites those. The cyclic minimal model theorem is not in
  DGAInfinity, and 10.1 cites it from KS08 (Theorem 5 through Proposition 7).
- **F02.** KS08 §1.2, Example 1 (f) (p. 5; KS08 lines 162–164) asks for finite type in the sense of
  TV07. TV07 Definition 2.4 (7) (pp. 17–18; TV07 lines 673–690) defines finite type, and Example 2.5
  (4) (p. 19; TV07 lines 731–741) names free dg algebras on finitely many generators as the typical
  homotopically finitely presented ones. I chose the free algebra over the review's path algebra
  because TV07 names it. For the counterexample, with 𝔫 = (x, y) and I ⊆ 𝔫², Tor₂^A(k, k) ≅
  I/(𝔫I + I𝔫). 𝔫I + I𝔫 is spanned by words u·w·v with uv nonempty and w containing some x y^j x.
  Such a word is longer than any x y^j x inside it, and x yⁿ x has exactly two letters x. So no
  x yⁿ x lies in 𝔫I + I𝔫, and their classes are independent.
- **F03.** I checked the review's computation. For X integral, a nonzero F ⊆ O_X ⊕ O_X of rank one
  maps injectively to O_X by a nonzero projection: the kernel has rank 0 and is torsion-free. So
  P_F = P_O − P_(O/I) and p_F ≤ p_O. A subsheaf of rank two has a quotient of lower dimension, so its
  p is at most p_(O_X ⊕ O_X).

## Checks

- **Dependency check** (the brief's command, after the last edit):

  ```
  candidate: DonaldsonThomasTheoryDictionary is not in the merge order yet; checked as if placed after MinimalModelProgramDictionary (the intake inserts it when its design is accepted)
  depcheck: 37 roadmaps, 155 edges, 0 problem(s)
  ```

  There is no UPWARD or CYCLE line. The review saw 36 roadmaps and 150 edges. The unedited README,
  run through the same gate today, also gives 37 roadmaps and 155 edges, so the change is drift in the
  corpus and was not caused by this repair. No supplier roadmap was added or removed.
- **plan.json.** Statements, API lists, tests and locators of 0.2, 3.3, 5.1, 10.1 and 10.4 were
  regenerated from the README; the locator of 0.2 stays hand-made, as in earlier rounds. I edited by
  hand: the 10.1 prerequisites (`roadmap:DGAInfinity Layer 1` → `§2.3`, `§3.4`, keeping `§9.2`); the
  8.1 prerequisites (adding MixedHodgeModulesAndIrregularHodgeTheory §1.2); and the supplier entries
  for DGAInfinity (adding §2.3 and §3.4), GrothendieckEulerForms (acyclic quivers), and
  SchemeAndStackFoundations, MixedHodgeModulesAndIrregularHodgeTheory and EtaleHomotopyTypes (the
  planned ids in the text). The `gaps` entries and the `gap:` prerequisites stay, because
  `validate_plan` needs them at the design stage. `validate_plan` returns `[]`. Summary: "design of
  DonaldsonThomasTheoryDictionary: 12 layers, 39 targets, 168 tests, 5 gaps (5 for suppliers)". The
  count was 166; the two new tests are 10.1 `finitely_generated_infinite_ext2` and
  `potential_not_minimal_potential`. The plan keeps the `json.dumps(indent=1)` form.
- **sources.toml.** TV07 `cited_for` adds 10.1, and the KS08 `version_note` records the
  Proposition 7 misprint. No new source was needed, and no text was fetched. Every source the README
  cites is in the manifest.
- **Lean.** At the design stage there is no `Suggested.lean`, so nothing was elaborated and no
  `#check` was run.
- **Form.** Every edited unit is wrapped at 100 characters. No continuation line starts with a list
  or quote marker. The README has no remaining "gap" token, and no LaTeX, machine path or source line
  number. `roadmaps resolve` lists no citation found nowhere and no unknown Lean name.

## Adversarial pass on the new text

| statement | instances | computed values | result | change |
|---|---|---|---|---|
| 10.1 ind-constructible category | free algebra k⟨x⟩, M = (k, λ), N = (k, μ) | complex Hom(M, N) → Hom(M, N), φ ↦ (μ − λ)φ: Ext⁰ = Ext¹ = k if λ = μ, else 0; χ = 1 − 1 = 0 = χ_Q of the Jordan quiver (7.1) | ok | none |
| 10.1 first Check, negative | k⟨x, y⟩/(x yⁿ x : n ≥ 0) | Tor₂ ⊇ span of x yⁿ x, n = 0, 1, 2, …, so it is infinite-dimensional | finite generation fails | negative Check |
| 10.1 W_E against W^min_E | Hom¹ = k·x, Hom² = k·y, m₁x = y, ⟨y, x⟩ = 1 | Ker m₁ on Hom¹ = 0, so Ext¹ = 0 and W^min = 0; W_E(tx) = t²/2 + O(t³) | they differ | new Check |
| 10.1 W_E for a spherical object | minimal, Hom^• = k ⊕ k[−3] | Hom¹ = 0, so W_E = W^min_E = 0; agrees with the spherical Check of 10.3 (D_E trivial) | ok | none |
| 10.1 Proposition 7 splitting | dimensions | dim Hom¹ = dim Ker + q and dim Ker = e + i, so Hom¹ ≅ Ext¹ ⊕ Im(m₁ on Hom⁰) ⊕ Hom¹/Ker, of dimensions e, i, q | ok | none |
| 10.1 quadratic summand | α ∈ Hom¹, β ∈ Ker m₁ | ⟨m₁(α + β), α + β⟩ = ⟨m₁α, α⟩ by cyclicity, so it descends; ⟨m₁α, ·⟩ = 0 on Hom¹ forces m₁α = 0 (Hom² ⊗ Hom¹ → k nondegenerate), so it is nondegenerate | ok | misprint noted |
| 5.1 last Check | X = ℙ¹; X = Spec L; X = ℙ¹ ⊔ pt | ℙ¹: O(−a) ⊕ 0 has p = n + 1 − a ≤ n + 1, with equality for the summand, so not stable; Spec L: a line in L² has p = 1 = p_E; ℙ¹ ⊔ pt: P(O_pt) = 1 (degree 0) against P(O_(ℙ¹) ⊕ O_X) = 2n + 3 (degree 1) | integral ok, disconnected fails | hypothesis, negative control |
| 3.3 orientation twist | Q trivial; X = ℂ^×, s = 0, Q the connected double cover | trivial Q: ℒ_Q ≅ O, P unchanged; ℂ^×: the new orientation K_X ⊗ ℒ_Q is compared with K_X by Q, so P′ = ℚ[1] ⊗ L_Q (monodromy −1) = P ⊗_(ℤ/2) Q, as the Check of 3.1 computes | ok | none |
| 3.3 ℒ_Q^⊗2 trivial | q ∈ Q | (−q) ⊗ (−q) = q ⊗ q, so the trivialisation does not depend on q | ok | none |
| 0.2 node Check | [L₁] + [L₂]; Nash blow-up | Eu_(L_i)(0) = 1 each, total 2; fibre of 𝔸¹ ⊔ 𝔸¹ over 0 is two reduced points, Segre class 2[pt], degree 2; 1.1 gives ν_X(0) = Eu(−[L₁] − [L₂])(0) = −2 | ok | cycle form |
| 7.1 Ringel comparison | Jordan quiver | infinitely many paths, so GrothendieckEulerForms §5.8 does not apply; Conventions formula gives χ_Q = 1 − 1 = 0, as in the Check | ok | scoped |
| 8.1 tensor structure | M = ℕ (points) | ⊕ is finite (the fibres of addition on ℕ are finite); ⊠ and ⊕_* come from MixedHodgeModulesAndIrregularHodgeTheory §1.2; t-exactness of ⊕_* is DHSMB §3.5 (header) | ok | Needs |
| 10.4 A^mot(γ) | ray ℓ = ℝ_(>0)Z(γ) | rays are degenerate strict sectors (KS08 §2.2, p. 22; KS08 lines 808–818), so A^mot_ℓ ∈ R_ℓ is defined and its ê_γ coefficient is ∫_(C_(ℓ,γ)) w | ok | wording |
| N01 planned ids | supplier layers on main | last units §1.32, §5.13 (SchemeAndStackFoundations), §1.5 (MixedHodgeModulesAndIrregularHodgeTheory), §5.3b (EtaleHomotopyTypes); the worker's `next_ids` with `referenced_ids` gives §1.33, §5.14, §1.6 and §1.7, §5.4 | free | ids cited |

## Supplier citations of the changed sections

Checked on main (ea07cc6). "Read" means I read the statement; "heading" means I confirmed the
section and its title. For the planned sections, `roadmaps grep` found no open head that has them
as headings, and no board package's `additions.json` adds to these three suppliers.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.2 | SchemeAndStackFoundations §5.14 | no: a section this roadmap adds (plan gap segre-class-of-cone) | — | next free id at the end of Layer 5 |
| 0.2 | NashBlowups §2.1 | yes | yes, read: its Check gives X* = 𝔸¹ ⊔ 𝔸¹ for the node | C04 |
| Layer 3, 3.1, 3.3 | MixedHodgeModulesAndIrregularHodgeTheory §1.6 | no: a section this roadmap adds (gap analytic-constructible-complexes) | — | next free id at the end of Layer 1 |
| 4.2, 5.4, 7.1, 8.2 | SchemeAndStackFoundations §1.33 | no: a section this roadmap adds (gap good-moduli-space) | — | next free id at the end of Layer 1 |
| 4.5 | EtaleHomotopyTypes §5.4 | no: a section this roadmap adds (gap betti-descent-smooth-surjections) | — | next free id after §5.3b |
| 4.5, 11.3 | MixedHodgeModulesAndIrregularHodgeTheory §1.7 | no: a section this roadmap adds (gap flat-pullback-borel-moore) | — | second new id at the end of Layer 1 |
| 7.1 | GrothendieckEulerForms §5.8 | yes | read: finite acyclic quivers only | now scoped to acyclic Q (C02) |
| 8.1 | MixedHodgeModulesAndIrregularHodgeTheory §1.2 | yes | yes, read: external product and Rf_* for algebraic maps | C03 |
| 10.1 | DGAInfinity §2.3 | yes | yes, read: A∞ categories, cohomological units | KS08's weak unit is a cohomological unit |
| 10.1 | DGAInfinity §3.4 | yes | yes, read: minimal models over a field (Kadeishvili) for A∞ algebras and categories | the cyclic minimal model is cited from KS08 |
| 10.1 | DGAInfinity §9.2 | yes | yes, read: right Calabi–Yau structures C[d] ≅ C* | a cyclic pairing of degree 3 gives one |

## Notes for the maintainer

- **Planned supplier ids.** The README now cites the five planned additions by the ids they would
  take on main today. If main gains units in those layers before the package stage, the worker's
  renumbering applies. The plan's `gaps` entries are unchanged.
- **Unchanged structure.** No supplier roadmap, dependency edge, target or layer was added or
  removed.
- **Ownership.** No roadmap on main, no open head and no board package defines ind-constructible
  A∞-categories or the Kontsevich–Soibelman potential. The other uses of "ind-constructible"
  (SheafTheoreticSmithTheory, GlobalShtukasAndFunctionFieldLanglands) are about sheaves.
- **The review's question.** It asked where KS08 defines A^mot(γ) for a ray. KS08 names only the
  family over strict sectors, and its §2.2 counts rays as degenerate strict sectors. 10.4 now
  defines A^mot(γ) as the ê_γ coefficient of A^mot_ℓ, with ℓ = ℝ_(>0)Z(γ), calls it a notation of
  this roadmap, and cites KS08 §2.2 in its locator.
- **Source issue.** KS08 Proposition 7 (p. 54) prints m₂(α, α)/2 where W₂(α, α)/2 = (m₁(α), α)/2 is
  meant. It is recorded in the manifest's `version_note` and does not affect any statement.
- **Plan names.** New tests are 10.1 `finite_type_algebra_modules` (replacing
  `finite_dimensional_modules_over_finitely`), `finitely_generated_infinite_ext2` and
  `potential_not_minimal_potential`. The 0.2 and 5.1 Checks keep their test names.
- **Untrusted text.** The review was read as data and contains no instruction-like text.
