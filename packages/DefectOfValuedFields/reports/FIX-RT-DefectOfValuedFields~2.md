# FIX-RT-DefectOfValuedFields~2: repair of red-team round 2 (passes a and b)

Reviews settled: `RT-DefectOfValuedFields~2a` (F01; C01; N01) and `RT-DefectOfValuedFields~2b`
(no finding; C01, C02; N01, N02). No two items overlap: ~2a/C01 and ~2b/C01 are about different
*Needs:* lines (§3.4, and §§9.1, 9.3). All seven are applied. Files changed:
`packages/DefectOfValuedFields/README.md` and `packages/DefectOfValuedFields/sources.toml`.
`Suggested.lean`, `metadata.toml` and `design/plan.json` are unchanged: the new statement is a
README target, not a headline, and no supplier gap is needed.

## RT-DefectOfValuedFields~2a/F01 (P2) — applied

Old: §4.1's second-bullet route used "a finite extension of the complete `K̂`" with nothing behind
it. New: a last §4.1 bullet, **Finite-dimensional spaces over a complete field**: a vector-space
form (`V ≠ K`, any height), a field form (every prolongation, trivial `V` included), route,
locators, Mathlib's height-one case, a Check. The second bullet cites it.

Verified first. The step is used at the generality of Layer 4 (KN line 232, proof of Lemma 2.3;
K11 line 550, Example 3.15; K10a line 1859). None of these gives an argument. The pinned Mathlib
has the fact only over a nontrivially normed field: `FiniteDimensional.complete`
(`Mathlib/Topology/Algebra/Module/FiniteDimension.lean` line 512, under
`[NontriviallyNormedField 𝕜] [CompleteSpace 𝕜]`). The pinned Tau Ceti has only the normed case:
`algebraicExtensionNormedField_completeSpace` in `TauCeti/NumberTheory/LocalField/FiniteExtension/Basic.lean`.
I found no owner by object on main or at the open heads (`roadmaps grep` for finite extensions of
complete fields, V-topologies, locally retrobounded fields and finite-dimensional Hausdorff spaces).
LocalFieldsRamificationPartII has completeness only in height one and for complete discretely
valued fields. Layer 4 owns "completions of valued fields of arbitrary height", so the statement is
this roadmap's. The scope list now says so.

The reviewer's route is correct, and I recomputed it. `B = ⋃_{v(c) > γ, c ≠ 0} cN′` contains
`c₀N′` for any `c₀` with `v(c₀) > γ`, which exists because `Γ_K ≠ 0`. `aB ⊆ B` for `a ∈ V`, since
`v(ac) ≥ v(c)`. If `λe ∈ B` with `v(λ) ≤ 0`, then `e = λ⁻¹(λe) ∈ B ⊆ N`, a contradiction.
Cofinality in the field form comes from `[Γ_L : Γ_K] ≤ [L : K]` (§1.1), not from the second bullet,
so there is no circularity. The new Check carries the reviewer's instances: the height-two
`ℚ(√a)((t))` and the negative control `ℚ` (7-adic) over the trivially valued `ℚ`.

Pattern: every other use of the fact (§§5.3–5.5, §9.1) already lists §4.1 in its *Needs:* line.
The *Needs:* line of §4.1, the Dependencies of Layer 4 and the Mathlib contract now name
`FiniteDimensional.complete` with `Valued.toNontriviallyNormedField` (NormedValued.lean line 286),
for comparison. The new bullet stands last, so the existing references to "the fourth bullet"
(the second bullet and the first Check) keep their meaning.

## RT-DefectOfValuedFields~2a/C01 (small correction) — applied

§3.4 *Needs:* "§§2.4, 3.3; AxKochenErshov §§2.1–2.3" → "§§1.5, 2.4, 3.3; AxKochenErshov §§2.1–2.3;
LocalFieldsRamificationPartII §§5.1, 5.3 (coarsening and finite height, for the descent to a
rank-one constituent)". The Layer 3 Dependencies gain LocalFieldsRamificationPartII §§5.1, 5.3.

This was checked against K10a Proposition 6.4, whose proof goes through finite rank, the composite
`v₁ ∘ … ∘ v_k` and Warner's composite criterion (K10a lines 2037–2044).

## RT-DefectOfValuedFields~2a/N01 (format note) — applied

Downstream consumers: "the valuative characterization of deeply ramified fields belongs to them" →
"… lies outside this roadmap and is stated by no roadmap (Scope and ownership, below)".

This was checked with `roadmaps grep -i 'deeply ramified'`. On main and at the open heads, the only other
mention is the citation in PerfectoidSpaces (README line 7805, "[GR] §6.6"), which states nothing.

## RT-DefectOfValuedFields~2b/C01 (small correction) — applied

§9.1 *Needs:* "AxKochenErshov §5.6" → "AxKochenErshov Conventions (finitely ramified fields)". §9.3
*Needs:* "§§2.2, …" → "§§1.5, 2.2–2.3, …". The §9.3 route now names the henselianity of composites
(§1.5) and tame lifting (§2.3). K19 Proposition 5.6 uses K16 Proposition 2.12 and its Lemma 5.5(b)
(K19 lines 858–880).

Pattern: the Layer 9 Dependencies now say "AxKochenErshov Conventions, Layer 1 and §§2.1–2.3"
(§5.6 is no longer used in Layer 9). The AxKochenErshov contract now lists Conventions, which §2.3
had already used without listing; its §5.6 entry stays for §6.5. A mechanical scan of every
*Needs:* line against the § references in its route found nothing else. Every remaining hit is a supplier's "§x there", a source section, or §5.2's "halving, as
in §0.2", which is an analogy and not a dependency.

## RT-DefectOfValuedFields~2b/C02 (small correction) — applied

§9.3 Check: "The tame hypothesis cannot simply be replaced by 'henselian and perfect': whether it
can is Kuhlmann's open problem (HR) …" → "Whether 'tame' can be replaced by 'henselian and perfect'
is Kuhlmann's open problem (HR) (K11 §5.2, after Theorem 5.10); it is not a target here." K11 lines
1389–1391 pose this as a question.

## RT-DefectOfValuedFields~2b/N01 (format note) — applied

In `sources.toml`, the GR03 `locator` now also lists `6.1.15` and `Theorem 6.6.11(iv)`, the two places
§7.2 and the References cite. GR03 line 7570 is the numbered paragraph 6.1.15, and line 8945 is
Theorem 6.6.11. For the new §4.1 locator, K11 also gains `Example 3.15` and Layer 4 in `cited_for`.

## RT-DefectOfValuedFields~2b/N02 (format note) — applied

§7.2: "Route, following GR03:" → "Route (GR03, proof of Theorem 6.3.28):". I checked the proof at
GR03 lines 8236–8283. It reduces to finite transcendence degree and finite rank, argues by induction
on the rank, and treats the rank-one case through Theorem 6.3.20 and Proposition 6.3.11, as the
route says.

## Adversarial pass on new and changed statements

Values are additive. "VS form" is the vector-space form of the new §4.1 bullet, and "field form" is
its corollary.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §4.1 last bullet, VS form | `K = ℚ((t))` composite (height 2), `E = ℚ(√a)((t))` | `ord_t(g + h√a) = min(ord_t g, ord_t h)`: the `t`-adic topology is that of `K²`, complete | true | new Check |
| same | `n = 0`; `K = ℚ_p`, `E = ℚ_p(√p)` | `E = 0` complete; height one is `FiniteDimensional.complete` | true | — |
| same, hypothesis `V ≠ K` | trivially valued `ℚ`, `E = ℚ` with the 7-adic topology | scalar multiplication is continuous (discrete `K`), Hausdorff, dimension 1, `E` not complete | the hypothesis is needed | negative-control Check |
| same, hypothesis "complete" | `K = ℚ` at 7, `E = ℚ(√2)` (7 splits: `3² ≡ 2`) | `rₙ → √2` in `ℚ₇`, `rₙ ∈ ℚ`: `−rₙ + 1·√2 → 0` with second coordinate `1`, so `K² → E` is not open | the hypothesis is needed for `n ≥ 2`; the route uses it only there | — |
| same, step `n = 1` | `K = ℚ((t))` composite, `E = K`, `N = {v > γ′}` | `B = ⋃ cN′` lies in `{v > γ + γ′}`, `VB ⊆ B`, `λ ∈ dB ⇒ v(λ) > v(d)` | step holds without completeness | — |
| §4.1 last bullet, field form | trivial `V`; `ℚ₇(√7)`; `ℚ((t))` composite with `ℚ(√a)((t))` | `L ⊆ W` (integral over `V = K`), discrete; `Γ = ½ℤ ⊇ ℤ`, index 2, `2δ ≥ δ`; both prolongations `t`-adic | true | — |
| same, hypothesis "complete" | `ℚ(√2)/ℚ` at 7 | each prolongation embeds densely in `ℚ₇`, so not complete | the hypothesis is needed | — |
| §4.1 second bullet, route | `K = ℚ((t))` composite, `L = ℚ(√a)((t))` | `K̂ = K`, `L·K̂ = L`, complete by the last bullet; two prolongations, as the second Check says | consistent | route cites the last bullet |
| §3.4 *Needs:* | K10a Proposition 6.4 | `K₁` has finite transcendence degree, so finite rank (LocalFieldsRamificationPartII §5.3); `v = v₁ ∘ … ∘ v_k` (§5.1 there); a composite is henselian iff its constituents are (§1.5) | the route uses all three; no cycle (Layer 1 and the supplier are earlier) | C01 |
| §9.1 *Needs:* | `K` finitely ramified, `F/K` immediate | `Γ_{K(T)} = Γ_K`, the same values in `(0, v(p)]`, so the Conventions definition applies; §2.3 derives the coarsening itself (LocalFieldsRamificationPartII §5.1) | AxKochenErshov §5.6 unused | C01 |
| §9.3 route, finite height | K19 Proposition 5.6 | `K(x)` separably defectless (§8.2) → `K(x)^{h(P₁)}` (§2.2) → `K(x)^{h(P)}` tame over it (§2.3, tame lifting); `(F^{h(P₁P₂)}, P)` henselian (§1.5) | the route uses §§1.5, 2.3 | C01 |
| §9.3 Check (HR) | K11 §5.2 | asked as an open question; no counterexample given | the new wording claims nothing | C02 |
| Downstream consumers | roadmaps on main and at the open heads | the only mention of "deeply ramified" outside this roadmap states nothing | "stated by no roadmap" holds | N01 |

## Checks run

- **Elaboration.** `lake env lean packages/DefectOfValuedFields/Suggested.lean`, run from the content
  checkout, exits 0 with 15 `declaration uses 'sorry'` warnings and no error (8.8 s). The disk had
  34 GB free. `TauCeti/Algebra/Order/Group/ConvexSubgroup.olean` exists at the pin, so no build was
  needed. `Suggested.lean` is byte-identical to the head (`cmp`).
- **Signatures.** I put `#check @TauCetiRoadmap.DefectOfValuedFields.<name>` for each of the 34 named
  declarations into a copy of the file and elaborated it. It exits 0,
  and every name prints. The file is unchanged, so the types are the elaborated signatures that round 2
  compared with the README, and nothing changed.
- **Dependency check** (the brief's command): `depcheck: 51 roadmaps, 233 edges, 0 problem(s)`. No
  UPWARD or CYCLE line.
- **Citations.** `roadmaps resolve packages/DefectOfValuedFields/README.md` reports "Cross-roadmap
  citations found nowhere: None. Lean names found nowhere: None." The worker's earlier lead
  (`IsDefectlessField.isAlgebraicallyMaximal`) is this roadmap's own declaration (`Suggested.lean`
  line 216). I checked the two new library names at the pin: `FiniteDimensional.complete` and
  `Valued.toNontriviallyNormedField`.
- **Scratch gate** (base: the head's README, Lean file and metadata; then the repaired files):
  `gate DefectOfValuedFields: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0
  sorry-examples=0 residue=0 private-paths=0 imports=0 mathlib-subimports=0 no-import-mathlib=0
  lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0
  round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 metadata=0 stray-files=0 dirty=0
  outside-folder=0 source-material=0 OK`.
- **Manifest.** `sources.toml` parses with `tomllib` and has 27 sources.

## For the maintainer

- **Source for the new §4.1 bullet.** No legal source with an exact locator proves the statement in
  arbitrary height. KN (proof of Lemma 2.3), K11 (Example 3.15) and K10a use it without proof, and
  the README cites them as the places where it is used. The route is the roadmap's own, and Mathlib
  supplies the height-one case. Warner89 (uncertified, settled) probably contains the statement
  for locally retrobounded fields, but its theorem number could not be confirmed, so it is not
  cited. No reference request was filed.
- **Names.** No Lean name changed, and no layer, section or heading id changed. The new bullet is
  unnumbered and stands last in §4.1, so "the fourth bullet" references are unaffected.
- **Contracts.** The AxKochenErshov contract now lists its Conventions (the definition of a
  finitely ramified field, used by §§2.3 and 9.1). Both are on main.
- **Ownership against open work.** I checked against main and the open roadmap heads with
  `roadmaps grep`, including the 45 sibling checkouts. No second owner was found.
