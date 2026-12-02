# Review of AbelianSchemesWithThetaStructuresAndTheirCohomology (pull request #3429 at fc041d6)
Folder: `TauCetiRoadmap/ShortGRH/AbelianSchemesWithThetaStructuresAndTheirCohomology/`
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 26 lines changed since `e5bfa10`. The earlier finding is repaired: "crystalline" is now the comparison-map predicate of PadicPeriodRings §4.3, which at this head is defined for every `ℚ_p`-vector space with a linear action and so applies to the `ℚ̄_ℓ`-representations of 9.7 and 9.8, and CrystallineRepresentationsAndKisinModules §7.2 (g) ties it to the `B_max` condition the route proves. Three small corrections and one format note, none blocking; for the humans, the scope of [ShortProof] as before.

## C01 — The first sentence of the proof route of 10.11 says that (a) follows from 9.8 (b) "directly", but (a) is a statement about the descent `ρ_L` and a dimension

The sentence (line 2608) reads: "Crystallinity in (a) follows from 9.8(b) using the comparison-map predicate directly". 9.8 (b) gives the predicate for `ρ|_{D_A}` on `ℚ̄_ℓ^m`; 10.11 (a) asserts `dim_{E_{w,0}} D_cris = dim_{ℚ_ℓ} ρ_L` for `ρ_L` on `L^m`. Two steps lie between them, both supplied at this head: the predicate is reflected by extension of scalars `L ⊆ ℚ̄_ℓ` (PadicPeriodRings §4.3, coefficient-field independence; CrystallineRepresentationsAndKisinModules §7.2 (f)), and for a finite-dimensional continuous representation it is equivalent to the dimension equality (PadicPeriodRings §4.3). The route does make the first step later, through `B_max` ("so crystallinity … of `ρ` are those of `ρ_L`"), so nothing is unsupported; the opening sentence only misplaces it. For instance: "By 9.8 (b), `ρ|_{D_A}` satisfies the comparison-map predicate; it passes to `ρ_L` by extension of scalars (§7.2 (f)), and for the finite-dimensional continuous `ρ_L` it is the dimension equality of (a) (PadicPeriodRings §4.3)."

## C02 — The *Needs:* lines of 9.7 and 10.11 do not name PadicPeriodRings §§4.2–4.3, which the list of results taken from other roadmaps now attributes to them

The new entry of the list (line 2760) gives "(Conventions, 9.7, 9.8, 10.11): PadicPeriodRings §§4.2–4.3", but the *Needs:* line of 9.7 (line 2122) names only CrystallineRepresentationsAndKisinModules §3.1, and that of 10.11 (lines 2653–2656) names §3.1 and §§7.2–7.4. With the new convention, 9.7 (b) is a statement about the comparison-map predicate whose route (span of fixed vectors passing along a surjection) goes through the `B_max` condition, hence through §7.2 (g). Adding "PadicPeriodRings §4.3 (the crystalline predicate); CrystallineRepresentationsAndKisinModules §7.2 (g)" to the *Needs:* of 9.7, and "PadicPeriodRings §4.3" to that of 10.11, makes the two places agree.

## C03 — "10.11 adds the standard geometric and Weil–Deligne comparisons" names a comparison 10.11 does not contain

In the Conventions (lines 138–139): "10.11 adds the standard geometric and Weil–Deligne comparisons under its stated continuity hypotheses." 10.11 states the dimension of `D_cris` of a descent, the relation `P_w(φ^{f_w}) = 0` on it, and the Hodge–Tate weights; nothing in it is geometric (the comparison with étale cohomology is 10.10 and 10.12), and its only hypothesis of that kind is that `ρ` is continuous. Would read correctly as: "10.11 restates 9.8 (b), (c) for a descent to a finite extension of `ℚ_ℓ`: the dimension of `D_cris`, the crystalline Frobenius `φ^{f_w}` and the Hodge–Tate weights."

## N01 — Line breaks: the changed passages leave over-long lines in `README.md` at 133, 2620 and 2760; the ragged breaks at 531, 697–698, 2225 and 2278 are carried over from untouched text

## Previous findings

- R01 — repaired: "'Crystalline' means the comparison-map predicate imported from PadicPeriodRings §4.3 … It applies directly to the `ℚ̄_ℓ`-representations of 9.7 and 9.8"; §4.3 at this head has no finite-dimension hypothesis.
- C01 — repaired: this head changes `TauCetiRoadmap/PadicPeriodRings/` (its §4.1 defines `A_max`, `B_max⁺`, `B_max`, lines 410–411) and `TauCetiRoadmap/PadicHodgeTheory/`, as the description says.
- C02 — repaired: "The crystalline comparison-map predicate, including its general coefficient domain (Conventions, 9.7, 9.8, 10.11): PadicPeriodRings §§4.2–4.3." The *Needs:* lines lag behind it: C02 above.
- N01 — not repaired, in untouched text: N01 above.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| Conventions, "crystalline" (changed) against 9.7 (b) | `N = 1`, trivial action of `Γ = G_{ℚ_ℓ}` on `ℚ̄_ℓ` | `D_cris = ℚ_ℓ ⊗ ℚ̄_ℓ` (invariants of a direct sum of trivial lines); `α_cris` is tensor associativity: isomorphism. `B_max` span: `1 ⊗ ℚ̄_ℓ` fixed, spans | predicate defined and holds; both notions agree | none |
| Same, `N = 0` (9.7 (a) allows it) | zero representation | `D_cris = 0`, `α_cris : 0 → 0` isomorphism; empty span of `B_max ⊗ 0` | holds on both sides | none |
| Supplier §7.2 (g), cited by the changed text: comparison isomorphism ⇔ `B_max` span | converse on `1 ⊗ v = Σ b_i d_i`, `d_i` fixed | `φ ⊗ 1` fixes `1 ⊗ v`; `φ(b_i) ∈ φ(B_max) ⊆ B_cris`, `φ(d_i) ∈ (B_cris ⊗ V)^Γ = D_cris`: `α_cris` onto; forward: base change along `B_cris → B_max` | equivalence holds without finite dimension | none |
| Non-example for the predicate | `V = ℚ_ℓ(χ)`, `χ` a ramified character of finite order of `G_{ℚ_ℓ}` | `D_cris = (B_cris(χ))^{G} = 0` (fixed field of `B_cris` under the kernel is unramified); `α_cris : 0 → B_cris`, not onto; `B_max` fixed vectors `0`, do not span | fails on both sides: the predicate is not vacuous | none |
| 9.7 (b) with the new convention | `V_i` with spanning fixed vectors, `r` a quotient of `ℚ̄_ℓ ⊗ ⊕V_i` | fixed vectors of `B_max ⊗ (ℚ̄_ℓ ⊗ ⊕V_i)` span (§7.2 (f)); images under the equivariant surjection are fixed and span `B_max ⊗ r`; (g) returns the predicate | true | C02 |
| 10.11 (a) (route changed) | trivial `ρ_L` on `L^m`, `[L : ℚ_ℓ] = d`, `D_A = G_{E_w}` | `D_cris = E_{w,0} ⊗_{ℚ_ℓ} L^m`, `dim_{E_{w,0}} = md`; `dim_{ℚ_ℓ} ρ_L = md` | equal; needs the scalar-extension and dimension steps | C01 |
| Potential version (Conventions: finite dimension over `ℚ̄_ℓ`) | finitely many fixed periods spanning over `B_max ⊗ ℚ̄_ℓ` | each fixed near `1`, so one open subgroup, containing the inverse image of some `G_L`, fixes all: a single `L` | as §7.2 (g) states | none |

The rows of the previous review, of `e5bfa10`, for untouched statements (among them the headline of `Suggested.lean`, Frobenius' dimension formula) stand as written there.

- Change read: Conventions lines 133–139, 10.11 Origin and proof route (lines 2603–2620), list entry line 2760; affected text read: Summary (4), 9.7, 9.8, 10.11 statement and *Needs:*, 10.12 route, the list of results taken from other roadmaps.
- Seeded sample: of its targets 9.8 and 10.11 lie in affected text; their supplier citations were resolved at this head. No source locator is added or changed by the diff: 0 new locators to check.
- Cross-roadmap citations resolved at this head: PadicPeriodRings §4.1 (lines 404–411), §4.2 (458), §4.3 (486–511); CrystallineRepresentationsAndKisinModules §3.1 (562–632), §7.2 (a)–(g) (1662–1764), §7.3, §7.4 headings; PadicComparisonForFunctorCohomology §7.6 (a) (1210–1224); ArithmeticGaloisRepresentations §1.5 (on `main`, line 529): 9.
- Record: no layer, section or item removed, renumbered or retitled (0 headings changed); `Suggested.lean` unchanged since the merge base; its one elaborated type compared with README 1.2, no binder lost.
- Dependency check: `depcheck: 42 roadmaps, 353 edges, 0 problem(s)`; no UPWARD or CYCLE line. PadicPeriodRings and ArithmeticGaloisRepresentations are on `main`.
- Elaboration: `lake env lean` on `Suggested.lean` gives one warning, `declaration uses 'sorry'` at line 46:8. No statement changed, so no one-tactic probe was rerun.
- Automatic checks: all passed in the worker's run.
- Other changes of the pull request: none outside the folders the pull request owns (the diff with those excluded is empty).

Overlap check: read GaloisRepresentationsOfUnitaryEigenforms, CohomologyOfFunctorsOnTestRings, ShortGRH (family index), and PadicPeriodRings and CrystallineRepresentationsAndKisinModules for the changed passages; nothing shared: the crystalline predicate is owned by PadicPeriodRings §4.3, the `B_max` criterion and its equivalence by CrystallineRepresentationsAndKisinModules §3.1, §7.2, and this roadmap only cites them. Ownership against the open revision of the ShortGRH family that the description names was read from the overlap listing only: it does not change this folder.

Source independence: changed passages only: 3 passages compared with 0 sources (the diff adds no source locator and its text concerns sibling roadmaps), none shared; largest share [ShortProof], one closing line per route section; arrangement not compared (no layer added, removed or reordered).

Research link: Layers 8–10 state, for a moduli-free construction, the Eichler–Shimura congruence relation and Galois representations in the cohomology of Kuga–Sato varieties over unitary Shimura varieties, as in Harris–Taylor (2001) and Wedhorn (2000), and Layer 10 compares them with PEL moduli, étale cohomology and Fontaine's crystalline representations. Rests on the README's Origins of 8.3, 9.8, 10.11.

## Not verifiable

- Mumford (1966) and Shimura (1971): not read; no changed or affected passage cites them.
- The sampled targets other than 9.8 and 10.11 lie in untouched text the change does not affect and were not read again.
- The supplier statements cited (PadicPeriodRings §4.3 injectivity in the algebraic generality, CrystallineRepresentationsAndKisinModules §7.2 (g)) were checked on the instances of the table; their full proofs belong to those folders' own reviews.

## Source issues

- none

## For the human reviewers

- Scope: Layers 1–9 follow [ShortProof] (References), a Lean repository presenting a formal proof of GRH for Dirichlet L-functions, not a refereed publication. Layer 10 rests on published theory through the general roadmaps.
- Licence: the copy of [ShortProof] read in the previous round carries an Apache 2.0 licence file at its root; whether that covers the declaration names and file paths closing every route section is for a human to read.
- Not tested: [ShortProof], the source with the largest share of locators, was not read this round; its contents were not compared again.
