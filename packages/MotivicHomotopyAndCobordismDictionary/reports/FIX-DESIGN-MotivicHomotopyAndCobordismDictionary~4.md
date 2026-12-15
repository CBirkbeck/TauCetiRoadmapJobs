# FIX-DESIGN-MotivicHomotopyAndCobordismDictionary~4

This report covers the repair of `REV-DESIGN-MotivicHomotopyAndCobordismDictionary~3` (review of 5ad79ba).
The files changed are `packages/MotivicHomotopyAndCobordismDictionary/design/README.md`,
`packages/MotivicHomotopyAndCobordismDictionary/design/plan.json` and
`packages/MotivicHomotopyAndCobordismDictionary/sources.toml`. Each claim was checked against the source
text at its locator and against the cited roadmaps on main (b2acf25) before it was repaired. Source
line numbers below refer to the operator's cached extractions.

## F01 (P2) — applied

4.3: i_N forgets the last coordinate, and the stabilisation Q ↦ O ⊕ Q (new coordinate first)
commutes strictly. Direct sums use PPR08's run system Gr(n, rn), which is cofinal for n ≥ 1, and
they are strictly compatible, associative and unital. 10.1 uses Th(O ⊕ γ_n^∨). New Checks give the
reviewer's witnesses and the base point.

Evidence and scope of the repair:

- The reviewer's computations hold. With Q ↦ Q ⊕ O, the composites Gr(0, 0) → Gr(1, 2) kill e₂ (via
  Gr(1, 1)) and e₁ (via Gr(0, 1)). The block sum fails for n = m = N = M = 1, with kernels ⟨e₃⟩ and
  ⟨e₂⟩. I also checked the reviewer's argument that no choice of coordinate projections j(N) works
  for the block sum.
- Stabilisation with the new coordinate first: both composites Gr(n, N) → Gr(n + 1, 2 + N) send q to
  (a, v, b) ↦ (a, q(v)). This is the reviewer's first part, applied as suggested.
- Direct sum, applied differently from the reviewer's homotopy option. I took the option the review
  names as its alternative, PPR08's system, so that "strictly commuting diagrams of schemes" becomes
  true. PPR08 §2.1 (pp. 8–9; PPR08 lines 310–340) takes n-planes in (𝔸^m)^n, with the transitions
  𝔸^m × 0 ⊂ 𝔸^(m+1) in each copy and products V × W. Transposing the grid gives r consecutive runs
  of n coordinates. Then:
  - The transition from r to r + 1 forgets the last run, so it equals n of the i_N, and the system
    is a cofinal subsequence of the standard one with no reordering.
  - The direct sum through O^(r(n+m)) = ⊕_j (O^n ⊕ O^m) commutes strictly with these transitions.
    It is strictly associative ((n, m, l): both bracketings give run j = (n, m, l)) and strictly
    unital (n = 0: the identity of O^(rm)).
  - For n = 0 every term is S.
  - Passing to colimits uses 3.2 (i)–(ii): products and filtered colimits are computed in presheaves.
    It also uses 3.3 (ii) for ∧.
- Consequences. 10.1's first Check (unit isomorphism) now holds strictly. With runs the rank-0
  identification is the identity, so it needs no "up to homotopy" proviso. 10.1 (ii) is unchanged and
  true: the image of Gr(0, N) under Q ↦ O ⊕ Q is the quotient onto e₁, the image of ℙ⁰ = Gr(1, 1).
  4.3 (iii) now reads O ⊕ γ_n.
- Pattern sweep. I checked every use of the transitions, the stabilisation and the direct sum:
  - 8.2 (ii) (linear inclusions of projective spaces) and 10.2 (iii) (restrictions K_i(ℙ^(N+1)) →
    K_i(ℙ^N)) need only i_N* γ = γ, which still holds.
  - 10.1's second Check (n-fold stabilisation of the base point gives T^∧n) holds with the new
    summand first.
  - The regular-base comparison with SchemeKTheoryOperations §6.9 is unaffected, since the colimit
    is the same.
- 4.1 now fixes the coordinates ℙ¹ = Proj ℤ[x, y], ∞ = [1 : 0] and 0 = [0 : 1], as 9.1 already did.
  Then 4.3's base-point Check can show that the base point of ℙ¹ ⊂ ℙ^∞ is ∞.
- Plan: the 4.3 statement and API follow the README, with two new tests (`conventions_forced`,
  `base_point`). The 4.1 and 10.1 statements follow too. The manifest PPR08 locator now reads §2.1
  (pp. 8–9) and §1.2, with `cited_for` 4.3.

## C01 (small correction) — applied

Planned §4.21 (contracts and plan gap): "then on the localization, since §4.6's 𝔸¹ kernel is a
tensor ideal (CD19 Definition 5.2.16, p. 190)" → "then on the 𝔸¹-localization of CD19 Definition
5.2.16 (p. 190), since §4.6's 𝔸¹ kernel is a tensor ideal". CD19 line 8915, under running head 190,
defines only the localization. §4.6 on main states the tensor ideal.

## C02 (small correction) — applied

Planned §4.21: "since R(1) is compact" → "− ⊗ R(1) sends each compact generator M(X) of §4.6 to a
compact object, a direct summand of M(X × 𝔾_m)[−1] by §4.12 and M(X) ⊗ M(Y) ≃ M(X × Y) (§4.6), so
its right adjoint preserves colimits". The plan gap and the Layer 11 bullet follow.

Evidence: §4.12 on main states M(𝔾_m) ≃ R ⊕ R(1)[1] over any field.

## N01 (format note) — applied

- 12.2, References, manifest and plan: Voe02 §2 "p. 373" → "p. 372". SH^eff is recalled at Voe02
  line 80, under running head 372 (line 47).
- 3.1, References, manifest and plan: BH21 Proposition A.2 "p. 104" → "pp. 103–104". It begins at
  line 5236, on p. 103, and the paragraph after it is on p. 104 (line 5238).

## N02 (format note) — not actionable in this package: the renumbering falls to whichever of the two changes merges second, and main's ids .7 and .8 stay right here

No edit. The note confirms that .7 and .8 are the next free ids on main (the layer ends at
§E5:presentability.6). The review accepts the earlier answer and does not reopen it.

## N03 (format note) — applied

"a section this roadmap adds" is dropped from the Layer 11 and Layer 12 openings, both Scope
bullets, both contract headings and the plan summary. For example, "MotivesAndAlgebraicCycles
§4.21, at the end of that roadmap's Layer 4, supplies:". The planned statements stay in full in the
contracts for the package stage.

## Questions for the author

- 10.1 (iii) and the identification with PPR08. This is partly answered in the text. 10.1 (iii) now
  says that both identifications are the zigzag ℙ¹ → ℙ¹/(ℙ¹ ∖ 0) ← 𝔸¹/(𝔸¹ ∖ 0) of the standard
  covering (PPR08 §1.2, p. 3; PPR08 lines 115–118). It also says that both point ℙ¹ ⊂ ℙ^∞ at
  ℙ⁰ = ∞: PPR08 line 98 (base point g₁ = ℙ⁰), and the new 4.3 Check computing ℙ⁰ = [1 : 0].
  - What is not settled from the texts is the sign of the chart coordinate on ℙ¹ ∖ ∞, either x/y
    or −x/y. PPR08 does not write it. The two choices differ by t ↦ −t on T, that is by ⟨−1⟩.
  - I added no claim that ⟨−1⟩ acts trivially on MGL-cohomology: no cached source states it with a
    locator. This remains for the author, either as that cited fact or as the reviewer's weaker
    wording.
- ARO20 Remark 2.2 and the generality of f̃₀E ≃ f₀(τ_(≥0)E). This was not taken up. The Check in 12.3
  already cites Bac17 Proposition 4 first for the perfect-field statement, and ARO20 only alongside.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| planned §4.21 (C01, C02) | MotivesAndAlgebraicCycles §4.6 | yes, on main (b2acf25) | yes | tensor ideal ("the 𝔸¹ kernel is a tensor ideal"), M(X) ⊗ M(Y) ≃ M(X×Y), compact generation by the M(X) |
| planned §4.21 (C02) | MotivesAndAlgebraicCycles §4.12 | yes | yes | "Construct M(𝔾_m)≃R⊕R(1)[1] … over any field" |
| planned §4.21 | MotivesAndAlgebraicCycles §4.9 | yes | yes | cancellation on compact objects (unchanged citation) |
| Layer 11 opening | MotivesAndAlgebraicCycles §4.6, §4.9, §4.12, §4.21 | §4.6, §4.9, §4.12 yes; §4.21 planned (Layer 4 ends at §4.20) | yes / as planned | §4.21 is the planned gap `big-DM-enhancement` |
| Scope (two bullets) | MotivesAndAlgebraicCycles §4.21; EnhancedDerivedSheaves §§E5:presentability.7–.8 | planned (layers end at §4.20 and §E5:presentability.6) | as planned | wording only (N03) |
| 4.3 | SchemeAndStackFoundations §4.14 | yes | yes | unchanged citation of a changed section |

## Adversarial pass (statements added or changed)

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 4.3 stabilisation commutes (new) | general q; n = 0, N = 0 | both composites (a, v, b) ↦ (a, q(v)); n = N = 0: both kill e₂, quotient e₁ ↦ 1 | holds | added |
| 4.3 old stabilisation Q ⊕ O (negative control) | n = 0, N = 0 | kills e₂ via Gr(1, 1), kills e₁ via Gr(0, 1) | fails, so it is a Check | Check added |
| 4.3 run-system direct sum commutes (new) | n = m = 1, r = 1 → 2; general r | both composites into Gr(2, 4) send e₁, e₂ to the basis and kill e₃, e₄; in general the last run is killed on both sides | holds | added |
| 4.3 old block sum (negative control) | n = m = N = M = 1 | kernels ⟨e₃⟩ and ⟨e₂⟩ in Gr(2, 3) | fails, so it is a Check | Check added |
| 4.3 cofinality | n = 2, r = 1 → 2; n = 0 | Gr(2, 2) → Gr(2, 4) = i₃ ∘ i₂; n = 0: Gr(0, 0) constant, colim S = colim_N Gr(0, N) | holds; n = 0 stated separately | added |
| 4.3 associativity, unit | (n, m, l) = (1, 1, 1), r = 2; n = 0 | run j of O^(6) = (e of n, e of m, e of l) in both bracketings; O^0 ⊕ O^(rm) = O^(rm) identity | strict | added |
| 4.3 colimits of products | Gr(1, ∞) × Gr(1, ∞) | colim_(r,s) Gr(1, r) × Gr(1, s) = colim_r (diagonal cofinal); objectwise in presheaves (3.2 (i)–(ii)) | holds | added |
| 4.3 (iii) pullback O ⊕ γ_n | n = 0 at the base point | pullback of γ₁ to the base point is O = O ⊕ γ₀ | holds | reworded |
| 4.3 base point (new Check) | ℙ¹ = Gr(1, 2) | stabilisation of Gr(0, 1): e₁ ↦ 1, e₂ ↦ 0 = [1 : 0] = ∞; forgetting the first coordinate: [0 : 1] = 0 | holds | Check added |
| 4.1 coordinates | x vanishing at 0 (9.1) | 0 = [0 : 1], ∞ = [1 : 0], as in 9.1; the Conventions swap witness [x : y] ↦ [y : x] still exchanges them | consistent | added |
| 10.1 bonding Th(O ⊕ γ_n^∨) | n = 0 | 4.2 (ii) with X = S, V = O: T ∧ S⁰ = T → Th(γ₁^∨), fibre inclusion over ℙ⁰ = 10.1 (ii) | holds | reworded |
| 10.1 Check 1 (unit) | m arbitrary, r ≥ 1 | Gr(0, 0) × Gr(m, rm) → Gr(m, rm) is the identity, so S⁰ ∧ Th(γ_m^∨) → Th(γ_m^∨) is the unit isomorphism | holds strictly | none |
| 10.1 (iii) clause (new) | PPR08 p. 3 | PPR08 lines 98, 115–118: base point g₁ = ℙ⁰ and the canonical-covering zigzag; README 4.1 (i) the same zigzag | holds; chart sign open (Questions) | reworded |
| §4.21 C01 | CD19 Def. 5.2.16 | line 8915: D^eff_A¹(A) = D(A)[W_A¹⁻¹], no tensor statement; §4.6 states the tensor ideal | holds | reworded |
| §4.21 C02 | X = Spec k; R = 0; general X | R(1) summand of M(𝔾_m)[−1]; all zero for R = 0; M(X)(1) summand of M(X × 𝔾_m)[−1], compact; Map(c, G colim dᵢ) = colim Map(Fc, dᵢ) = Map(c, colim G dᵢ) | holds | reworded |
| N01 pages | Voe02 lines 47, 80; BH21 lines 5236–5238 | SH^eff on p. 372; Proposition A.2 from p. 103 to p. 104 | holds | reworded |

## Checks

- **Dependency check** (`gate --candidate packages/MotivicHomotopyAndCobordismDictionary/design/README.md
  --only MotivicHomotopyAndCobordismDictionary --order merge-order/ORDER.txt --content <content checkout
  of main>`), exit 0:

      candidate: MotivicHomotopyAndCobordismDictionary is not in the merge order yet; checked as if placed after FluidInterfacesAndBoundaryLayersDictionary (the intake inserts it when its design is accepted)
      depcheck: 34 roadmaps, 131 edges, 0 problem(s)

  There is no UPWARD and no CYCLE line. The edge count is unchanged (131). The roadmap count moved
  from 33 to 34 with the corpus, not with this change.
- **Plan validator** (the worker's `tauceti_roadmap_worker.lanes.design` `validate_plan`, run on
  `design/plan.json` against `design/README.md`): `[]`. The summary reads "design of
  MotivicHomotopyAndCobordismDictionary: 13 layers, 37 targets, 131 tests, 3 gaps (3 for suppliers)".
  `plan.json` keeps its `indent=2` layout with a trailing newline (checked by round trip).
- **Citation resolver** (`roadmaps resolve`): the only lead is "MotivesAndAlgebraicCycles §4.21", the
  section planned under gap `big-DM-enhancement`. Layer 4 on main ends at §4.20. No Lean name is
  unresolved.
- **Lean**: not applicable. A design has no `Suggested.lean`, so no `#check` pass or elaboration was
  run.
- **Form**: no README line is longer than 101 characters. Every reflow was word-identical, checked by
  a word diff. A grep for LaTeX delimiters, "must provide", `gap:`, `TODO`, process words and
  absolute paths finds nothing in the three files.
- **Manifest**: `sources.toml` parses with `tomllib` (28 sources). No source was fetched or added.

## Ownership against open work

The repair adds no construction. The run system is a presentation of 4.3's own infinite
Grassmannians, which this roadmap owns over a general Noetherian base. The regular-base form stays
SchemeKTheoryOperations §6.9's, as before. The other repairs change wording and locators of planned
supplier sections whose owners are unchanged.

## For the maintainer

- **4.3 conventions.** The transitions, stabilisation and direct sums now carry explicit coordinate
  conventions, and the direct sums use PPR08's run system. No name that another roadmap cites has
  changed, and no gap slug or id has changed.
- **Planned §4.21 (gap `big-DM-enhancement`).** The tensor-ideal locator is reattached and the
  full-faithfulness derivation names §4.12 and §4.6. The package stage should copy the contract text
  as it now stands.
- **Id clash with pull request 5451.** This is unchanged from earlier rounds: EnhancedDerivedSheaves
  §§E5:presentability.7–.8 are also used there for other content, and the second to merge renumbers.
