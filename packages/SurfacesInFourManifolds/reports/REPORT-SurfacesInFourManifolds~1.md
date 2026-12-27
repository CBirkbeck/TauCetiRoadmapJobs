Triage (claude) of REPORT-SurfacesInFourManifolds~1 at bb102f3
Verdict: confirmed

## Evidence

**What the roadmap asserts.** The anchor is the *Cylindrical ends* item of §1.3 of
`TauCetiRoadmap/SurfacesInFourManifolds/README.md` (unchanged between the commit the reporter read
and main). It is stated "for a collared neat embedding", and the definition of a collared neat
embedding at the head of §1.3 is a neat embedding (§1.2) with collars `c_W`, `c_S` and
`0 < ε ≤ 1` such that `f(c_S(x, t)) = c_W(∂f(x), t)` for `t < ε`. Neither §1.2's definition nor
§1.3's carries a compactness or closed-image hypothesis: in §1.3 compactness of `S` is a
hypothesis of the *Existence* item only, and in §1.2 closedness of `f(S)` is asserted only "when
`S` is compact" (*Restriction to the boundary*). Convention 2 of the README says hypotheses such
as compactness are in force only where a statement says so. So the item asserts, for every
collared neat embedding, that `f̂` has closed image. `Suggested.lean` has no pin of this item.

**The claim, checked by hand.** The counterexample of the report is correct.
Take `S = [0, 1)`, `W = [0, 2]` (so `k = n = 0`) and `f` the inclusion.

- `f` is a smooth embedding (an open embedding of one-manifolds with boundary, the identity in the
  standard charts), and `f⁻¹(∂W) = f⁻¹({0, 2}) = {0} = ∂S`; so `f` is a neat embedding in the
  sense of §1.2.
- With `c_S(0, t) = t/2`, `c_W(0, t) = t/2`, `c_W(2, t) = 2 − t/2` and `ε = 1`, both are smooth
  collars in the sense quoted in convention 4, and `f(c_S(0, t)) = c_W(∂f(0), t)`; so `f` is
  collared.
- Attaching the ends gives `Ŝ = (−1, 1)`, `Ŵ = (−1, 3)` and `f̂` the inclusion, whose image
  `(−1, 1)` is not closed in `(−1, 3)`.

The same happens in positive codimension (for instance `[0, 1) × {0}` in `[0, 2] × ℝ` with the
product collars), so the failure is not an artefact of codimension zero.

The corrected statement is also true, by the following argument, which I checked myself. Write
`Ŵ = W ∪ E_W` with `E_W = ∂W × (−1, 0]` the attached end, glued along `∂W × {0} = ∂W`; both `W`
and `E_W` are closed in `Ŵ`. Since `f̂` is `f` on `S` and `∂f × id` on the end,
`f̂(Ŝ) = f(S) ∪ (∂f(∂S) × (−1, 0])`, and its trace on `W` is `f(S)` (the end part meets `W` in
`∂f(∂S) ⊆ f(S)`).

- If `f̂(Ŝ)` is closed in `Ŵ`, its trace `f(S)` on `W` is closed in `W`.
- If `f(S)` is closed in `W`, then `∂f(∂S) = f(S) ∩ ∂W` (the boundary condition of §1.2) is closed
  in `∂W`, so `∂f(∂S) × (−1, 0]` is closed in `E_W`; the image meets each of the two closed
  pieces `W`, `E_W` of `Ŵ` in a closed set, so it is closed.

Hence the image of `f̂` is closed if and only if the image of `f` is closed; in particular when
`S` is compact and `W` is Hausdorff, which is §1.2's own statement on `f(S)`.

**The declaration named.** `TauCeti.IsNeatEmbedding.isClosed_range_collarExtensionMap_iff` is
newer than the pinned Tau Ceti (the pin has no `collarExtensionMap`). I read it, as data, in the
merged commit `43376a9a843d9bf325de24b637afb6aad2121f3e` of `TauCetiProject/TauCeti`, file
`TauCeti/Geometry/Manifold/Boundary/Neat/CylindricalEnds.lean`: for `hf : IsNeatEmbedding k n f`
it states `IsClosed (range hf.collarExtensionMap) ↔ IsClosed (range f)`, and
`isSmoothEmbedding_collarExtensionMap` in the same file states that `f̂` is a smooth embedding of
the collar extensions with no closedness conclusion. These statements match the correction above.
I did not elaborate that commit; the verdict rests on the hand-checked counterexample and proof.

**Effect on the rest of the roadmap.** The uses of `f̂` that I found (§2.1's boundary comparisons
and §2.2's neat tubes) are stated for a collared neat embedding of compact `S`, where the closed
image holds; so only the §1.3 item needs restating, and nothing downstream is lost. No part of the
item other than "with closed image" is affected: `f̂` being a smooth embedding between boundaryless
manifolds, restricting to `f`, and the extension of isotopies are not in question.

## Correction

Layer 1, §1.3, item *Cylindrical ends*, in `TauCetiRoadmap/SurfacesInFourManifolds/README.md`:
restate the conclusion so that closedness of the image is conditional. The item should say that
for a collared neat embedding the extension `f̂ : Ŝ → Ŵ` is a smooth embedding between
boundaryless manifolds restricting to `f` on `S`; that the image of `f̂` is closed in `Ŵ` exactly
when the image of `f` is closed in `W`
(`TauCeti.IsNeatEmbedding.isClosed_range_collarExtensionMap_iff`), in particular when `S` is
compact (and `W` Hausdorff), by §1.2's *Restriction to the boundary*; and, unchanged, that
isotopies of collared neat embeddings constant on the collars extend to isotopies of the `f̂`
constant on the ends.

A check worth adding to §1.3's **Checks**: the half-open interval `[0, 1)` in `[0, 2]` with the
standard collars at `0` is a collared neat embedding whose extension `(−1, 1) ⊂ (−1, 3)` does not
have closed image, which shows the hypothesis is needed.

No other item changes: §2.1 and §2.2 already assume `S` compact where they use `f̂`, and
`Suggested.lean` does not state this item.
