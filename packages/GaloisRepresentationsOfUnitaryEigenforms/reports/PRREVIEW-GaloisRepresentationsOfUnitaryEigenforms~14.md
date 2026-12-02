# Review of GaloisRepresentationsOfUnitaryEigenforms (pull request #3429 at 85c96fe)
Folder: `TauCetiRoadmap/ShortGRH/GaloisRepresentationsOfUnitaryEigenforms/`
**Verdict:** accepted

**Summary.** An incremental re-review of the 32 lines changed since `fc041d6`: accepted, with no finding, no small correction and no format note. The previous review had no finding; its two small corrections and its format note are all repaired: the description now names CrystallineRepresentationsAndKisinModules for the sections it cites, the list of results taken from other roadmaps names PadicPeriodRings §4.3 as the owner of the crystalline predicate, and the changed lines are wrapped with their pronouns replaced by the roadmap's name. The change touches no statement, heading or supplier section; the scope question for the human reviewers stands as before.

## Previous findings

- C01 — repaired: the description now reads "Import this predicate in ShortGRH/CrystallineRepresentationsAndKisinModules §3.1 and prove its equivalence … in CrystallineRepresentationsAndKisinModules §7.2(g)" and "ShortGRH/CrystallineRepresentationsAndKisinModules §1.3 proves directly that log[ε] is μ times a unit".
- C02 — repaired: "The crystalline comparison-map predicate (Conventions, 1.3, 7.3 (iv), 10.3): PadicPeriodRings §4.3, imported through CrystallineRepresentationsAndKisinModules §3.1; its equivalence with the auxiliary `B_max` criteria is CrystallineRepresentationsAndKisinModules §7.2(g)."
- N01 — repaired: no line of `Suggested.lean` exceeds 100 characters; the three lines of the route of 10.3 are wrapped; the Conventions name CrystallineRepresentationsAndKisinModules §7.2(g) and §3.1 in place of "there" and "its".

(The previous report had no finding R01, R02, …; its remarks were the three above.)

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| New supplier bullet, citing the Conventions: crystalline (comparison map `α_cris` an isomorphism, PadicPeriodRings §4.3) ⇔ `B_max`-spanning criterion (CrystallineRepresentationsAndKisinModules §7.2(g)) | zero representation; trivial character on `ℚ̄_ℓ`; a ramified character `ψ` of finite order | zero: both tensor products `0`, iso; spanning vacuous. Trivial: `D_cris = K_0 ⊗ ℚ̄_ℓ`, `α` is associativity, iso; `1 ⊗ e` fixed and spans. `ψ`: a fixed `b ⊗ e` needs `g(b) = ψ(g)⁻¹b`, inertia fixes `B_max^{G_L} = L_0`, so `b = 0`: `D_cris = 0`, not iso, no fixed period spans | the two sides agree on all three; the bullet says what §7.2(g) states at this head |
| The same bullet, potential part: "its equivalence with the auxiliary `B_max` criteria" for the `ℚ̄_ℓⁿ` of 10.3 | hypothesis of the potential part of §7.2(g); `ψ` over the field `L` fixed by `ker ψ` | §7.2(g) asks finite dimension over a commuting extension `E` of `ℚ_p`, not finite over `ℚ_p`: `ℚ̄_ℓⁿ` has dimension `n` over `E = ℚ̄_ℓ`. `ψ|_{G_L}` trivial: `1 ⊗ e` fixed, iso over `L` | hypothesis met; `ψ` is potentially crystalline and not crystalline on both sides |
| The bullet's list of users (Conventions, 1.3, 7.3 (iv), 10.3) | each section opened | 1.3 (lines 227–233): good and finite type are "crystalline", "potentially crystalline along every local datum"; 7.3 (iv) (line 1369): "the imported crystalline predicate"; 10.3 (b) (line 1777): cites §7.2(g) | all four use the predicate; none is missing from or wrongly in the list |

The rows for the untouched statements stand as in the previous review, of `fc041d6`.

- Changed passages: the Conventions sentence (lines 106–113, pronouns replaced by the roadmap's name), three re-wrapped passages of the route of 10.3 (b) (no word changed), one added bullet in "Results taken from other roadmaps" (lines 2134–2136), re-wrapped lines of the module docstring; no heading, layer, statement or *Needs:* line changes; the 10 layers of the merge base keep their ids and titles.
- Cross-roadmap citations resolved at this head: PadicPeriodRings §4.3 (line 520, with "Crystallinity by the comparison map" at line 524); CrystallineRepresentationsAndKisinModules §1.3 (line 206, the direct proof that `log[ε] = μ·u`), §3.1 (line 575), §7.2(g) (line 1759).
- Seeded sample: none of its targets (2.1, 3.1, 3.2, 4.3, 5.7, 5.8, 5.10, 5.11, 6.3, 7.2, 7.3, 8.1, 10.2, 10.7, 10.8) lies in a changed passage; 7.3 is touched only through the bullet's reference to 7.3 (iv), checked above. No changed passage carries a source locator.
- Library: `Suggested.lean` declares nothing (its headlines 7.3; 8.2 and 8.4; 5.9; 9.1 are named in the docstring as not statable, unchanged), so there is no `#check @name` comparison and no one-tactic probe; the docstring's words are those of `fc041d6`, re-wrapped.
- Files changed outside the folder: all in the roadmap folders the pull request owns (PadicPeriodRings, PadicHodgeTheory, five ShortGRH siblings); the diff against the base outside those folders and the family index is empty.
- The pull request's text against this head: it says that the roadmap is revised, that downstream conventions, citations and `Suggested.lean` commentary change, and that no Lean statement changes; the folder's change (43 lines against the base, no heading or declaration added or removed) agrees.
- Automatic checks: all passed. Dependency check: `depcheck: 42 roadmaps, 356 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` gives no output (exit 0).

Overlap check: read CongruencesOfTwistedThetaLifts, BaseChangeAndGaloisRepresentationsForUnitaryGroups and IdelicReciprocityCountsAndCyclotomicClassGroups as in the previous reviews; the change shares nothing new. The crystalline predicate is owned by PadicPeriodRings §4.3, the auxiliary `B_max` predicates and their comparison by CrystallineRepresentationsAndKisinModules §§3.1, 7.2, both cited here and now both in the supplier list; the local conditions of 1.3 are owned here. No open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only; 2 passages compared with 0 sources (neither carries a source locator; the Conventions sentence and the new supplier bullet were set beside PadicPeriodRings §4.3 and CrystallineRepresentationsAndKisinModules §§3.1, 7.2(g) of the same pull request, which they cite in their own words). Largest share of locators: [ShortProof], some 45 section references. No layer is added, removed or reordered, so the arrangement was not compared.

Research link: Layer 10 identifies the route's representations, local conditions and Selmer modules with the standard objects of Harris–Taylor (2001), Labesse (2011) and Barnet-Lamb–Gee–Geraghty–Taylor (2014), from which 5.9, 7.3, 8.2 and 8.4 are adapted. This rests on the README's *Origin* lines and its supplier sections.

## Not verifiable

- The seeded sample lies wholly in untouched text the change does not affect and was not checked again against its sources.
- The sibling roadmaps' own changes were read only at the sections cited here; each has its own review.
- [ShortProof] was not opened in this round: no changed passage cites it.

## Source issues

- none

## For the human reviewers

- Scope: the route's main source, [ShortProof], is a GitHub repository at a fixed commit (README, References), not a refereed text; the opening presents it as a proof of the Riemann hypothesis for Dirichlet `L`-functions. Layer 10 rests on published theory.
- Not tested: [ShortProof], the source with the largest share of locators (some 45), was read in earlier rounds only at four declarations; wording elsewhere and the arrangement were not compared with it.
