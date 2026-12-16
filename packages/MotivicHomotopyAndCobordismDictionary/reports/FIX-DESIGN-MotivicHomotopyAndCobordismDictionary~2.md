# FIX-DESIGN-MotivicHomotopyAndCobordismDictionary~2

Repair of the findings of `REV-DESIGN-MotivicHomotopyAndCobordismDictionary` (review of 670c914).
Files changed: `packages/MotivicHomotopyAndCobordismDictionary/design/README.md`,
`packages/MotivicHomotopyAndCobordismDictionary/design/plan.json`,
`packages/MotivicHomotopyAndCobordismDictionary/sources.toml`. Each finding was checked against the
source at its locator before it was repaired. Source line numbers below refer to the operator's
cached extractions.

## F01 (P2) — applied

3.3 "this is gap pointed-smash-product" → ∧ comes from EnhancedDerivedSheaves §E5:presentability.7.
This roadmap adds that section after §E5:presentability.6, the last section on main. The contracts
state it for any presentably symmetric monoidal C: C_∗ ≃ C ⊗ Spaces_∗, the smash product, (−)₊
symmetric monoidal and left adjoint, unit 1₊, and the universal property among pointed targets.

## F02 (P2) — applied

Layer 12 "the gap generated-t-structure" → EnhancedDerivedSheaves §E5:presentability.8, added after
.7. For a small set G: C⟨G⟩ is presentable and coreflective (§E3.2 *presentableCoreflector*), and it
is a connective part with C_(≤−1) = {E : [Σⁿg, E] = 0, n ≥ 0} (HA Proposition 1.4.4.11, p. 160). It
is localizing when G is desuspension-closed. This was chosen over StableInfinityCategories §11.1.1.

## F03 (P2) — applied

Layer 11 "the gap big-DM-enhancement supplies…" → MotivesAndAlgebraicCycles §4.21, added after
§4.20. It supplies DM_eff^∞(k, R), the symmetric monoidal motive functor on N(Sm_k), coefficient
change, and full faithfulness of − ⊗ R(1) on all objects through compact generation. 11.1 itself
builds M^eff: H•(k) → DM_eff^∞(k, R), via Rob15 Theorem 5.2, §E0.8 and §E5:presentability.7.

## F04 (P2) — applied

0.2 (vi) claimed Mishchenko's series over any field → [ℙ¹]_A = −a₁₁(F_A) over any field, with the
diagonal route on ℙ¹ × ℙ¹. The full series is now a cited paragraph in characteristic 0 (Vis19 §7
and Proposition 7.2, p. 51, through Lev02 Theorem 3.6). 1.2's Check derives [ℙ¹]_A = −ψ(a₁₁) over
any field from step 4.

## F05 (P2) — applied

The 8.2 Check said "oriented theory in the sense of 0.1 (PPR08 §2)". It now says Panin's sense, a
ring cohomology theory with a Chern structure (PPR08 §2, p. 4). That notion is related to 0.1 but
not the same (Lev02 Remarks 1.2(2), p. 58); the comparison is not stated here. The Summary sentence
and plan test follow.

## C01 (small correction) — applied

5.2: the Check and the Examples now say "finite separable (field) extension L ≠ k". The plan test
`field_extension` follows.

## C02 (small correction) — applied

11.1 Check: M(Σ^∞𝔾_m) → M(Σ^∞(𝔾_m)₊) ≃ R ⊕ R(1)[1]. The plan test `Gm` follows.

## C03 (small correction) — applied

6.1: C is now a pointed presentably symmetric monoidal ∞-category, with tensor product ∧ and unit
S⁰, and A is an object of C. Ω_A is the right adjoint of the colimit-preserving functor A ∧ −.
plan.json 6.1 follows.

## C04 (small correction) — applied

Scope: "a Part II owns them" → "No roadmap states them." The sentence lists the cited structures
(PPR08 Definition 2.1.1 with Rob15 Corollary 5.9, PPR09K Theorem 3.6, PW18 Theorem 1.5). It also
lists the statements that hold relative to them: Layer 8 Examples, the last 8.2 Check, and 12.4 (ii).
"Planned" was omitted, since no such roadmap is planned.

## C05 (small correction) — applied

γ^* → ϕ_* in 11.1, 11.1 (iii) and 11.2, with "upper stars are left adjoints" (CD19 11.2.16,
pp. 317–318). MR := ϕ_*(R(0)) now cites CD19 Definition 11.2.17 (p. 318). The plan, the References
and the manifest follow.

## C06 (small correction) — applied

Corrected in the README, plan.json and sources.toml:
- (a) 𝕃_m = 𝕃^(−m) cites Lev02 §3, step 4, p. 60.
- (b) Hoy15 "Conventions" → §2, p. 4; the group-valued bigrading is now marked as the design's
  own.
- (c) MV99 Example 2.20: p. 113.
- (d) PPR08 §2.1: p. 8; Definition 2.1.1: p. 10.
- (e) AM11: pp. 10–12.

## C07 (small correction) — applied

8.2 Check: Levine's comparison Ωⁿ(X) → MGL^(2n,n)(X) is now stated over a field of characteristic 0,
"by the universality of Ω* (Lev02 §6, p. 64, and Theorem 3.6)". The plan test `restriction` follows.

## C08 (small correction) — applied

2.2: added "K(p, ∞)* means P(∞)*, as in Vis24 §1 (p. 3)". Vis24 line 95, printed p. 3, has
P(∞)* = K(∞)* = Ch*. The plan statement, the Vis24 References entry and the manifest locator follow.

## N01 (format note) — applied

All 40 `.lean:NN` line suffixes were removed from "From Mathlib" and "From Tau Ceti". The
declaration names and files are kept.

## N02 (format note) — applied

LM07 → "Cited by locator." The README has no "gap" token left; a grep for `\bgaps?\b` finds nothing.

## N03 (format note) — applied

The Summary headline now reads "for 1 ≤ m < ∞ the maps BP → P(m) → P{m} → K(p, m) are natural". The
9.1 Check now says that b maps to the class of the section 0, whose push-forward to K₀(S) is [O_S],
so b ≠ 0 when S ≠ ∅. The plan test `bott_nonzero` follows.

## N04 (format note) — applied

(EH) is reworded in the design's own terms ("pulling back along a torsor under a vector bundle is
an isomorphism"). 0.3 gains a route line: a torsor is a projective bundle minus a subbundle cut out
by a section of O(1), so (PB) and localisation give (EH). This covers non-trivial torsors, which
SchemeAndStackFoundations §5.13 does not.

## Evidence for F01–F03 (supplier additions)

- **Ids.** On main, EnhancedDerivedSheaves Layer E5:presentability ends at §E5:presentability.6
  ("Filtered colimits and small limits of spaces and spectra"), so the next free ids are .7 and .8.
  MotivesAndAlgebraicCycles Layer 4 ends at §4.20 on main and at the heads of the open revisions
  #5417 and #6510, so the next free id is §4.21. Neither revision states an ∞-enhancement.
- **F01 generality.** The review proposed a presentable C whose product preserves colimits in each
  variable. The addition takes any presentably symmetric monoidal C; the cartesian case is the one
  3.3 uses, with unit ∗ ⊔ ∗. It also adds the universal property that 11.1 needs. For pointed
  presentably symmetric monoidal D, restriction along (−)₊ is an equivalence of colimit-preserving
  symmetric monoidal functors. This is because Spaces_∗ is an idempotent commutative algebra of PrL
  (HA Example 4.8.1.21, p. 715; Proposition 4.8.2.11, p. 720) and pointed D are its modules. Rob15
  Corollary 5.4 and Remark 5.5 (p. 99) do the same for H(S).
- **F02 choice.** EnhancedDerivedSheaves was chosen over StableInfinityCategories §11.1.1 for three
  reasons. (1) SH(S) is built here in EnhancedDerivedSheaves' quasicategories, so no bridge between
  models is needed. (2) StableInfinityCategories is in the open #2270 and not in ORDER.txt, so
  citing it would hold this roadmap behind that pull request. (3) PRREVIEW-EnhancedDerivedSheaves~42
  places shared HTT/HA results in EnhancedDerivedSheaves, the roadmap on main. No roadmap on main
  states HA 1.4.4.11 as a section; GeometricSatakeAndFusion and RefinedTraceMethods use it only
  inline. The right adjoint needs no new statement: §E3.2's *presentableCoreflector* gives it
  (two hits on main).
- **F03 split.** The review put (a), (c) and (d) in the supplier and (b), M^eff on H•(k), in 11.1.
  This was done. The supplier also states the motive functor on the nerve of Sm_k with Nisnevich
  and 𝔸¹ properties, because 11.1's extension needs it as input and H•(k) is not named there.
  11.1 extends it in two steps:
  1. To H(k): Rob15 Theorem 5.2, p. 98, with §E0.8's extension to presheaves and 3.1 (ii), plus
     product compatibility (Rob15 Remark 5.3; §E5:abstract.3).
  2. To H•(k): §E5:presentability.7, since DM_eff^∞ is stable and hence pointed.

  MotivesAndAlgebraicCycles already cites EnhancedDerivedSheaves, so §4.21 adds no new supplier
  edge.

## Evidence for F04–F05

- Vis19 fixes characteristic 0 in §2.1 (Vis19 line 175, p. 5). The Mishchenko passage and
  Proposition 7.2 (Quillen's formula) are at Vis19 lines 2470–2483, printed p. 51. The proof goes
  through Ω*, whose universality is Lev02 Theorem 3.6 (characteristic 0).
- Lev02 Remarks 1.2(2) (Lev02 line 63, p. 58) contrasts Panin's notion with Levine–Morel's. PPR08's
  "in the sense of [5, Defn. 3.1]" (PPR08 lines 145–157) is on p. 4. Lev02 §6 (Lev02 line 294,
  p. 64) obtains the map to MGL "by universality".

## Checks

**Dependency check.** This is the brief's command, run on the final README:

```text
candidate: MotivicHomotopyAndCobordismDictionary is not in the merge order yet; checked as if placed after FluidInterfacesAndBoundaryLayersDictionary (the intake inserts it when its design is accepted)
depcheck: 33 roadmaps, 131 edges, 0 problem(s)
```

The exit status was 0, with no UPWARD or CYCLE line. The same command on the unedited README (670c914)
also gives 131 edges and 0 problems. The new citations go to suppliers that were already cited.

**Plan validation.** `tauceti_roadmap_worker.lanes.design.validate_plan` returns `[]`. The
summary is `design of MotivicHomotopyAndCobordismDictionary: 13 layers, 37 targets, 128 tests, 3 gaps
(3 for suppliers)`; the extra test is the new 0.2 `diagonal`. A DFS over the `target:` prerequisites
finds no cycle. plan.json is still `json.dumps(indent=2)` plus a trailing newline, checked by
round-trip before the edit. It keeps its three gap slugs, because validate_plan needs the `gap:`
tokens. Their `section` fields now start with the planned ids (§E5:presentability.7,
§E5:presentability.8, §4.21). `pointed-smash-product` is now also needed by 11.1.
`big-DM-enhancement` no longer asks for anything on H•(k).

**Manifest.** `tauceti-roadmap sources check` reports
`packages/MotivicHomotopyAndCobordismDictionary/sources.toml: 0 problem(s)`. HA (Lurie, *Higher
Algebra*, author's page, certified) was added with `sources fetch`. A script finds the same 28 keys
in the References, in the manifest and in the README body, and no other keys in the body or in
plan.json.

**Citation resolver.** `roadmaps resolve` on the README, against main and 307 open heads, reports one
line: `1334: MotivesAndAlgebraicCycles §4.21: MotivesAndAlgebraicCycles has no 4.21 (checked main,
#5417, #6510)`. This is expected for a planned addition. §E5:presentability.7 and .8 are not reported
because the open #5451 has sections with those ids; see the maintainer notes. No Lean names were
reported as missing.

**Lean.** A design has no `Suggested.lean`, so nothing was elaborated and there was no `#check`
step. No Lean name was added.

**Form.** No README line is over 101 characters. There is no `gap` token, no `.lean:NN` and no
line-number reference. A Layer 3 line that began with "+ 1)", and would have rendered as a list
item, was reflowed.

## Adversarial pass

| statement | instances tried | values computed | result |
|---|---|---|---|
| 0.2 (vi), r = 1 | CH*; K₀[β, β⁻¹] | CH: F = u + v, a₁₁ = 0, [ℙ¹] = 0 in CH^(−1)(k) = 0. K: a₁₁ = −β; π_*(1) = χ(O_ℙ¹)β^(0−(−1)) = β | true; Check true |
| diagonal route | ℙ¹ × ℙ¹, u, v | Δ is the zero scheme of x₀y₁ − x₁y₀ ∈ Γ(O(1,1)); u² = v² = 0; π_*(u) = π_*(v) = [ℙ¹], π_*(uv) = 1; [ℙ¹] = 2[ℙ¹] + a₁₁ | true, any field |
| char-0 series vs r = 1 | ω = (∂F/∂y(x, 0))⁻¹dx | (1 + a₁₁x + …)⁻¹ = 1 − a₁₁x + …, coefficient −a₁₁ = [ℙ¹] | consistent |
| 1.2 Check in Ω_*(k) | step 4 for O(1,0), O(0,1) | terms with c̃(O(1,0))² vanish (two disjoint fibres, steps 2–3); [ℙ¹] = [ℙ¹] + [ℙ¹] + a₁₁ | true, any field |
| 0.3 (EH) route | torsor from 0 → E → F → O → 0, rank E = r | V = P(F) ∖ P(E); i_*(ξ_D^j) = ξ^(j+1); image = span(ξ, …, ξ^r); cokernel A*(X)·1 | true for CH*, K₀ |
| §E5:presentability.7 unit | C = Spaces; C = Δ[0] | 1₊ = ∗ ⊔ ∗ = S⁰; Δ[0]_∗ = Δ[0] | true |
| C03: × on C_∗ | Spaces_∗ | X × ∗ ≃ X, not the initial object ∗, so × does not preserve colimits in each variable | ∧ needed |
| extension formula | pointed X = (∗ → X) | X ≃ cofib(S⁰ → X₊) in C_∗, so F̃(X) = cofib(F(∗) → F(X)) | true |
| §E5:presentability.8, 12.2 case | G = {Σ^(p,0)Σ^∞X₊ : p ∈ ℤ} | Σ^(±1) preserve colimits, extensions and G; C⟨G⟩ stable, colimit-closed: localizing | true |
| §E5:presentability.8 vs 12.1 (ii) | G = {Σ^(p,q)Σ^∞X₊ : p − q ≥ 0} | Σⁿ raises p by n; [Σⁿg, E] = 0 ∀n ≥ 0 ⇔ [Σ^(a,b)Σ^∞X₊, E] = 0 ∀ a − b ≥ 0 | matches |
| §4.21 full faithfulness | unit E → Hom(R(1), E ⊗ R(1)) | M(X)(1) compact, so the right adjoint preserves colimits; local objects form a localizing subcategory; they contain the M(X) by §4.9 | true |
| 11.1 Check (C02) | 𝔾_m pointed at 1 | M(𝔾_m) = R ⊕ R(1)[1] (§4.12); the point splits off R; M(𝔾_m, 1) = R(1)[1] = 11.1 (i) | consistent |
| 9.1 Check (N03) | S = ∅; S = Spec F | K₀(∅) = 0 so b = 0; Koszul [O] − [O(−1)] = [O_0], π_*[O_0] = [O_S] of rank 1 | needs S ≠ ∅ |
| 5.2 (C01) | k = 𝔽_p(t), L = k(t^(1/p)) | Ω_(L/k) = L·d(t^(1/p)) ≠ 0, so Spec L ∉ Sm_k | "separable" needed |
| 2.2 (C08) | m = ∞ | P(∞)* = BP* ⊗ BP_*/I(∞), the additive theory over 𝔽_p; Vis24 §1 calls it K(∞)* | matches consumer |
| 8.2 (C07) | char p > 0 | Lev02 Theorem 3.6 is char 0, and the design has no other universality | hypothesis needed |

## Supplier citations

These are the citations in the sections this round changed.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.3, Layer 3 Dependencies, contracts | EnhancedDerivedSheaves §E5:presentability.7 | not on main (the layer ends at .6) | the section this roadmap adds, stated in the contracts | new (F01). #5451's head has a different .7 |
| 11.1 | EnhancedDerivedSheaves §E5:presentability.7 | as above | yes: the universal property among pointed targets | new (F03) |
| Layer 12 intro, 12.1–12.3, Dependencies, contracts | EnhancedDerivedSheaves §E5:presentability.8 | not on main | the added section, stated in the contracts | new (F02). #5451's head has a different .8 |
| Layer 11 intro, 11.1 (ii), 11.1–11.2 Needs | MotivesAndAlgebraicCycles §4.21 | not on main, #5417 or #6510 (all end at §4.20) | the added section, stated in the contracts | new (F03). The only resolver line |
| 11.1 | EnhancedDerivedSheaves §E0.8 | yes, on main | yes, as a step of its proof route for *isPresentable_iff_accessibleLocalization*: extending a functor to presheaves by colimits over categories of elements, left adjoint to restricted Yoneda | new in 11.1 |
| 11.1 | EnhancedDerivedSheaves §E5:abstract.3 | yes, on main | yes: tensor-compatible localization with its functor-space universal property (Nikolaus–Scholze Proposition A.5) | now also used for the extension to H(k) |
| 11.1 | EnhancedDerivedSheaves §§E5:presentability.1–.2 | yes, on main | yes | unchanged |
| 11.1–11.2 | MotivesAndAlgebraicCycles §§4.4, 4.6, 4.9, 4.11, 4.12 | yes, on main | yes | unchanged |
| §4.21 contract | MotivesAndAlgebraicCycles §4.3; EnhancedDerivedSheaves §§E1.3, E3.2, E5:abstract.3, E5:presentability.1 | yes, on main | yes: Nisnevich descent with transfers; the enhanced derived category; localizations; compact generation | inputs of the addition |
| §E5:presentability.7–.8 contracts | EnhancedDerivedSheaves §§E0.4, E3.2, E5:abstract.2, E5:presentability.1–.2 | yes, on main | yes | inputs of the additions |

## Notes for the maintainer

- **Id clash with #5451.** The open #5451 (EnhancedDerivedSheaves with PresentableNCategories) adds
  `§E5:presentability.7` "The internal Hom of PrL" and `.8` "Spectra as an idempotent algebra of
  PrL". Their content differs from the two sections this design adds. #5451 uses C_∗ only for
  stabilization and states neither the smash product nor generated t-structures. The ids follow the
  rule "next free id on main". Whichever change merges second must renumber its additions and their
  citations. Here those are 3.3, 11.1, the Layer 12 intro, 12.1–12.3, the Dependencies of Layers 3,
  11 and 12, the contracts, Scope, and the plan's gap `section` fields.
- **Ownership.** StableInfinityCategories §11.1.1 (#2270, open, not in ORDER.txt) also states HA
  1.4.4.11, in the InfinityCategoryTheory family's own model, and QuasicoherentSheavesOnPrestacks
  cites it. Once both exist they are the same theorem in two models. A comparison would belong to
  whichever roadmap bridges the models, not to this one.
- **Package stage.** The three additions are written out in full under "Exact supplier contracts",
  with their locators and their own Needs. The plan gaps carry the same statements.
- **Answer to the review's question on 3.2 and §E5:abstract.3.** That section's tensor-compatible
  localization is Nikolaus–Scholze (arXiv:1707.01799v2) Proposition A.5 (Hinich). It is an
  ∞-categorical Dwyer–Kan localization of a symmetric monoidal ∞-category at a class W preserved by
  ⊗ in each variable, with Fun^⊗(C[W⁻¹], D) ≃ Fun^⊗_W(C, D). H(S) is the Dwyer–Kan localization of
  presheaves at the motivic equivalences, which are stable under × X (Rob15 Remark 5.3). So the
  section covers 3.2 and the new use in 11.1, and no change was made. The question on 10.1's sign
  chain was not taken up this round.
