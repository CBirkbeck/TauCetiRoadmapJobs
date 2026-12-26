# Review of ModularCategoryCongruenceAndGalois (pull request #7706 at 3461880)
**Verdict:** accepted

**Summary.** An incremental re-review of the 4 lines changed since `4e02ff3`: one sentence added to §6.3, saying that the product formula dim(C ⊠ D) = dim C · dim D belongs with PivotalSpherical Layer 6. The sentence is true, it settles the previous small correction C02, and it changes no statement; the pull request's title and description were read against this head and agree with it. No finding, no small correction and no format note; the stale fingerprint record entry stays deferred to its own file, and nothing is left for a human to decide.

## Deferred findings

- D01 — stands

## Previous findings

- The previous report (of `4e02ff3`) had no finding R01, R02, …; its two small corrections are accounted for here.
- C01 — not repaired: deferred (D01)
- C02 — repaired: §6.3 now reads "This product formula belongs with PivotalSpherical Layer 6, which defines the global dimension and the Deligne product."

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| §6.3 new sentence: PivotalSpherical Layer 6 defines the global dimension and the Deligne product | PivotalSpherical at this head | §6.2 defines `normGlobalDim` (pivot-free dim C); §6.4 defines `C ⊠ D := Mat_ (C ⊗ₖ D)`; both under "Layer 6: dimensions at the fusion bar" | true | none |
| §6.3: dim(C ⊠ D) = dim C · dim D (the statement the sentence is about; text unchanged) | Fibonacci ⊠ Yang–Lee; Vec(C₂) ⊠ Vec(C₃) | (1+φ²)(1+φ⁻²) = 2 + φ² + φ⁻² = 2 + 3 = 5, norms 1, φ², φ⁻², 1 sum to 5; 2 · 3 = 6 = six invertible simples | holds | none |
| §6.3: ε_γ(C ⊠ D) = ε_γ(C) ε_γ(D) (rests on the formula) | Fib ⊠ Fib^γ, γ(√5) = −√5 | dim = 5, γ(√5)/√5 = −1; ε_γ(Fib) ε_γ(Fib^γ) = −1 by the cocycle rule with γ² fixing √5 | holds | none |

The rows for the untouched statements stand as in the previous review, of `4e02ff3`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 6.3 | PivotalSpherical §6.1 | main and this head | yes | squared norms, independent of the isomorphism for objects with scalar endomorphisms |
| 6.3 | PivotalSpherical §6.2 | main and this head | yes | pivot-free global dimension |
| 6.3 | PivotalSpherical §6.4 | main and this head | yes | Deligne product, simple classes are pairs; the dimension formula is §6.3's own target |
| 6.3 | PivotalSpherical §6.9 | main and this head | yes | σ(normGlobalDim C) ≥ 1 for every embedding of the algebraic scalars into ℂ |
| 6.3 | PivotalSpherical §11.4 | main and this head | yes | dim Z(C) = (dim C)² |
| 6.3 | PivotalSpherical §12.3 | this pull request | yes | dim(C^γ) = γ(dim C); the reworded hypothesis ("over the commutative ring k of 12.1") covers the use |
| 6.3 | PivotalSpherical §§12.5–12.6 | this pull request | yes | linear monoidal (C ⊠ D)^γ ≃ C^γ ⊠ D^γ and braided Z(C)^γ ≃ Z(C^γ), both kept by the supplier's revision |
| 6.3 | BraidedFusionAndModularData §3.1 | main | yes | Gauss sums with product dim C |

- Changed passage: one sentence (README lines 378–380); it names an owner in prose, adds no target, no source, no *Needs:* item and no pull-request number.
- Supplier at this head: PivotalSpherical changed since `4e02ff3` (Layer 12 Checks, the product pivotal structure of §12.5, Examples and Dependencies); §§6.1, 6.2, 6.4, 6.9, 11.4, 12.1–12.3, 12.5 and 12.6 keep their ids and the statements used here; its consumer list now names the sections Layer 6 uses.
- Ownership of the product formula: absent from PivotalSpherical on main (0 occurrences); stated at the head of open pull request #6759, `TauCetiRoadmap/PivotalSpherical/README.md` line 262, which cannot be cited as a supplier. The new sentence and the description record the intended owner.
- The pull request's text against the head: 6 paragraphs read. Layer 12 and Layer 6 added, the new supplier TensorGroupActionsAndEquivariantization §0.3, the further sections PivotalSpherical §§6.1–6.2, 6.4, 12.1–12.3, 12.5–12.6 and BraidedFusionAndModularData §§0.1 and 3.1 (§§6.9, 11.4, 0.2, 1.2, 3.3 were cited on main already), the unchanged Lean declarations, the "belongs with PivotalSpherical Layer 6" sentence and the commit authorship all agree with the head; no section or declaration is removed.
- Dependency check: `depcheck: 139 roadmaps, 685 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 75ec32675d5a (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` on `Suggested.lean` gives four `sorry` warnings and nothing else; the file is unchanged since `4e02ff3`. Automatic checks: all passed.
- Fingerprints: the nine units of Layers 0–5 change only through the Summary sentence, editorial in substance; the record's entry is stale (D01, outside this folder). No file outside the two roadmap folders and the record changes; `metadata.toml` has `core = true`.
- Filed text: none found.

Overlap check: read BraidedFusionAndModularData (main and open revisions), QuantumGroupModularData and ConcreteFusionCategories; nothing shared beyond the product formula for the global dimension of a Deligne product, stated in §6.3 here and in PivotalSpherical §6.4 at the head of #6759; no owner on main, intended owner PivotalSpherical Layer 6, as §6.3 now says.

Source independence: changed passages only; 1 passage (the added sentence) compared with 2 sources ([NRWZ] §3, [DLN]), none shared: it is a statement of ownership with no counterpart in either; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: Layers 0–5 are Theorem II of Dong–Lin–Ng (2015), built on Ng–Schauenburg (2007, 2010) and Sommerhäuser–Zhu (2008). §6.3 is the categorical dimension signature of Ng–Rowell–Wang–Zhang (2022, Definition 3.1, Lemma 3.3) and the central-charge identity in the proof of their Theorem 4.1, used there for Witt-group invariants. This rests on the README and NRWZ.

Scope: mainstream mathematics — Layer 6 rests on Ng–Rowell–Wang–Zhang, Advances in Mathematics 404 (2022), 108388, and Dong–Lin–Ng, Algebra & Number Theory 9 (2015), 2121–2166, both verified from their arXiv journal-reference fields; Galois conjugate fusion categories also appear in Etingof–Nikshych–Ostrik Remark 2.5; no cited author is the pull request's author.

## Not verifiable

- [NRWZ] in its published form (Advances in Mathematics 404, 108388): locators were checked against arXiv v3 only, in the previous review; the change touches none.
- The description's application to Lin–Zheng (arXiv 2612.20629): not read; the README does not rely on it.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- none
