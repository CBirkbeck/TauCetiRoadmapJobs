# TARGET-HeightBoundedTensorPrices: triage report

**Verdict: design.** Name: HeightBoundedTensorPrices. Base: none. Owner: none.

## What I read

- The whole filed text (`packages/HeightBoundedTensorPrices/filed.md`, board issue #46176).
- The full statements of the sibling targets #46286 (Part II), #46368 (Part III) and #46404 (Part IV), from the board's job issues, read-only.
- The collection's Lean files TPM/Defs.lean, Sigma.lean, Spine.lean, Seed.lean and Almanac.lean, at commit 25d68c0, through the sources service.
- The manuscript OAI26RHE, at the places the filing cites.

## Consolidation (step 0)

The board lists three other targets with the same scope paragraph: TARGET-HeightBoundedTensorPricesPartII, PartIII and PartIV. They are parts of this roadmap, with disjoint contents:
- Part II: scaled spectral prices to the capacity of a tile;
- Part III: growth by a tripod and the proof of the almanac statement;
- Part IV: (S3)–(S5).

Each cites this part as "Part I §n(x)". This is no overlap, so there is no merge.

No other open target or design plans the objects of this part. I compared by object: boards and panels over decks, the height condition on splittings, typical points of means, quotes, laws, skies, pages and almanacs.
- The nearest are the ArithmeticTensorProductFormula family and the PressureLawsAndTaggedPackets family. Both are suppliers here (see below), and neither plans these objects.
- ArithmeticTensorProductFormulaPartX 4.4(b) says in so many words that the collection's height condition on splittings (the TPM folder) is another notion, absent from its route.

## Planned already? (step 1)

I searched every open roadmap pull request and main with `roadmaps grep`:

| pattern | result |
| --- | --- |
| "typical ultrafilter" | no match |
| "ultrafilters? .{0,60}(content or mean)" | only the Følner lines of AmenableGroups |
| "(content or mean).{0,60}ultrafilters" | no match |
| "Stone–Čech … (mean, content or measure)" | no match |
| "height condition" | only ArithmeticTensorProductFormulaPartX 4.4 (the disclaimer above) and unrelated Northcott-type uses in large omnibus PRs |
| "almanac" | one OAI identifier in InterpolationAtRetainedPlacesPartII, unrelated |
| "seven tripods" or "7 tripods" | no match |
| "C02/TPM" | only ArithmeticTensorProductFormulaPartX |
| "BoardTheorem" or "TableTheorem" | no match |
| "exact cold price" | no match |
| "RADCOM" | RankAndOrderOfVanishing (assembly files), PressureLawsAndTaggedPacketsPartXII and PartX (C02/Market), ArithmeticTensorProductFormulaPartIX (T/API); none states boards |

Other checks:
- "cold price" hits PressureLawsAndTaggedPacketsPartIV 2.2, which has ready reels, quotes of reels and stocks. That is a different calculus, with the same words.
- The manuscript's Theorem 3.5 is compared in ArithmeticTensorProductFormulaPartIX 8.2 and PressureLawsAndTaggedPacketsPartII 3.12. Both compare their own routes with it. Neither states the TPM board statement.
- The ArithmeticTensorProductFormula base README says the family plans to "state" Theorem 3.5. Its realisation is (BAP) (Part IX §3.1) plus the comparison (Part IX 8.2), on E with no tripods and with thermal families of regular measures. This roadmap builds on (BAP). It does not restate it.

Not a duplicate.

## New roadmap or Part II? (step 2)

This is a new family with its own objects. It uses the ArithmeticTensorProductFormula and PressureLawsAndTaggedPackets families as suppliers, but it does not start where either stops. ArithmeticTensorProductFormulaPartX calls itself the last part of its family. So the verdict is design, not part-ii.

## Generality (step 3)

**G1, boards descend.** The board statement asks K to be totally complex, while the manuscript's Theorem 3.5 takes every number field. Boards descend along finite extensions L/K, so the board statement gives, with the same deck, a board over every number field (through K(i)).
- An L-panel at a flavour above v is a K-panel at v: same field, absolute value, flag, charge and tariff; (dom) restricts.
- The K-mean is the average of the images of the [L : K] means above v.
- Each ring map from K into ℂ or ℂ_p has exactly [L : K] extensions. This is Mathlib `AlgHom.card` with `PadicComplex.isAlgClosed`, both checked at the pin.
- So (pf) over K is (pf) over L divided by [L : K].
- Boundedness over all panels is the filed law §4(a3).

I made the general statement a final target beside the filed one (target.md, item 3).

**G2, readiness descends.** Readiness descends along finite extensions in the same way.
- Restriction of an exact cold price.
- A K-team lifts to the L-team of the flavours above it, with the same offers.
- The caps sum multiplies by [L : K].

So (S1) holds over every number field (item 6). An alternative route is the first statement of ArithmeticTensorProductFormulaPartIX §3.1, which is for every number field. I checked it at that roadmap's 3.1.

The rest of the filing is already general: §1 for arbitrary universes, the table statement and the almanac statement for every number field.

## Suppliers and additions (step 5)

**The addition to AmenableGroups §2.3** (a mean is carried by its typical ultrafilters, (i)–(iii)) is recorded as an addition. Searched and absent:
- AmenableGroups on main: §§2.2–2.3 give only the correspondence between means and contents; ultrafilters appear only for Følner limits.
- PressureLawsAndTaggedPacketsPartII 1.4 (means and the test lemma) and 2.6 (representatives and binding).
- ArithmeticTensorPricesPartII 4.1 (the minimax lemma).
- Tau Ceti: the only files with Ultrafilter and Mean are GroupTheory/Amenable/Average.lean and MeasureTheory/Group/Foelner/AddContent.lean, both Følner limits. No "typical" notion anywhere.
- Mathlib: `Ultrafilter`, `StoneCech` and `exists_extension_of_le_sublinear` exist, but there is no statement on the support of a mean.
- The roadmap greps above.

**The LocalDifferentsThroughEmbeddings "addition (A1)"** (exactly [K_w : ℚ_p] ring maps K → ℂ_p induce w) is already stated. It is in LocalDifferentsThroughEmbeddings 3.5(e) at its PR head #9539: "the embeddings inducing 𝔭 number n_𝔭 = [K_𝔭 : ℚ_p]", via GlobalFields §0.5. So it is recorded as a citation of LocalDifferentsThroughEmbeddings §5(e), not as an addition. The integrality bound is its 3.5(d).

**Stale ids in the filing:**
- DivisorClassesOnSurfacesOverFiniteFields "§4(d)" for placed tensors: at PR head #8015, Layer 4 is about abelian varieties. Placed tensors are in its 6.3, which takes them from SpectralPointsOfPlacedTensors §§1.1, 1.3.
- PressureLawsAndTaggedPackets "§1(a)" is its 1.1 (scenes), as PressureLawsAndTaggedPacketsPartII cites it.

**Clause maps, each checked at the board copy or the PR head:**
- ArithmeticTensorProductFormula: §1(a) = 1.3(a) (it contains w(S) ≤ Σ‖x‖); §2(a), (b), (c) = 2.1(a), 2.2(b), 2.3(c).
- ArithmeticTensorProductFormulaPartII: §3(a), (b), (c) = 3.1(a), 3.2(b), 3.3(c); §3(iii) = 3.4(iii); §3(v) = 3.5(v); §4(a), (b), (e) = 4.1(a), 4.2(b), 4.3(e).
- ArithmeticTensorProductFormulaPartIII: §1(a), (c), (d) = 1.1(a), 1.2(c), 1.3(d); §3(ii) = 3.3(ii).
- ArithmeticTensorProductFormulaPartIX: §3 = 3.1 ((BAP)).
- ArithmeticTensorProductFormulaPartX, by its own Conventions table: §5 = 2.4–2.5; §7 = 3.1–3.3 with §7(i) = 3.1(i); §8 = 3.4; §9 = 3.5–3.8; §12(b) = 4.3(b) (seven axes).
- PressureLawsAndTaggedPacketsPartII, minor ids: §1, §3, §4, §6, §7 = 1.1, 1.3 (flavours), 1.4, 2.6, 2.7.
- ArithmeticTensorPrices on main: 2.1 (product formula and the inequality for algebraic integers), 9.1, 9.2(c) (moving a leg).
- ArithmeticTensorPricesPartII 1.1–1.3 and SpectralPointsOfPlacedTensors 1.1–1.4 at their PR heads.

All suppliers precede the new roadmap in ORDER.txt. The latest is LocalDifferentsThroughEmbeddings, at line 638.

**Mathlib names the filing uses, checked at the pin:**
- `PadicComplex`, `PadicComplexInt`, `NumberField.IsTotallyComplex`;
- `exists_extension_of_le_sublinear`, `LinearMap.exists_extend`;
- `IsCompact.ultrafilter_le_nhds` (an alias), `Filter.mem_iff_ultrafilter`;
- `ConvexOn.slope_mono` (Analysis/Convex/Deriv.lean), `MonotoneOn.tendsto_nhdsGT`;
- `MeasureTheory.Measure.support_mem_ae_of_regular`;
- `NumberField.InfinitePlace.card_filter_mk_eq`, `AlgHom.card`, `IsIntegral.map_of_comp_eq`.

The Tau Ceti folder NumberTheory/NumberField/FinitePlace/Padic exists (Embedding.lean).

## Checks against the sources

**OAI26lib, TPM/Defs.lean** (OAI26lib line 221 ff.):
- BoardTheorem quantifies "∀ E, ∃ D : Deck E, ∀ K totally complex, Nonempty (Board D K)".
- TableTheorem is for every number field and every ultrafilter u ≤ atTop.
- Panel has exactly the seven fields of the filing, Defs.lean lines 121–140 of the extraction.
- The Board's (pf) sums over a Finset of finite places on the left and over all of Arch K on the right, for T integral over ℤ.

**Spine.lean.** Seed, Grow, Warmup, Symmetrize and Parity are all for totally complex K, as filed. Ready is an exact cold price (Frost) with Lists(dist 0).

**Seed.lean.** `done` takes the class argument TargetAPI. It applies the instance's (BAP) on E ×₂ ℂ and pulls back along the inclusion, as filed.

**Sigma.lean.** Typical points form a structure: an ultrafilter on the sigma type, with image u and positive limits of the means of indicators. The disintegration is proved from Mean.exists_by_tests, as filed.

**Almanac.lean.**
- AlmanacThm is for every number field. Its hypothesis is called Rich there. That word clashes with richness in ArithmeticTensorProductFormulaPartX 3.4, which is noted as a risk.

**OAI26RHE.** Printed page numbers equal page positions (running heads read at pp. 113, 114, 156, 157, 169, 439, 440).
- Definition 3.1 is on p. 113, OAI26RHE line 5703.
- Theorem 3.5 with (3.1) is on p. 114, line 5738. I checked the six filed differences: weights n_v, the right side t⁻¹·Σ n_σ·log‖σT‖₂ with the Euclidean norm, any number field, and a finite set containing the non-integral places.
- Theorem 3.43 is on p. 156, line 8024.
- Section 3.3.2 and Definition 3.44 are on p. 157, lines 8041–8054: decompositions of tensor powers into two pieces, and Σ n_v·a_v ≤ h_∞(T). This is a different condition, as filed.
- Section 3.3.7 is on p. 169, line 8696.
- Proposition 4.115 is on p. 439, line 22440. Its proof ends in Section 4.38, p. 440, line 22515.

## Sources

`packages/HeightBoundedTensorPrices/sources.toml` has two keys, both fetched through the service as author-page (repository openai/math, Apache-2.0) and certified:
- OAI26RHE: same sha256 as the family's key.
- OAI26lib: TPM/Defs.lean, commit 25d68c0.

Four more TPM modules were read into scratch manifests only. No text is missing, and no references request was made.

## Notes for the design

- Keep the filed section numbers as minor ids (1.1, 1.2, 2.3, 2.4, 3.5) and the clause letters, so the siblings' "Part I §n(x)" resolve. Headings must be `### k.n`.
- Suggested.lean: only §1 and the addition are statable from Mathlib alone. Decide between restating minimal structures and README-only statements.
- Add a table of words with other meanings: ready, quote, panel, board, table, rich, capacity.

No text read during the job asked me to do anything.
