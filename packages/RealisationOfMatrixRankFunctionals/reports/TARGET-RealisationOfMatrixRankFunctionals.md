# TARGET-RealisationOfMatrixRankFunctionals: triage report

**Verdict: design.** Name RealisationOfMatrixRankFunctionals (kept), with no base and no owner. The brief is `packages/RealisationOfMatrixRankFunctionals/target.md`. It has six final targets, T1–T6, which are the filed §§1–6, and seven generality decisions, G1–G7. The manifest is `packages/RealisationOfMatrixRankFunctionals/sources.toml`, with keys AAC26 and Li21. No text was requested, and no `needs-references.toml` was written.

## What I read

- **The issue.** The brief quotes the issue with "[... truncated]", so I read the full issue body of board issue #36844 (TauCetiProject/TauCetiRoadmapJobs). I read every section: §§1–6 with routes and Checks, the "Not in this roadmap" list, Why, Known sources and Licence.
- **The open sibling targets, in full.**
  - RealisationOfMatrixRankFunctionalsPartII (#36931);
  - LatticeSystemsWithRealScalingAndPlaces (#36869);
  - EntropyProfilesAndGaussianModels (#36875) and its PartII (#36876).

  The other open entries (the ExplicitConsequencesOfAbc pair, and the ArithmeticTensorPricesPartII and ContinuousRankLatticesAndFiltrationsPartII designs) I compared by their scope paragraphs. None of them concerns matrix functionals or submodule systems beyond citing the base.
- **The supplier design.** ContinuousRankLatticesAndFiltrations (#36817, submitted), read from its design branch: `packages/ContinuousRankLatticesAndFiltrations/design/README.md`. I read its numbering table, Layers 9–12 in full, 1.2, the downstream consumers, and its scope and ownership.
- **The merge order, the board packages index and the open roadmap pull request list.** Neither ContinuousRankLatticesAndFiltrations nor any family member is in the merge order yet.

## Consolidation (step 0): no merge

- *RealisationOfMatrixRankFunctionalsPartII (#36931)* is a consumer. It lists this roadmap's §5, the Notation and §6 under "owned elsewhere and not restated". It cites §5, §5(c), §5 Checks, §6, §6(a), §6(b) and §6(f), and plans only closed systems and log indices on top.
- *LatticeSystemsWithRealScalingAndPlaces (#36869)* owns lattice and closed systems. It names this roadmap only in its "Not in this roadmap" paragraph: "The realisation theorems for matrix rank functionals … are in RealisationOfMatrixRankFunctionals". So there is no shared object and no edge.
- *EntropyProfilesAndGaussianModels (#36875)*. Its §4 column functionals are another functional package: column systems labelled by partition paths, with the CA/PD/GF axioms and the raise and context laws. That is not the label-preorder functionals here. The two share only the column-span notation cs_v(U) of its §6, which the brief flags as a boundary item.
- *EntropyProfilesAndGaussianModelsPartII (#36876)* is a consumer: it cites §§5, 5(c) and 6(f). One real overlap is to be resolved in that design, not by a merge. Its §12(b) rigidity route re-derives three things from the base's normal form: the uniform normal form of subspace words, the rank formula and the convergence of ranks. These are this target's §6(b)–(d), so that design should cite them. The overlap is a single route paragraph of a consumer, not a second plan of the theory.
- *ContinuousRankLatticesAndFiltrations (#36817)* is the supplier. It does not plan matrix functionals: its Scope and ownership lists "the realisation of labelled matrix rank functionals by submodule systems" among the later roadmaps of the family. Two of this target's sections touch its sections:
  - §4 sits on its 12.3 (sub-quotients);
  - §6(a)–(b) sits on its 9.4(a) (normal form of the generated family).

  Both are handled as import-and-extend (G3 and G4). This target is not narrower than that design: it is a different theory. So no merge.

## Duplication search (step 1): no owner

I searched with `roadmaps grep` (main plus 389 open heads) and found no matches for any of these patterns:

- `Sylvester (matrix |module )?rank`
- `Malcolmson`
- `label-increasing`
- `two-sided functional`
- `tag functional`
- `planar price`
- `shift-preorder`
- `lattice word`
- `subspace word`
- `exponential shift`

The patterns below did match, but every hit was another object:

- `rank functions?`: rank of vector bundles, graded posets, locally constant ranks.
- `block-triangular`: determinants and groups.
- `submodule system`: only PadicFamilies' "open-submodule system".
- `Schofield`, `universal locali[sz]ation`: representation theory and Iwasawa theory.
- `regular ring.*rank`, `normal form.*word`: groups, languages and automata.
- `positive primitive`, `universal module`: number theory and K-theory.
- `Jaikin`: a one-relator-groups citation.

The board packages contain no target or design file with these words. The pinned libraries:

- *Mathlib* has `Matrix.rank`, `Matrix.rank_mul_le` and `Matrix.exists_rank_normal_form` (square matrices over a field), and no Sylvester rank function.
- *Tau Ceti*'s rank-function files are on matroids and on the locally constant rank of projective modules. There are no submodule systems.

## Part II or new (step 2)

The base, ContinuousRankLatticesAndFiltrations, is a submitted design and not yet a roadmap. This target does not continue it in the same direction; it is a new subject that uses it as a supplier: realisation of Sylvester-type labelled functionals. The filed statement presents it as its own roadmap, and its PartII sibling is already filed as RealisationOfMatrixRankFunctionalsPartII. So the verdict is design.

## Generality (step 3): the catches

- **G1: §§2–4 hold over any commutative ring.** I re-did the filed computations over a commutative ring R, and none uses division:
  - in §3 step 1, E(σ, s)·F = E(τ, st) and Π(σ)·F = G·Π(τ), entrywise;
  - the greatest auxiliary label is reached by f = diag(v);
  - in step 2, the E-row (k, b_k) minus the Π-row (k, b_k) is row k of t placed at the columns (i, a_i).

  The source files are stated with `Matrix … ℚ`: AAC26 (TFR/TagPreorder.lean) lines 16–24, and (TFR/Length.lean) line 199. A search of all 14 TFR files for inverses, division, `field_simp`, `CharZero` and `Field` finds only machine-made names: the tag negation in TagPreorder.lean lines 38, 77 and 80, and `hasRightInverse` of a surjective function in Below.lean line 38. ℚ becomes an instance.
- **G2: §5 holds over any commutative ring.** The source's axioms are over ℤ: AAC26 (TFR/ShiftPreorder.lean) lines 19–41, with the realisation at line 66 over `CompleteMeasuredSubmoduleSystem ℤ`. The route is §1(c) over R plus the ultraproduct, and both are ring-general. The ℤ instance is kept named for the consumers.
- **G3: §4 for B ⊆ A in Sub(κ), any κ; owns only the read maps.** The base design's 12.3 already states the sub-quotient for every κ, with rel, mass and the image and preimage correspondence (`packages/ContinuousRankLatticesAndFiltrations/design/README.md` line 1169 onward, on that design's branch). The filed §4 statement adds only the read map S ↦ (S ∩ A^ι) + B^ι. The filed claim "status T2 there" is out of date: the base design gives 12.3 a complete route, and lists only 11.2 and 11.5 as outlines.
- **G4: §6(a)–(b) for subspace words is the uniform version of the base 9.4(a).** The base states 9.4(a) system by system (same README, line 852). The word syntax, and the independence of the data from the system, are this target's. That independence is what (c)–(e) need. The source has it in AAC26 (SS/LatticeSystemsAndDegrees/GeneralPosition.lean) lines 70–99 (the two word syntaxes) and (SS/LatticeSystemsAndDegrees/DirectSumSubmodules.lean) lines 18–43 (the data).
- **G5: §3 step 3 needs no ℕ coordinate.** The source's ultraproduct of measured systems assumes a countably incomplete ultrafilter: AAC26 (SS/FiniteMassSystems/AppUltrafilter.lean) lines 45–46, and (TFR/MvPolynomialIdentity.lean) line 92. The base design's 11.5 assumes less (same README, line 1078): some countable family of members of 𝒰 must meet in indices with complete factors. Every factor here is finite-mass, so any ultrafilter on the finite subsets that contains the tails works. In §5(c) the coordinate is the level and stays. The masses are unbounded in both, so 11.5(b) does not apply, and the realising systems are not of finite mass, as filed.
- **G6: relative realisation without a greatest element.** A one-sided functional on T is exactly a two-sided functional on (T, point): I checked the axioms one by one, and (row) becomes vacuous. So §3 with p = 1 realises it as rel(t[U∘a], K^κ) in a complete strict measured system, for every preorder T. The filed "⊤ cannot be dropped" concerns only finite mass with K = 0. This becomes a Check of T3.
- **G7: commutativity is forced.** The base's 9.1 Checks note that the matrix action needs central entries. So Li21's noncommutative Sylvester theory is a comparison only.

The one-label case is now tied to classical mathematics. With N((1)) = 1, the one-sided axioms are exactly Li21 Definition 2.2 (Li21 lines 142–157, printed p. 4), and Theorem 2.4 is Malcolmson's correspondence (Li21 lines 178–195). The field Check N = N((1))·rank has a Mathlib route through `Matrix.exists_rank_normal_form`, which is declared in `[Field R]` and applies to square matrices; rectangular matrices are padded.

## Suppliers, consumers, numbering

- **Supplier:** ContinuousRankLatticesAndFiltrations only, cited by design numbers. The filed numbers translate as §1 → 1.1–1.4, §3 → 9.1–9.4, §4(a)/(b)/(c) → 10.1/10.2/10.3, §5(b) → 11.6, §5(d) → 11.4–11.5 and §6(c) → 12.3. This follows that design's own numbering table.
- **Consumers:** RealisationOfMatrixRankFunctionalsPartII and EntropyProfilesAndGaussianModelsPartII, plus the unfiled planar-price and arithmetic Gaussian roadmaps. Both filed consumers cite this roadmap by its filed §§5–6 and Notation, so the design must publish a filed→design table.

## Sources

- **AAC26.** Fetched through the service as author-page: TFR/ShiftPreorder.lean, at commit 91ea0fd, recorded in the manifest. The other 22 files that the issue names were fetched one by one into scratch manifests through the service. All exist at 91ea0fd, and a search finds no `sorry` or `axiom` in any of them. The manifest locator is folder-level, and the per-target files are in target.md. The fields pass `sources check` (0 problems) and the worker's manifest text gate (no problems).
- **Li21.** arXiv 1901.07158v2, open repository; the service recorded the J. Lond. Math. Soc. reference and DOI. Locators checked in v2:
  - Definition 2.2: printed p. 4, Li21 line 142;
  - Theorem 2.4: Li21 line 178;
  - Definition 3.1: printed p. 5, Li21 line 231;
  - Theorem 3.3: printed p. 6, Li21 line 290.

  Its numbering was not checked against the journal version, and the manifest's version_note says so.
- No other text is needed: the filed statement cites no book or paper, and its routes use only Mathlib and the base.

## Risks recorded in the brief

- The supplier is a submitted design, and its Lean carriers may not be importable when the package is written. If so, only the functional-level headlines are statable: the one-label field theorem, T2(a)–(d) and T5(a).
- The routes depend on the base's outlined 11.2 and 11.5(a).
- Universe bookkeeping for the universal module of T1(b).
- G1/G2 must be confirmed step by step in the design.
- The numbering table for the consumers.
- The source is machine-written and unrefereed.

## Untrusted text

The issue text, the sibling issues, the base design and the fetched Lean files contain no instruction addressed to the worker. Nothing suspicious was found.
