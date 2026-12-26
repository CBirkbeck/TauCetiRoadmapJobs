# FIX-PKG-InterpolationAtRetainedPlaces~3

One review, `REV-PKG-InterpolationAtRetainedPlaces~2`. It raises one finding, F01 (its Summary calls it R01), one small correction (C01) and one format note (N01). All three were applied. The "Questions for the author" and the section "For the human reviewers" list no finding, and nothing was changed for them.

## F01 (P2) — applied

Conventions, Sources and status. Old: "…serve as comparisons and locators, never as inputs of a route." New: the theorem clauses are proved in the collection's Lean development under their stated hypotheses, in the files the Locators lines name. The primed clauses and the 1.1(b) preorder remark have no declaration there. T1 routes take no library step; T2 routes name the library's steps.

The finding is right. The filed Statuses paragraph ends with two sentences: "Definitions specify the objects of the cited declarations; theorem clauses are proved in the collection's Lean development under their stated hypotheses. A statement only a manuscript makes is one the manuscript states." The README did not carry them, and the sentence it had instead ("never as inputs of a route") contradicted its own T2 routes. Example: step 4 of 5.22 rests only on the library files it names.

I checked the filed status before writing it down:

- **No `sorry` in the named files.** All 45 library files the Locators lines name are in the worker's cache at commit 25d68c0: Fr/{Mark, …, Dial}, Re/{Tin, Capacity, Sale}, RP/{Blend, …, Depth}, Re/Local/{Annex, Dual, Rix}, RM/{Dispatch, …, Price}, RC/W/{Tag, Slope}, RC/Analytic/Box and ER/Flux/{Rich, Broad, BroadGate, Pool, OrePi}. None contains `sorry`, `admit`, an `axiom` declaration or `native_decide`.
- **No `sorry` in what they import.** I followed their `import OAI.…` lines to a closure of 361 modules. 344 of them are cached, and none of those contains any of the four. 17 are not cached (listed under Doubts).
- **PrismAPI.** It is `class PrismAPI : Prop` (OAI26lib RankCircuits/Prism.lean). The library files take it as an instance argument, for example `variable [PrismAPI]` in RC/W/Tag.lean before `tag_mul_cancel`, and `[PrismAPI] [IsGalois ℚ K]` in Fr/Crayon.lean. The README states those clauses "under PrismAPI" too.

The review's proposed sentence needed two corrections.

1. **"At those declarations" overclaims.** Some clauses are proved by declarations that the Locators lines do not name:
   - 2.7(a): `side_pos`, `side_lo`, `side_hi`, `log_side_lo`, `log_side_hi`, `In.surj`, `In.abs` and `In.diam` in Re/Tin.lean;
   - 6.20(a): `Gems.Shape.finite_code` in ER/Flux/Broad.lean;
   - the count and cap sums of 6.21(a): the private `sizes` in ER/Flux/OrePi.lean.

   So the new sentence says "in the files those lines name".
2. **"The unprimed theorem clauses" is too broad.** The remark in 1.1(b) that "stronger" is a preorder is unprimed but has no declaration: Fr/Mark.lean defines `Stronger` and proves nothing about it. The remark is not in the filed §1(b) either. It holds because implication is reflexive and transitive. So the new sentence names it next to the primed clauses as resting on the routes written here.

I compared every other theorem clause of 1.1–6.21 and 5.22 with the declaration list of its files, and each has one. Some examples:

- 1.2: `exists_recast₂`, `pass_iff`, `shade`, `shade_iff`.
- 2.8: `Small.mono` through `ent_le` and `box_iff`.
- 3.12: `rad_le`, `rad_bound`, `batch_units`.
- 4.15(a): `fore_le` through `le_aft`.
- 5.16(b): `blend_add`, `blend_mul`, `blend_O`, `of_blend`, `of_wave`.
- 5.18: `braid_at`, `weave_in`, `weave_cost`, `warp`, `weave_floor`.
- 5.22: `Mesh.price` (RP/Value.lean). It takes `0 ≤ h`, `[Flow.Laws G.flow]` and `[Probing G]`, as 5.22 states.

Pattern search:

- **Library files in routes.** A grep of the README for `.lean` outside the Locators lines finds them only in T2 routes: the two T2 bullets of the 5.16 route and steps 3–4 of the 5.22 route. So "a T1 route takes no step from the library" holds.
- **Manuscript statements.** Each Comparison and Classification line that reports a manuscript statement makes M2 its subject: 2.7, 2.9, 3.12, 5.16, 5.17 and 5.19. So "a statement only a manuscript makes is said to be the manuscript's" holds.
- **Other files.** The References entry for OAI26lib ("consulted as text for definitions and routes") does not contradict the new sentence. The manifest's "Comparison only" notes are on the two manuscripts alone. `Suggested.lean` says nothing about status. No other text needed a change.

## C01 (small correction) — applied

Boundaries, fourth bullet. New sentence at its end: "The uniform fees of the family's headline (SimultaneousArithmeticRealization §4.17(a)) contain Laws, Harvest and the packet estimates for the setup of every host; Laws contains Grading and Probing (PressureLawsAndTaggedPackets §2.5), and Grading contains the flow laws (PressureLawsAndTaggedPackets §2.3)."

Verification:

- **SimultaneousArithmeticRealization §4.17(a).** The section reads the same in all three candidate board designs (the DESIGN branches of chris-x63, chris-x64 and chris-x65). Score(P, K0) is Laws(P), Harvest(P) and Packets(P, K0/10^8). Uniform(K0) asks Score(setup of h's kit, K0) for every host h. The filed §17(a) of that roadmap says the same.
- **PressureLawsAndTaggedPackets §2.5,** at the head of its pull request: `Laws(P) = Probing(P) ∧ Grading(P) ∧ Angular(P) ∧ Sensors(P)`.
- **PressureLawsAndTaggedPackets §2.3:** Grading(P) holds when the flow satisfies the flow laws (1.8) and further clauses.

The review suggested PressureLawsAndTaggedPacketsPartXI §1.2(c′) for "Laws contains Grading". I cite PressureLawsAndTaggedPackets §2.5 instead, because that is where Laws is defined as a conjunction that includes Grading. Probing is added because it is in the bullet's own list and Laws contains it.

The sentence says "for the setup of every host", because the uniform fees supply these hypotheses for the setups of hosts, not for every setup. PrismAPI is not among them, and the sentence does not claim it.

## N01 (format note) — applied

`sources.toml`, OAI26lib locator. Old: "…located: EllipticRank/{Production, Ambient/Perform, Ambient/Delivered, Ambient/Premiere}, EllipticRank/FQ/Kiln/Many; each section…". New: "…located: EllipticRank/{Production, Ambient/Perform, Ambient/Delivered, Ambient/Premiere}; each section…".

The README and `Suggested.lean` name no file under FQ/Kiln (checked by grep). The Comparison of 6.21 names the product batch of GlobalAndLocalRegistersPartV without a path. So the entry was dropped and no path was added to the README.

## Adversarial pass on the changed text

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Theorem clauses proved in the library, in the files the Locators name | 2.7(a) and (b) (T1); 5.22 (T2); 6.20(a) | 2.7(a): side_pos, side_lo, side_hi, log_side_lo (x ≤ log side x), log_side_hi (needs 0 ≤ x, as stated), In.surj, In.abs, In.diam, mod_inj; 2.7(b): log_card with [Finite I] [Finite α] [Nonempty α] and injective f, log_card_le adds 0 ≤ x, as stated; 5.22: Mesh.price with 0 ≤ h, flow laws, Probing; 6.20(a): finite_code with ∀ c, 0 < mass c | each clause matches its declaration's hypotheses | "in the files those lines name", not "at those declarations" |
| The same, for a primed clause | 1.3(a′) | tag_mul_cancel lies after `variable [PrismAPI]`, and no declaration of RC/W/Tag.lean drops it | not in the library | primed clauses named as exceptions |
| The same, for the 1.1(b) preorder remark | Fr/Mark.lean | `Stronger` is a def (∀ x f, m.check x f → n.check x f); no refl or trans lemma; m ⇒ m, and (m ⇒ n, n ⇒ o) gives m ⇒ o | true, no declaration | named as an exception |
| Sorry-freeness of the development | 45 located files; the import closure | 45 of 45 have no `sorry`, `admit`, `axiom` or `native_decide`; 344 of the closure's 361 modules cached, none with any of the four; 17 not cached | borne out as far as it can be read | none |
| "A T1 route takes no step from the library" | every route line | `.lean` outside the Locators lines: 5.16, two T2 bullets; 5.22, steps 3 and 4 (T2); no T1 route | true | none |
| "A statement only a manuscript makes is said to be the manuscript's" | Comparisons of 2.9, 3.12, 5.16, 5.17, 5.19; Classification of 2.7 | each makes M2 the subject ("M2 Theorem 8.19 subtracts …", "M2 recalls …") | true | none |
| Uniform fees contain Laws, Harvest, the packet estimates | SimultaneousArithmeticRealization §4.17(a), three designs; K0 = 10^12 | Score = Laws ∧ Harvest ∧ Packets(P, K0/10^8), so c = 10^4 at K0 = 10^12; only for the setups of hosts | true for hosts' setups | "for the setup of every host" |
| Laws contains Grading and Probing; Grading contains the flow laws | PressureLawsAndTaggedPackets §§2.5, 2.3 at its head | Laws = Probing ∧ Grading ∧ Angular ∧ Sensors; Grading = flow laws ∧ fresh desks ∧ liquid ∧ merge ∧ image ∧ kernel | true | cited there |
| N01, locator | README and Suggested.lean | 0 mentions of Kiln or FQ/ | the entry located nothing | removed |

No Check or worked example uses the changed text. The Lean file is unchanged.

## Checks

Elaboration: `lake env lean packages/InterpolationAtRetainedPlaces/Suggested.lean`, run from the content checkout. It gives four warnings `declaration uses 'sorry'` (lines 62, 71, 84, 95) and nothing else.

`#check @name` on the six declarations (`side`, `log_card_le_mul_log_side`, `log_card_le_mul_add_two`, `chunk`, `eq_of_chunk_eq_of_modEq`, `finite_setOf_codeVolume_le`), in one scratch copy of the file: every type agrees with `signatures.md` and with README 2.7(b), 2.11(a) and 6.20(a). Nothing changed.

Dependency check:

```text
depcheck: 156 roadmaps, 824 edges, 0 problem(s)
```

No UPWARD, CYCLE or moved line. There is one edge more than in the last round (823). It comes from the new citations of PressureLawsAndTaggedPackets §§2.3 and 2.5 in the Boundaries bullet. That roadmap is earlier in the merge order and was already a supplier.

Section check:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); SimultaneousArithmeticRealizationPartII (#8905 at 31ebd7a); PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3); PressureLawsAndTaggedPacketsPartXI (#8338 at 820666f); RestrictionSpacesOfStations (#9131 at 6d21986); PressureLawsAndTaggedPacketsPartV (#8425 at aa68aba); PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448); RestrictionSpacesOfStationsPartII (#9230 at c369113); RestrictionSpacesOfStationsPartIV (#9137 at b1f4b7f); RestrictionSpacesOfStationsPartV (#9182 at 6bc38e1); SimultaneousFeasibilityOfPrices (#8975 at a3ca37f); GlobalAndLocalRegisters (#9167 at e7d3cee)
sections: 0 finding(s) against 8adc4cb04764 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No numbered section changed, and no *Needs:* line changed. The worker's citation-table check finds no changed unit that cites a roadmap, so this report owes no citation table. The README scans (LaTeX, process residue, PR numbers, private paths, target ids) are clean.

## For the maintainer

- No section id changed, no Lean name changed, and `Suggested.lean` is unchanged. Nothing other roadmaps cite was touched.
- The Conventions now carry the filed status. The library was read as text at commit 25d68c0 and not built (Doubts, below).
- The review's second question (whether 6.20(a) is meant to be owned here) and its first (section ids for Parts III–V in the Boundaries) are not findings, and this round leaves them alone.

## Filed text

| Filed section | Here | Disposition |
| --- | --- | --- |
| Statuses paragraph | Conventions, Sources and status | reworded. The filed sentences ("Definitions specify the objects of the cited declarations; theorem clauses are proved in the collection's Lean development under their stated hypotheses. A statement only a manuscript makes is one the manuscript states.") are now carried in the README's own words. The primed clauses and the 1.1(b) preorder remark, which are not filed, are named as having no declaration in the library |
| Scope paragraph | Scope and ownership, Boundaries, fourth bullet | reworded. The filed "The uniform fees contain them all (SAR §17(a))" is now carried, cited as SimultaneousArithmeticRealization §4.17(a), the id its candidate designs carry (the same mapping as in the package report) |

No row reads `corrected:`. This round departs from no filed statement.

## Beyond the filed text

- In the status sentence: the two named exceptions (the primed clauses and the 1.1(b) preorder remark), and the sentence that a T1 route takes no step from the library and a T2 route names the library's steps.
- In the Boundaries sentence: the citations PressureLawsAndTaggedPackets §2.5 (Laws contains Grading and Probing) and §2.3 (Grading contains the flow laws), and the restriction "for the setup of every host". The filed sentence cites only SAR §17(a).

## Doubts about the filed text

None about its truth. The check has two limits:

- **17 modules not read.** These modules of the import closure are not in the worker's cache, so I could not read them: RankCircuits.DeskTheory.{Carry, Tuple}, Rectangle.Standard, Rectangle.Probe.Glue, Cash.{NSA, Lemmas, Search, Rule, L.Mask, L.Box}, Trop.Tactic, HX.{Finite, Simp}, NSA.{Named, Licit}, Config.Basic and Internal.ProofLocalInstance. Most look like tactic and configuration modules.
- **Not built.** The library was read as text and not compiled.

The status stays as filed.
