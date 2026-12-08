# Review of IdelicReciprocityCountsAndCyclotomicClassGroups (pull request #4656 at 97abea8)
Folder: `TauCetiRoadmap/ShortGRH/IdelicReciprocityCountsAndCyclotomicClassGroups/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `0898baf`. The one changed sentence, in the introduction of Layer 5, now imports the crystalline predicate from PadicPeriodRings §7.3 instead of §4.3; at this head §7.3 is the section that defines that predicate, with the properties the sentence claims, and the neighbouring citation of CrystallineRepresentationsAndKisinModules §3.1 (a) resolves to the equivalence it is cited for. No finding; one small correction to the description and one format note on untouched text, neither blocking. One point of scope is left to the human reviewers.

## C01 — The description does not name the other open revision that changes this README, nor the order in which the two land

Pull request #4629 ("Divide the remaining large layers into sections") also changes this README: at its head the paragraph "In standard terms" of 9.1 cites "AutomorphicGaloisRepresentationsPartII, §AG2.0.4" where this head, like `main`, has "Layer AG2.0" (line 1939), and it keeps "PadicPeriodRings §4.3" in the Layer 5 introduction (line 1228). Inside this folder the two changes touch different lines and combine without conflict, but the two heads conflict in eight other READMEs (PadicPeriodRings among them), so one must be rebased on the other, and a reader of the description cannot tell which.

One sentence in the description would settle it, for example: "#4629 also changes consumers of PadicPeriodRings; whichever of the two lands second is rebased on the other and brings the remaining citations to the new section numbers."

## N01 — Untouched text: `## Results taken from other roadmaps` has no entry for PadicPeriodRings

The Layer 5 introduction (line 1228) imports the crystalline predicate from PadicPeriodRings §7.3, the only citation of that roadmap in the README, and the closing list of results taken from other roadmaps does not mention it. For a separate pull request: one bullet there, "The crystalline predicate by the comparison map: PadicPeriodRings §7.3. Used in 5.1, 5.2".

## Previous findings

- The previous review, of `30a5c54`, had no finding (no R01).
- N01 (previous) — partly repaired, in untouched text: the closing list now names CrystallineRepresentationsAndKisinModules §§3.1, 3.4, 3.5, 4.1, 4.2 "(used in 5.1, 5.2 and 11.2)"; PadicPeriodRings is still absent. Written again above as N01.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Layer 5 intro (changed line): the crystalline predicate is that of PadicPeriodRings §7.3 | Where the definition is at this head and at the merge base | Head: `IsCrystalline V` defined in §7.3 only. Merge base: defined in §4.3. Description's table: §4.3 predicates → §7.3. | Citation exact; nothing lost | none |
| The cited predicate: `α_cris,V : B_cris⊗_{K₀}D_cris(V) → B_cris⊗V` is an isomorphism | `V = 0`; `ℚ_p`; `ℚ_p(1)`; `ℚ_p(η)`, η ramified of finite order, `K = ℚ_p` | `0→0` iso. `D = K₀`, identity. `D = K₀·t⁻¹⊗e`, iso since `t` is a unit. `D = 0`, map `0 → B_cris` not onto. | Separates crystalline from non-crystalline | none |
| Layer 5 intro (affected sentence): the predicate "needs neither finite `ℚ_p`-dimension nor a chosen coefficient field" | §7.3 at head; `V = ℚ̄_p` trivial | §7.3 states no finite-dimension, coefficient-field or continuity hypothesis; `D_cris = K₀⊗ℚ̄_p`, α is tensor associativity, an isomorphism. | True at head | none |
| Layer 5 intro and 5.1 (2) (affected): the `B_max` criterion is equivalent by CrystallineRepresentationsAndKisinModules §3.1 (a) | Item (a) of §3.1 at head | (a): the comparison map of PadicPeriodRings §7.3 is an isomorphism iff `MaxAdmissible`, any rational representation of `(Γ,j)`; both roadmaps cite §7.3. | Resolves, consistent | none |
| 5.2 (a) (sampled; depends on the imported predicate) | `K = ℚ_ℓ`, `L = ℤ_ℓ`, `L′ = ℤ_ℓ(1)`, `n = d = 1`; `ℓ` odd, any `m`; `ℓ = 2`, `m = 1` | Rational: `1 + 1 = 2 = 1 + 1 + 0`. `ℓ` odd: `ℓ^m·ℓ^m = ℓ^{2m} = ℓ^m·ℓ^m·1`. `ℓ = 2`: `2·4 = 8 = 2·2·2`. | Holds, `ℓ = 2` included | none |
| Record of the roadmap on `main` | README at the merge base against head | 11 layers at both; 0 headings removed, added or retitled; 0 Lean declarations changed; 1 line changed. | Record kept | none |

- Source locators checked against the text: 0. The changed line is a cross-roadmap citation with no source locator, and none of the fifteen sampled targets lies in it; 5.2 and 11.2 depend on it only through the imported predicate, checked above, and 5.2 (a) was recomputed. The README flags no locator as unverified.
- Library declarations opened at the pin: 0 needed; `Suggested.lean` declares nothing and is unchanged against `main`.
- Cross-roadmap citations resolved at this head: 6. PadicPeriodRings §7.3 (the only citation of that roadmap in the README); CrystallineRepresentationsAndKisinModules §3.1 (predicates, `MaxAdmissibleAlong`), §3.1 (a); PadicHodgeRegulators §§1.5, 1.6 and ArithmeticGaloisRepresentations §5.1 (both READMEs are changed by this pull request; the cited headings are unchanged).
- Dependency check: `depcheck: 47 roadmaps, 178 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks at this head: all passed. `lake env lean` on `Suggested.lean`: exit 0, no error and no warning (the file states no declaration; its docstring names the five headlines as not statable). The `#check @name` comparison and the one-tactic probe have no target: 0 declarations.
- The pull request's text against this folder: the description says ShortGRH's references to crystalline-predicate targets are migrated, and its correspondence table sends the comparison-isomorphism predicates of §4.3 to §7.3, which is what the head does; PadicPeriodRings at this head has layers 0 to 7 and 42 numbered sections as stated. No sentence is contradicted for this folder; C01 is the one omission.
- Changes outside the folder: all lie in roadmap folders the pull request lists as its own; nothing outside `TauCetiRoadmap/`, and no file directly in `TauCetiRoadmap/ShortGRH/` is changed.
- Overlap facts: no id this README cites is dropped by an open pull request or defined only by an open revision; this pull request drops no id of this roadmap; #4629 changes the same README on another line (C01).
- Downstream use: 5.2 (a), 4 clauses: potentially crystalline lattice → 5.1 with PadicPeriodRings §7.3 and CrystallineRepresentationsAndKisinModules §3.1 (a); Bloch–Kato condition on the lattice and modulo `ℓ^m` → CrystallineRepresentationsAndKisinModules §§3.1, 4.1 (d), (e); dimensions and duality → PadicHodgeRegulators §§1.5, 1.6; order modulo `ℓ^m` → CrystallineRepresentationsAndKisinModules §4.2 (a).

Overlap check: read GaloisRepresentationsOfUnitaryEigenforms, CongruencesOfTwistedThetaLifts, SelmerBoundsForAnticyclotomicTwists; nothing shared by the changed passage (the crystalline predicate is owned by PadicPeriodRings §7.3 and imported here and in CrystallineRepresentationsAndKisinModules §3.1; this roadmap states no predicate of its own).

Source independence: changed passages only: 1 passage compared with 0 sources (the changed line is a cross-roadmap citation with no source locator) and with its supplier's text at PadicPeriodRings §7.3, no wording shared beyond the section number; the arrangement was not compared, since the diff adds, removes and reorders no layer.

Research link: The README states the arithmetic used by a formalised route to the Riemann hypothesis for Dirichlet `L`-functions (`[ShortProof]`), and relates its statements to the Greenberg–Wiles formula, Grunwald–Wang (Artin–Tate 1968; Wang 2014), local duality of Bloch–Kato conditions and Stickelberger-type annihilation; rests on the README's summary, origin lines and references.

## Not verifiable

- Nothing in the changed or affected passages needed a text that could not be read. The source locators of the sampled targets lie in untouched text and were not read again in this review of the change.

## Source issues

- none

## For the human reviewers

- **Decision applied.** The renumbering of PadicPeriodRings (decision of 2026-12-08) was applied: the README's single citation of it now points to §7.3, which states the crystalline predicate; nothing beyond that citation changed in this folder.
- **Scope.** The README's principal source, `[ShortProof]`, is a public Lean repository at a fixed commit, not a refereed publication; the References section names it first. The roadmap is already on `main`; this change does not alter that.
