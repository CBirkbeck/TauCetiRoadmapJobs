# Review of ArtinRepresentations (pull request #3391 at 7e07ecc)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 21 changed lines since `e4921d5`. The new §9.1 clause is true. ArithmeticGaloisRepresentations §1.7 defines the same absolute irreducibility, and the two definitions agree on the zero space, on lines and on the C₃ action over 𝔽₂. All nine repointed links now resolve to the archived roadmaps, and the build and the dependency check are clean. There is no finding. There are two small corrections, both non-blocking: next to two of the repaired links the text names layer ids that the archived README no longer has, and it claims an ownership that README does not take. There is also one format note. A human has only the standing question of the publisher-only sources to settle.

## C01 — The ramification citations whose links now open the archived local-fields roadmap name layers and a file that are not there

Now that the links resolve, a reader who follows them lands on other material. The archived `Completed/LocalFieldsRamification/README.md` has only Layers 0–2: complements on the native carriers, lower breaks of cyclic `p`-power extensions, and Hasse–Arf, which states no target and records Tau Ceti's theorem.

- **Supplier contract, lines 2141–2143.** It cites "Layer 2 (Frobenius of unramified extensions), Layer 3 (the lower and upper filtrations, Herbrand functions, Hasse–Arf) and Layer 4 (the tame quotient)". That is the roadmap's numbering from before it was archived.
- **§9.2 *Needs:*, lines 1671–1672.** It cites that roadmap's "Layer 3" and Tau Ceti `HasseArf.lean`. At the pin `TauCeti/NumberTheory/LocalField/Herbrand/HasseArf/` is a directory (`Abelian.lean`, `CyclicPGroup.lean`, `PrimeDegree.lean`). The theorem is `TauCeti.LocalFieldsRamification.hasseArf`, at `HasseArf/Abelian.lean:50`.

Nothing consumed is missing: the archived README lists all of it as already in Tau Ceti.

**Repair.** In the contract, write "Layer 2 (Hasse–Arf, Tau Ceti's `TauCeti.LocalFieldsRamification.hasseArf`) and the results it lists as already in Tau Ceti: Frobenius of unramified extensions, the lower and upper filtrations and Herbrand functions, and the tame quotient". In §9.2, replace "Layer 3" with "Layer 2" and `HasseArf.lean` with `TauCeti.LocalFieldsRamification.hasseArf`.

## C02 — The scope section credits the polynomial Galois groups roadmap with classifying transitive groups in every degree, but it covers only degree 5 and below

The bullet *Transitive-group classification* (lines 2215–2216) says that "the classification of transitive subgroups of `Sₙ` and the data of `nTj` belong to" that roadmap. The repaired link opens its Scope, which proves the classification for `n ≤ 5` only and places completeness in degrees 6 to 11 outside the roadmap. Its `numTransitiveGroups` is `0` above 5. A reader is therefore promised an owner for, say, the degree-8 container of §7.7, although §7.7 itself correctly says that no label above degree 5 is supplied.

**Repair.** Add "for `n ≤ 5` (its Layer 6); above degree 5 neither roadmap states it". The parenthetical in *No label semantics* at line 1796 would take the same qualifier.

## N01 — The §1.7 cross-reference is missing from §9.1's *Needs:* line and from the supplier contract

The new clause cites ArithmeticGaloisRepresentations §1.7, but neither §9.1's *Needs:* line (line 1629, "§§1.4, 4.1") nor that roadmap's supplier contract (lines 2101–2117) lists §1.7. Yet the converse that §9.1 consumes from §4.1 is stated for §1.7's predicate, and §4.1's own *Needs:* line is §1.7. Adding §1.7 to both would fix it.

## Verified sound

| Statement | Instances | Values computed on each side | Result; change |
|---|---|---|---|
| §9.1 new clause: IsAbsolutelyIrreducible ρ̄ is AGR §1.7's notion | `n = 0` | §9.1: Mathlib `IsIrreducible` is `IsSimpleOrder` of subrepresentations, false on `0`. AGR §1.7 requires `V ≠ 0`. Both false. | Agree; none. |
| same | `n = 1` | §9.1: a line stays irreducible over `𝔽̄`. AGR: the span of `ρ(Γ)` is `End = 𝔽`. Both true. | Agree; none. |
| same | `C₃` on `𝔽₂²` by `[[0,1],[1,1]]` (the §9.1 Check) | §9.1: `X²+X+1` splits over `𝔽₄` into two lines, false. AGR: `span{I,M,M²} = 𝔽₂[M] ≅ 𝔽₄`, dimension 2 < 4, false. | Agree; none. |
| same | `𝔽_{p²}^×` on `𝔽_p²` (AGR's Check) | AGR: span `𝔽_{p²}`, dimension 2 < 4. §9.1: over `𝔽̄` two eigenlines. Both not absolutely irreducible. | Agree; none. |
| §9.1 converse consumed from AGR §4.1 | AGR §4.1 *Needs:* line | §4.1 states it for §1.7's predicate. §9.1 *Needs:* lists §§1.4, 4.1, not §1.7. | True; N01. |
| §7.7 `T`-number via PGG Layer 6 `TransitiveGroupLabel`, degree ≤ 5 | `S₃` standard; twisted 2-dimensional `SL(2,3)` | `S₃`: container degree 3, image `S₃` = 3T2, in archived PGG Layer 6. `SL(2,3)`: degree 8, `numTransitiveGroups 8 = 0`, no label. | Matches "no numerical label above degree 5"; none. |
| Scope: transitive-group classification belongs to PGG | degree 6 | PGG Scope: classification for `n ≤ 5` only; degrees 6–11 outside. README line 2215: every degree. | Overclaims ownership; C02. |
| §9.2 *Needs:* LFR "Layer 3", Tau Ceti `HasseArf.lean` | archived LFR; Tau Ceti pin | Archived Layers 0, 1, 2; Hasse–Arf is Layer 2 (`hasseArf`, `HasseArf/Abelian.lean:50`); `HasseArf/` is a directory. | Pointers miss; C01. |
| Supplier contract: LFR Layers 2, 3, 4 | README before archiving vs archived README | Before: 2 Frobenius, 3 ramification filtration, 4 tame quotient. Archived: 2 Hasse–Arf, no 3 or 4. | Stale ids; C01. |
| §9.3 Chebotarev `hasDirichletDensity_frobeniusPrimeSet` | `ℚ(√17)/ℚ`, `C = {σ}` | Pin: density `|C|/|G| = 1/2`. 3, 5, 7 inert (17 a non-residue mod each); 2 splits (`17 ≡ 1 mod 8`). | Resolves; none. |
| §9.3 Deligne–Serre Lemma 3.2, p. 513 | `deligneserre1974` lines 231, 245–253 | p. 513: semisimple, density-1 unramified set, equal `det(1 − F_p T)`; traces only in characteristic 0. README: both hypotheses needed in characteristic `p`. | Supports; none. |
| `finite_frobenius_recognition` (headline, §9.3) | over `𝔽₃`: the trivial and the quadratic character of `ℚ(√17)`, `n = 1` | At inert 3: `X − 1` vs `X + 1`; the hypothesis fails unless `3 ∈ S`, and infinitely many such primes exist. Not isomorphic. | Holds; none. |
| same | `C₂` over `𝔽₂`: trivial plane vs Jordan block; `n = 0` | Both have `(X+1)²` but are not isomorphic; the semisimplicity instance excludes the block. `n = 0`: zero representations, isomorphic. | Holds; none. |
| Scope: Chebotarev density belongs to Chebotarev | archived Chebotarev Layers 10 and 14 | Dirichlet density (Layer 10) and natural density (Layer 14) are both there; `hasNaturalDensity_frobeniusPrimeSet` is in `FrobeniusPrimeCount.lean:108` at the pin. | Resolves; none. |
| Contract: LocalGaloisGroups conventions on `G_K` | archived LGG Conventions | `K` finite over `ℚ_p`, `G_K = Field.absoluteGaloisGroup K`, the carrier this README uses. | Agrees; none. |

- **Earlier findings.** The previous review left none to check. The diff rewrites nine link targets in `TauCetiRoadmap/ArtinRepresentations/README.md` and adds one clause to §9.1. It removes or renames no heading, layer or item, adds no target, and changes no line of `Suggested.lean`.
- **Links and cross-roadmap citations.** All 84 relative links of the README (19 distinct targets) resolve. Cross-roadmap citations resolved: AGR §1.7 and §4.1 (main); archived PGG Layer 6 and Scope; archived LFR layers, Scope and imported names; archived LGG Conventions; archived Chebotarev Layers 10 and 14 and its interface list.
- **Library declarations opened at the pins (9).**
  - Mathlib: `Representation.IsIrreducible` (`RepresentationTheory/Irreducible.lean:29`).
  - Tau Ceti: `hasseArf` (`Herbrand/HasseArf/Abelian.lean:50`), `herbrand` (`Herbrand/Basic.lean:258`), `upperRamificationGroup` (`Herbrand/Basic.lean:421`), `UpperJump` (`Herbrand/Jump.lean:42`), `tameQuotient` (`Tame/Quotient.lean:152`), `frobeniusPrimeSet` (`Chebotarev/FrobeniusPrimeSet.lean:93`), `hasDirichletDensity_frobeniusPrimeSet` (`Chebotarev/Density/Chebotarev.lean:51`), `hasNaturalDensity_frobeniusPrimeSet` (`Chebotarev/PrimeCounting/FrobeniusPrimeCount.lean:108`).
- **Seeded sample.** Only §7.7 and §9.3 contain changed lines. §9.3's locator (Deligne–Serre Lemma 3.2, p. 513) was checked against the text. §7.7's (Serre, *Linear Representations*, §7.2) is publisher-only. The other 13 sampled targets lie in text the change neither touches nor affects.
- **Automatic checks.** The worker's checks at this head all pass. The dependency check (`--movable`) gives `depcheck: 42 roadmaps, 357 edges, 0 problem(s)`, with no UPWARD or CYCLE line; AGR and the four archived roadmaps are on main.
- **Elaboration.** `lake env lean` on `TauCetiRoadmap/ArtinRepresentations/Suggested.lean` gives 11 `declaration uses sorry` warnings and nothing else. The file is unchanged since the merge base, so the signature and padding checks of earlier rounds stand.
- **Pull request text.** Read against the head:
  - Its claims about this folder hold: nine archived-roadmap links in ArtinRepresentations, the §1.7 cross-reference added with no predicate removed, no target added or removed, and no `Suggested.lean` changed.
  - The diffstat (18 files, 60 insertions, 37 deletions) matches.
  - Nothing outside the folders the pull request names is changed.
  - No other open pull request changes this roadmap.
- Overlap check: read InductionRestriction, ZerosOfLFunctions, RiemannHypothesisStatementsAndConsequences, PadicExtensionFamilies, AutomorphicLFunctionsAndLocalFactors (open heads), ArithmeticGaloisRepresentations, NumberFieldArithmetic, GL2AutomorphicRepresentationsAndTransfer (main), each one's scope. The shared objects and their owners:
  - Induced characters, Artin and Brauer induction and projective representations: InductionRestriction Layers 2, 6 and 7.
  - The top slope: PadicExtensionFamilies §2.7. The root number of a `p`-adic field: this roadmap (Layer 6), which PadicExtensionFamilies's scope also assigns here.
  - Equal-characteristic local constants: AutomorphicLFunctionsAndLocalFactors AL.3.10.3.
  - Absolute irreducibility and conductors: ArithmeticGaloisRepresentations §1.7 and Layer 3. §9.1's predicate is a kept variant.
  - The Artin symbol, the relative discriminant and decomposition groups: NumberFieldArithmetic Layers 2, 4 and 5.
  - The weight-one cuspidal class and the proved strong Artin cases: GL2AutomorphicRepresentationsAndTransfer R16.6.6 and R17.5.
  - ZerosOfLFunctions and RiemannHypothesisStatementsAndConsequences share nothing. The first leaves Artin L-functions of degree above one to AnalyticNumberTheoryPartI §2.18a. The second leaves the Riemann hypothesis of an Artin L-function to the roadmap that constructs it, and this README states none.
  - Outside these lists: AnalyticNumberTheoryPartI on main claims single ownership of the Brauer continuation of the Artin L-function (§2.18a) and of the conductor–discriminant formula (§2.2a). Layers 4.1 and 5.1 here state both. Both texts are untouched by this change, so this belongs to a separate pull request.
- Source independence: changed passages only; 2 passages compared (the new §9.1 clause with AGR §1.7, and §9.3's Deligne–Serre sentence with `deligneserre1974` lines 245–253) with 1 source, none shared. The largest share of the README's source mentions is `neukirch1999` (about 11), which is not readable legally. No layer was added, removed or reordered, so the contents were not compared again.
- Research link: Layer 8 states the weight-one dictionary of Deligne–Serre (1974, Thms 4.1, 4.6) and the proved cases of Artin's conjecture. Layers 2–6 carry Artin's formalism, Brauer's continuation and Deligne's local constants (1973), on which work toward Artin's and Stark's conjectures builds. Sources: the README summary and `deligneserre1974` §§3–4.

## Not verifiable

- Serre, *Linear Representations of Finite Groups*, §7.2 (the locator of §7.7): publisher-only; no legal copy is known, and earlier rounds recorded it as unresolved.
- The publisher-only sources listed in earlier rounds (`neukirch1999`, `serrelocal`, `tate1979`, `tate1984` and others) are untouched by this change and were not sought again.

## Source issues

- none

## For the human reviewers

- Not tested: `neukirch1999`, the source the README body cites most (about 11 mentions), and `serrerep` (§7.7's locator) are publisher-only. No review round has compared the README's wording or arrangement with them.
