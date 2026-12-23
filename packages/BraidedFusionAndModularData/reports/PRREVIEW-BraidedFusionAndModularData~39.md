# Review of BraidedFusionAndModularData (pull request #6759 at fe5cf37)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 13 changed lines since `8cfa2e6`. I checked the two rewritten passages (the Deligne-product sentence of §0.2 and the matching sentence of the supplier contracts) against the two supplier sections they cite as those stand at this head, against [EGNO] §§8.6 and 8.20, against the roadmaps that cite §0.2, and against the fingerprint record and the description. No finding: the braiding on the split semisimple model is now stated once, in PivotalSpherical §6.4 as this pull request extends it, and §0.2 keeps the transport to the finite Deligne product, the centralizing-image functor and `C ⊠ C^revBraided → Z(C)` as its own targets, so nothing that §0.2 supplied to its consumers is lost. One small correction and one format note, neither blocking; nothing is left for a human to decide.

## C01 — The description states no order with the two open pull requests that rewrite the same supplier-contract sentence

A three-way merge of this folder's README with its copy at the heads of #6762 and #6845 conflicts in one place each time: the sentence of `### From FiniteTensorAndExactModuleCategories and TensorMoritaAndCentres` that on `main` begins "The braided Deligne refinement and the equal-FP-dimension fully faithful equivalence criterion are constructed in 0.2 and 1.2 here." This pull request replaces that sentence; #6762 and #6845 each keep it and append their own sentences to its paragraph (for their §3.4 and Layer 5). Whichever merges second must be rebased, and the rebase is not mechanical: the kept sentence would then say again that 0.2 constructs the braided Deligne product, which this change assigns to PivotalSpherical §6.4. The description names neither pull request. A sentence such as "This conflicts with #6762 and #6845 in the FiniteTensorAndExactModuleCategories contract paragraph of BraidedFusionAndModularData; whichever merges later is rebased and keeps this pull request's wording of the first sentence" would settle the order. (#6418 and #7707 merge cleanly with this head.)

## N01 — The `*Needs:*` line of §0.2 still gives one purpose for PivotalSpherical §6.4

Line 70 reads "PivotalSpherical §6.4 for its fusion comparison". The paragraph above it now also consumes that section's braiding on the split semisimple model. The edge is the same, so nothing is lost mechanically; "for its fusion comparison and the braiding on the split semisimple model" would make the line agree with the text.

## Verified sound

The previous report on this folder is of another pull request (#7707, an added §1.3) and accepted it with no finding; there is no earlier finding to recheck at this head.

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| §0.2: braiding on `C ⊠ D` consumed from PivotalSpherical §6.4 (componentwise `β ⊗ β` on pure tensors, extended to `Mat_`) | semion ⊠ semion^rev, object `s ⊠ s` | self-braiding `i · (−i) = 1` on `s ⊠ s`; twist `i · (−i) = 1`; matches the boson of the toric-code centre | true; hexagons hold componentwise | none |
| §0.2: `C ⊠ C^revBraided → Z(C)` braided, `β^rev_(X,Y) = (β_(Y,X))⁻¹` | semion; symmetric `Rep(C₂)` | semion: `FPdim = 2·2 = 4 = FPdim Z`, four simples with twists `1, i, −i, 1`; `Rep(C₂)`: both images coincide (β = β⁻¹), intersection of order 2, not faithful on classes | true; [EGNO] Proposition 8.6.1 and (8.18), reverse braiding as Definition 8.1.4 | none |
| §0.2: transport to the finite Deligne product of FiniteTensorAndExactModuleCategories §0.4 | fusion `C`, `D` over algebraically closed `k` | §0.4 there states the comparison with the split semisimple product of PivotalSpherical §6.4; simples `S_i ⊠ T_j` on both sides, count `rank C · rank D` | provider exists; the braided transport is a target of §0.2 as the text says | none |
| §0.2 at the merge base against the head (fingerprint kind `editorial`) | base: "Give the braided Deligne product and the induced braided functor … as explicit targets"; head: consume, transport, construct the induced functor | both ask for a braided finite Deligne product, the centralizing-image functor and the centre functor; the head asks for no new hypothesis or conclusion; the braiding is forced on pure tensors, so the transported one is the base's | `editorial` holds: a completion of the base text proves the head's | none |
| Supplier-contract sentence (line 306) | against §0.2, §1.2 and PivotalSpherical §6.4 at this head | §6.4: "This section owns the braiding on this model"; §0.2: transport and centralizing-image functors; §1.2: "Own the fully faithful equal-FP-dimension tensor-functor criterion" | each clause true | none |
| Consumers of §0.2 for the braided Deligne product (QuantumGroupModularData §2.3 and its contracts) | "§0.2's braided Deligne product" | still stated in §0.2, on the finite product, by transport | citation holds | none |
| §1.2 (uses §0.2): `C′ ≃ Vec_k` iff the functor of §0.2 is an equivalence | semion; `Rep(C₂)` | semion: 4 = 4, equivalence; `Rep(C₂)`: `C′ = C`, functor not full on simples | unchanged and consistent with the new §0.2; [EGNO] Proposition 8.20.12 read | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.2 | PivotalSpherical §6.4 | yes, at this head (the section is on main; this pull request extends it) | yes: `C ⊠ D := Mat_ (C ⊗ₖ D)` for split finite semisimple factors, fusion for fusion factors, and, as extended here, the braiding for braided factors with both hexagons | hypotheses cover braided fusion `C`, `C^revBraided` over algebraically closed `k` |
| §0.2 | FiniteTensorAndExactModuleCategories §0.4 | yes, on main | yes: finite Deligne product, componentwise monoidal structure, simples `S_i ⊠ T_j`, comparison with the split semisimple product of PivotalSpherical §6.4 | the braided structure is not stated there and is §0.2's own target |

- Source locators read: [EGNO] Proposition 8.6.1 with (8.18), Definition 8.6.2, Proposition 8.6.3 (EGNO lines 10333–10346); Proposition 8.20.12 and its corollary (EGNO lines 12225–12243). 2 locators, both support §0.2 as written.
- Library at the pins: Tau Ceti `CategoryTheory/Linear/DeligneProduct/` (Basic, Monoidal, Rigid, Semisimple, Currying, SingleObj) holds no braided structure on the Deligne product, so neither §0.2's nor PivotalSpherical §6.4's braiding target is already proved.
- Cross-roadmap citations resolved: the 2 rows above; PivotalSpherical §6.4's own needs (its Layer 3, Mathlib, Tau Ceti) do not return to this roadmap, so no cycle.
- Record kept: no layer, section or item of the README at the merge base is removed, renumbered or retitled; `Suggested.lean` and `metadata.toml` are unchanged; the other files the pull request changes are its own two roadmap folders and its fingerprint record.
- Automatic checks: all passed. Dependency check: `depcheck: 101 roadmaps, 431 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 8cfa2e6e30aa (CYCLE, UNRESOLVED and HELD block)`. No supplier gap. Elaboration of `Suggested.lean`: no error, 15 `sorry` warnings and nothing else; no declaration changed, so signatures and the one-tactic probe were not repeated.
- Overlap check: read PivotalSpherical (main, and at this head), QuantumGroupModularData, ConcreteFusionCategories, CubicBraidAlgebrasAndPathRigidity (this pull request), and this roadmap at #6418, #6762, #6845, #7707; the braiding on the split semisimple Deligne model is owned by PivotalSpherical §6.4 alone, its transport and the centre functor by §0.2; nothing else shared.
- Filed text: none found.

Source independence: changed passages only; 2 passages (the §0.2 sentence and the contract sentence) compared with 1 source (EGNO §§8.6, 8.20), none shared; largest share of the locators EGNO; contents not compared, since no layer is added, removed or reordered.

Research link: §0.2 is the functor `C ⊠ C^rev → Z(C)` whose being an equivalence defines factorizability, Etingof–Gelaki–Nikshych–Ostrik (2015) §8.6 and Proposition 8.20.12, and Drinfeld–Gelaki–Nikshych–Ostrik (2010) Proposition 3.7; the roadmap's modular identities and Verlinde formula rest on it. From the README and EGNO §8.6.

Scope: mainstream mathematics — the change adds no section, target or source. The headline sources are Etingof–Gelaki–Nikshych–Ostrik, Tensor Categories, AMS Mathematical Surveys and Monographs 205 (2015), and Drinfeld–Gelaki–Nikshych–Ostrik, Selecta Math. (N.S.) 16 (2010); venues as recorded from the Crossref record in the earlier review of this folder.

## Not verifiable

- nothing

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- none
