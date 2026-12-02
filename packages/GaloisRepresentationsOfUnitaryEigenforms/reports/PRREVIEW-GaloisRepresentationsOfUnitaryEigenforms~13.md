# Review of GaloisRepresentationsOfUnitaryEigenforms (pull request #3429 at fc041d6)
Folder: `TauCetiRoadmap/ShortGRH/GaloisRepresentationsOfUnitaryEigenforms/`
**Verdict:** accepted

**Summary.** An incremental re-review of the 22 lines changed since `e5bfa10`: accepted, with no finding. The previous finding is repaired: "crystalline" in the Conventions now names the comparison-map predicate of PadicPeriodRings §4.3, which is defined for the bare `ℚ̄_ℓ`-valued homomorphisms of 1.3, and the route of 10.3 (b) now passes between that predicate and the `B_max` conditions by CrystallineRepresentationsAndKisinModules §7.2 (g), (b), (c), which state exactly that at this head. There are two small corrections and one format note, none blocking; the scope question for the human reviewers stands as before.

## C01 — The description cites sections of CrystallineRepresentationsAndKisinModules as "ShortGRH §3.1", "§7.2(g)" and "ShortGRH §1.3"

ShortGRH is a family of roadmaps, each with its own §3.1, so a reader of the description cannot tell which is meant: in this folder 3.1 is the ultrametric Stone–Weierstrass theorem and 7.2 is the cancellation of strings of characters. The sentences "Import this predicate in ShortGRH §3.1 and prove its equivalence with the auxiliary B_max-spanning criterion in §7.2(g)" and "ShortGRH §1.3 proves directly that log[ε] is μ times a unit" describe CrystallineRepresentationsAndKisinModules §§3.1, 7.2 (g) and 1.3 (read at this head, its lines 562 and 1662). Writing the roadmap's name there would do. For this folder the description could add: "GaloisRepresentationsOfUnitaryEigenforms: the Conventions, the route of 10.3 (b), one sentence of 7.3 (iv) and the module docstring are reworded; no statement, section or supplier section changes."

## C02 — The list of results taken from other roadmaps does not name PadicPeriodRings §4.3, where the Conventions now place the definition of "crystalline"

The Conventions (lines 106–107) read "Crystalline means the algebraic comparison-map predicate of PadicPeriodRings §4.3, pulled back along each local datum", and this is the only mention of PadicPeriodRings in the README: the section "Results taken from other roadmaps" (line 2128) and the *Needs:* line of 1.3 (line 254) name only CrystallineRepresentationsAndKisinModules §3.1, through which the predicate is imported. A reader of the supplier list therefore does not learn where the predicate the local conditions rest on is defined. One clause in that list would do: "the crystalline predicate is that of PadicPeriodRings §4.3 (Crystallinity by the comparison map), imported through CrystallineRepresentationsAndKisinModules §3.1".

## N01 — Line lengths and two pronouns in the changed passages

In the module docstring of `Suggested.lean`, lines 20 and 21 are 105 and 163 characters long (the rest of the file keeps to 100), and three changed lines of the route of 10.3 (lines 1777, 1780, 1791) are unwrapped. In the Conventions, "§7.2(g) there" and "its §3.1" (lines 110–112) follow two roadmap names; both mean CrystallineRepresentationsAndKisinModules, and saying so would spare the reader the check.

## Previous findings

- R01 — repaired: "Crystalline means the algebraic comparison-map predicate of PadicPeriodRings §4.3, pulled back along each local datum as in CrystallineRepresentationsAndKisinModules §3.1"; the route of 10.3 (b) and the docstring now name the `B_max` conditions as the equivalent auxiliary criterion.
- C01 — repaired: at this head the pull request does change `TauCetiRoadmap/PadicPeriodRings/` and `TauCetiRoadmap/PadicHodgeTheory/`, as the description says. What it says of this folder is taken up in C01 above.
- C02 — repaired: "the imported crystalline predicate" of 7.3 (iv) now has its referent in the Conventions, which name PadicPeriodRings §4.3.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| Conventions (changed): crystalline = `α_cris` an isomorphism; potentially crystalline = the same over one finite extension | trivial character on `ℚ̄_ℓ`; cyclotomic character; a ramified character `ψ` of finite order; a non-continuous `r` | trivial: `D_cris = K_0 ⊗ ℚ̄_ℓ`, `α` is associativity, iso. Cyclotomic: `D_cris` spanned by `t⁻¹ ⊗ e`, iso. `ψ`: fixed `b ⊗ e` needs `g(b) = ψ(g)⁻¹b` with `b ∈ L_0`, inertia fixes `L_0`, so `b = 0`, `D_cris = 0`, not iso; over `L` fixed by `ker ψ`, `1 ⊗ e` is fixed, iso. Non-continuous `r`: the map is still defined | defined on every `r` of 1.3; good and finite type differ on `ψ`, as 1.3 intends |
| Route of 10.3 (b) (changed): the `B_max`-spanning and near-`1` conditions on `ℚ̄_ℓⁿ` are the crystalline and potentially crystalline predicates, by §7.2 (g) | the argument of §7.2 (g) recomputed; the hypothesis of its potential part | spanning ⇒ `1 ⊗ v = Σ b_i d_i`; `φ ⊗ 1` fixes `1 ⊗ v`, `φ(b_i) ∈ B_cris`, `(φ ⊗ 1)d_i ∈ D_cris(V)`, so `α_cris` is onto; injective in general (§4.3). Conversely base change along `B_cris → B_max`. Potential part asks finite dimension over a commuting field: `ℚ̄_ℓⁿ` has dimension `n` over `ℚ̄_ℓ` | the sentence says what §7.2 (g) states, and its hypothesis holds |
| Route of 10.3 (b) (changed): "by its §7.2 (b), (c) the auxiliary `B_max` criteria are equivalent to the canonical comparison-map predicates" on the `V_{C′}` | §7.2 (b), (c) at this head | (b): crystalline predicate ⇔ `MaxAdmissible`, and on finite `ℚ_p`-dimension ⇔ `dim_{K_0} D_cris(V) = dim V`; (c): `PotentiallyMaxAdmissible` ⇔ crystalline over some finite `L/K`; `V_{C′}` has finite `ℚ_ℓ`-dimension `n[C′:ℚ_ℓ]` | agrees; the sentence no longer compares a notion with itself |
| Statement of 10.3 (b) (untouched, cited by the change): good at `A` ⇔ `r_A` crystalline | `ψ` as above with `n = 1` | 1.3: good fails (no fixed period spans), finite type holds; standard: `ψ` is not crystalline, potentially crystalline, `N = 0` | both sides agree |
| Docstring of `Suggested.lean` (changed): neither library has crystalline representations | search of the pinned Mathlib and Tau Ceti for crystalline, `B_cris`, `B_max` carriers | Mathlib: the word occurs only in commentary of the divided-power files; Tau Ceti: no occurrence; no `IsCrystalline`, no `B_cris` or `B_max` carrier | the claim holds at the pins |

The rows for the untouched statements stand as in the previous review, of `e5bfa10`.

- Changed passages: the Conventions sentence on crystalline predicates (lines 106–112), the route of 10.3 (b) (lines 1775–1780), one added paragraph after it (line 1791), two lines of the module docstring; no heading, layer, statement or *Needs:* line changes; the 10 layers of the merge base keep their ids and titles.
- Cross-roadmap citations resolved at this head: PadicPeriodRings §4.3 (line 486, "Crystallinity by the comparison map"); CrystallineRepresentationsAndKisinModules §3.1 (line 562), §6.4 (line 1527), §7.2 (a)–(g) (line 1662).
- Seeded sample: of its targets only 10.3 lies in the changed passages; its route has no source locator and was checked against the supplier sections above.
- Library: pinned Mathlib and Tau Ceti searched for crystalline carriers (none); `Suggested.lean` declares nothing, so there is no `#check @name` comparison and no one-tactic probe; its headlines (7.3; 8.2 and 8.4; 5.9; 9.1) are named in the docstring as not statable, unchanged.
- Files changed outside the folder: ten, all in the roadmap folders the pull request owns (PadicPeriodRings, PadicHodgeTheory, five ShortGRH siblings, the family index); nothing else.
- Automatic checks: all passed. Dependency check: `depcheck: 42 roadmaps, 356 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` gives no output (exit 0).

Overlap check: read CongruencesOfTwistedThetaLifts, BaseChangeAndGaloisRepresentationsForUnitaryGroups and IdelicReciprocityCountsAndCyclotomicClassGroups as in the previous reviews; the change shares nothing new. The crystalline predicate is owned by PadicPeriodRings §4.3, the auxiliary `B_max` predicates and their comparison by CrystallineRepresentationsAndKisinModules §§3.1, 7.2, both cited here; the local conditions of 1.3 are owned here. No open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only; 3 passages compared with 0 sources (none carries a source locator; they were set beside PadicPeriodRings §4.3 and CrystallineRepresentationsAndKisinModules §§3.1, 7.2 of the same pull request, whose statements they cite in their own words). Largest share of locators: [ShortProof], some 45 section references. No layer is added, removed or reordered, so the arrangement was not compared.

Research link: Layer 10 identifies the route's representations, local conditions and Selmer modules with the standard objects of Harris–Taylor (2001), Labesse (2011) and Barnet-Lamb–Gee–Geraghty–Taylor (2014), from which 5.9, 7.3, 8.2 and 8.4 are adapted. This rests on the README's *Origin* lines and its supplier sections.

## Not verifiable

- The seeded sample other than 10.3 (2.1, 2.2, 2.3, 3.3, 4.1, 5.1, 5.5, 5.7, 5.9, 5.11, 6.4, 8.4, 10.5, 10.7) lies in untouched text the change does not affect and was not checked again.
- The sibling roadmaps' own changes were read only at the sections cited here; each has its own review.
- [ShortProof] was not opened in this round: no changed passage cites it.

## Source issues

- none

## For the human reviewers

- Scope: the route's main source, [ShortProof], is a GitHub repository at a fixed commit (README, References), not a refereed text; the opening presents it as a proof of the Riemann hypothesis for Dirichlet `L`-functions. Layer 10 rests on published theory.
- Not tested: [ShortProof], the source with the largest share of locators (some 45), was read in earlier rounds only at four declarations; wording elsewhere and the arrangement were not compared with it.
