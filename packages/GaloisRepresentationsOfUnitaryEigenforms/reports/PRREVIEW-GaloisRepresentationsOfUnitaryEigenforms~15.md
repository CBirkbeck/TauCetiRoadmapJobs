# Review of GaloisRepresentationsOfUnitaryEigenforms (pull request #3429 at 08d5774)
Folder: `TauCetiRoadmap/ShortGRH/GaloisRepresentationsOfUnitaryEigenforms/`
**Verdict:** accepted

**Summary.** An incremental re-review, of 0 changed lines in the folder since `85c96fe`, that reads the pull request's title and description against this head: accepted, with no finding, one small correction and no format note. The correction is to the description, which still names Caruso's radius-indexed Frobenius isomorphisms as the proof route for the injectivity of Frobenius on `B_max`, while PadicPeriodRings §4.1 at this head follows Brinon's direct proof. The supplier sections this roadmap cites were changed since `85c96fe` and still say what it cites them for; the scope question for the human reviewers stands as before.

## C01 — The description names Caruso's Frobenius isomorphisms as the injectivity route; the head uses Brinon's proof

A reader of the description would look in PadicPeriodRings §4.1 for an argument through the radius-indexed rings `A_r ≅ A_(pr)` and not find it. The description says: "The supplier now cites Caruso’s radius-indexed Frobenius isomorphisms as the injectivity proof route." At this head the paragraph on Frobenius injectivity in PadicPeriodRings §4.1 (`TauCetiRoadmap/PadicPeriodRings/README.md`, lines 423–434) follows Brinon, *On the injectivity of Frobenius on p-adic period rings*, Lemmas 1–3 and Proposition 1: with `x = [p^♭]/p`, `A_max/p ≅ (O_C^♭/p^♭)[x]` and `φ(x) = p^(p−1)x^p`, the reduction of an element of `ker φ` lies in every `(x^(pm))`. Caruso remains in the References (line 610) for the radius-indexed rings and `A_1 = A_max` only, and a new reference (Brinon, Proc. AMS 150 (2022), line 609) is added that the description does not mention.

The sentence that would be right: "The supplier now follows Brinon's direct proof of the injectivity of Frobenius on `A_max` and `B_max` (Lemmas 1–3 and Proposition 1 of *On the injectivity of Frobenius on p-adic period rings*), valid for every perfect residue field and for `p = 2`; Caruso is kept as the reference for the radius-indexed rings."

## Previous findings

- The previous report (of `85c96fe`) had no finding, no small correction and no format note; there is nothing to account for.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| Conventions (lines 106–112): potentially crystalline means crystalline over one finite extension of the local base; equivalence with the `B_max` conditions for finite-dimensional `ℚ̄_ℓ`-representations is CrystallineRepresentationsAndKisinModules §7.2(g) | a ramified character `ψ` of finite order; the direct sum `⊕_n ψ_n` of characters of conductor exponent `n`; `ℚ̄_ℓⁿ` of 10.3 | `ψ`: trivial on `G_L`, `L` fixed by `ker ψ`: crystalline over `L`, not over the base. `⊕ψ_n`: each `1⊗e_n` fixed near `1`, so near-`1` spanning holds; no single `L` trivialises all `ψ_n`. `ℚ̄_ℓⁿ`: dimension `n` over `E = ℚ̄_ℓ` | the supplier's sharpened wording (one common extension; near-`1` spanning is weaker on infinite sums) agrees with the Conventions; §7.2(g)'s hypothesis is met in 10.3 |
| Brinon's route as PadicPeriodRings §4.1 states it (the subject of C01) | `x = [p^♭]/p`; `p = 2`; `p = 3` | `φ(x) = [p^♭]^p/p = (px)^p/p = p^(p−1)x^p`: `2x²` for `p = 2`, `9x³` for `p = 3`; mod `p` this is `0`, so `ker φ` mod `p` is not read off directly and the ideal estimates are needed | the formula in the supplier is right; the description's sentence names another route |
| Route of 10.3 (b) (lines 1773–1783): §7.2 (b), (c), (g) and §§7.3, 7.4 of the supplier as cited | each part opened at this head | (b) line 1740: predicate ⇔ `MaxAdmissible`; (c) line 1746: `PotentiallyMaxAdmissible` ⇔ crystalline over some `L` (finite-dimensional `ℚ_p` domain of Layer 7); (g) line 1781: no finiteness, potential part for finite dimension over any `E` | the parts say what 10.3 uses them for; the labels (b), (c), (g) are unchanged |

The rows for the untouched statements stand as in the previous review, of `85c96fe`.

- Changed passages in the folder: none (0 lines since `85c96fe`); against the base the folder differs by 43 lines, no heading, layer, declaration or *Needs:* line added or removed.
- Files changed outside the folder since `85c96fe`: the READMEs of PadicPeriodRings, CrystallineRepresentationsAndKisinModules, AbelianSchemesWithThetaStructuresAndTheirCohomology and PadicComparisonForFunctorCohomology, all folders the pull request owns; the diff against the base outside those folders and the family index is empty.
- Cross-roadmap citations resolved at this head: PadicPeriodRings §4.1 (line 404), §4.3 (line 524, "Crystallinity by the comparison map" at line 534); CrystallineRepresentationsAndKisinModules §1.3 (line 206), §3.1 (line 575), §7.2 (line 1700; parts (b), (c), (f), (g)), §7.3 (line 1805), §7.4 (line 1852).
- The description against this head, sentence by sentence: 1 sentence contradicted (C01); the others checked hold: the predicate of §4.3 and its generality, the import in §3.1 and the equivalence in §7.2(g) through `φ(B_max) ⊆ B_cris`, arbitrary `E ⊆ E′` in the coefficient-extension theorem, the maximal period rings and the ramified presentation in PadicPeriodRings §4.1, PadicHodgeTheory §0.5 consuming them, the two Colmez references separated, and the three changed `Suggested.lean` files differing from the base in comments only.
- Library: `BDeRhamPlus` is at `Mathlib/RingTheory/Perfectoid/BDeRham.lean` line 75 at the pin, as the description says of Mathlib's de Rham rings. `Suggested.lean` declares nothing, so there is no `#check @name` comparison and no one-tactic probe.
- Seeded sample: none of its targets lies in a changed passage (there is none); not checked again against the sources.
- Automatic checks: all passed. Dependency check: `depcheck: 42 roadmaps, 356 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` gives no output (exit 0).

Overlap check: read CongruencesOfTwistedThetaLifts, BaseChangeAndGaloisRepresentationsForUnitaryGroups and IdelicReciprocityCountsAndCyclotomicClassGroups as in the previous reviews; nothing new is shared. The crystalline predicate is owned by PadicPeriodRings §4.3, the auxiliary `B_max` predicates and their comparison by CrystallineRepresentationsAndKisinModules §§3.1, 7.2, both cited here; the local conditions of 1.3 are owned here. No open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only; 0 passages compared with 0 sources (the folder has no changed passage). Largest share of locators: [ShortProof], some 45 section references. No layer is added, removed or reordered, so the arrangement was not compared.

Research link: Layer 10 identifies the route's representations, local conditions and Selmer modules with the standard objects of Harris–Taylor (2001), Labesse (2011) and Barnet-Lamb–Gee–Geraghty–Taylor (2014), from which 5.9, 7.3, 8.2 and 8.4 are adapted. This rests on the README's *Origin* lines and its supplier sections.

## Not verifiable

- The seeded sample lies wholly in untouched text and was not checked again against its sources.
- Brinon's manuscript was not opened: C01 rests on what PadicPeriodRings §4.1 says at this head, not on the source; only the identity `φ(x) = p^(p−1)x^p` was recomputed.
- The sibling roadmaps' own changes were read only at the sections cited here and those the description names; each has its own review.
- [ShortProof] was not opened in this round: no changed passage cites it.

## Source issues

- none

## For the human reviewers

- Scope: the route's main source, [ShortProof], is a GitHub repository at a fixed commit (README, References), not a refereed text; the opening presents it as a proof of the Riemann hypothesis for Dirichlet `L`-functions. Layer 10 rests on published theory.
- Not tested: [ShortProof], the source with the largest share of locators (some 45), was read in earlier rounds only at four declarations; wording elsewhere and the arrangement were not compared with it.
