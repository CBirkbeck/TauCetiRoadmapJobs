Verdict: part-ii
Name: PressureLawsAndTaggedPacketsPartVIII
Base: PressureLawsAndTaggedPackets
Owner: none

# Pressure laws and tagged packets, Part VIII: the triform, slope bins, preparation and separation on one axis, tiles on two axes, compatible shares, patches and the reference folio of a sign

This target was filed as board issue #40984. The filed text is in packages/PressureLawsAndTaggedPacketsPartVIII/filed.md, and the design reads all of it. This brief records the verdict and binds the design to the corrections below. The sections that matter most are G1 (the direction of supply, and the forward references that must not become edges), G2–G3 (the ids that consumers cite and the ids this part cites) and G5 (the two general statements added beside the filed ones).

## Scope

Part VIII belongs to the twelve-part roadmap whose Part I is PressureLawsAndTaggedPackets. Part I is roadmap pull request #7656 (head 4300cfd) and is at position 61 of the merge order. The other parts are:
- Part II: board design #42128 (submitted);
- Parts III and IV: board designs #42514 and #42520 (available);
- Part V: triaged (`part-ii`, packages/PressureLawsAndTaggedPacketsPartV/target.md), not yet designed;
- Parts VI and VII: claimed targets #40971 and #40973, with no file on the board yet;
- Parts IX–XII: filed targets #40990, #40992, #40995 and #40999.

The filing gives the subjects of all twelve parts. The README names the other parts by title.

Part VIII restates seven files of the formal library OAI26lib, under `lean/OAI/NumberTheory/RankCircuits/Sharp/Gate` (written GT below): `Triform.lean`, `Binning.lean`, `Preparation.lean`, `Separation.lean`, `Triangle.lean`, `Simplex.lean` and `Patch.lean`. Its manuscript counterpart is the ternary step of 3.6.5 of OAI26RHE: Lemma 3.122 (p. 251), Definition 3.123 with the paragraphs after it (p. 252), the paragraph "Three slots" (pp. 252–253) and Definition 3.124 with the claim after it (p. 253). It has three layers, named by their mathematics (G9).

1. **The triform and slope bins** (Layer 1, filed §§1–2).
   - §1: triples, interior triples, the triform at the corner knife and the triple expansion; its algebra (shift invariance, linearity for R in each slot, the difference formula, rate r_p, the triple expansion and its laws), its grading by any commutative monoid of Hardy ports, the instances for Ge, rates, Mark off the spindle and tracks, the ink law for hues, its value −2·e_p(x) at a positive x with x² = 1, exclusion and shape, and the expansion at a watch over finite sums.
   - §2: Bounded and Near with their five laws; meshes, their labels and the bounds on them; binning on a mesh in a live game; the cover identity.
2. **Preparation, separation and tiles** (Layer 2, filed §§3–5).
   - §3: resolutions with their gap, radius and accuracy, the three meshes and the numerical facts; After, Small and Prepared; transport of these along matching maps and along cut words over another axis; the preparation theorem.
   - §4: stencils and rows, Spec, Fence, Sound and Total, with the composition of Total; the separation theorem.
   - §5: the determinant Δ, triangles, Fits, tiles with their raw and cut words; the second-direction lemma; Sound gives the reads and Fits; the decomposition theorem.
3. **Simplices, patches and folios** (Layer 3, filed §§6–8).
   - §6: out pairs, compatible vectors, output words; closeness of compatible vectors (by Cramer's rule on a 2 × 2 system) and the anchor; the mark and label bounds for a sliced triform, and the cover identity on the out mesh; the sum over out pairs and the compatibility of nonzero sliced terms.
   - §7: shares, children, Spare, patches, value, Replaces, Funded; the reference replacement, Fits from Replaces, the hue law and the track law.
   - §8: pages, folios, Sound, Eval and signs; Sound gives Eval, comparison of two evaluations, the track law; the reference folio of a sign.

**Imported by name and section, never restated.**
- *PressureLawsAndTaggedPacketsPartV* (Part V), at the README ids its design fixes (G3): §3 (stages over K, slices, admissible sums, high cuts, ports, safe, All, ideal, Ge, Le, rates, positive elements, points, Mark, Slope, rooted elements, hues; the tripods indexing and compatible lines) and §4 (watches, games, Win, Get, integer signals of size c, live games, Slope_w, the rules of Win and Get; the values of a watch are positive and rooted).
- *PressureLawsAndTaggedPacketsPartVI* (Part VI), at the README ids its design fixes (G3): §3(a)–(b), (e) (laws of Ge, Le and Mark; at most one rate); §4(a)–(d) (other, away, meet and forks; slopes, boxes, matching); §5(a)–(c) (maps linear for R, Hardy ports, forms, the location of an input); §6 (Like, tracks); §7(b)–(d) (the selector of a knife); §9(b)–(d) (one cut, a scatter, bins); §13(a) (cut words, their action and Reads_w). Every one of these I checked against the filed text of #40971 (the report lists them).
- *Mathlib*: finite sums over finite types and products of them (`Fintype.sum_prod_type`), `Filter.atTop` and `Filter.Eventually`, `Matrix.adjugate_mul`, `Matrix.adjugate_fin_two`, `Matrix.det_fin_two`, `Real.exp`, `Int.ceil`. I checked the three matrix lemmas at the pinned Mathlib (`LinearAlgebra/Matrix/Adjugate.lean`, `LinearAlgebra/Matrix/Determinant/Basic.lean`).

**Boundaries.**
- *The selector and the calculus of one stage belong to Part VI.* This part takes the select of a knife only through Part VI §7(b)–(d): a form, all of whose values have rate r_p, equal to e_p(xy) or 0 outside the band [lo(r_p), hi(r_p)], with sel(x, 1) = e_p(x) for positive x. It states nothing about the band itself.
- *Stages, watches and games belong to Part V.* The rules of Win and Get (bind, both, batches, weakening) are used, never restated.
- *The two-slot form and the power lemma belong to Part VII.* The tie of Part VII §1(a) is the only two-slot form of the gate calculus; this part has none, and no identity for bits. Part VII uses no triform (its filing says so).
- *Corrections, tokens and vocabularies belong to Part IX*, which consumes §§1, 3(a), 5–8 here. No statement of Part IX is stated or used here.
- *No prime, number field, desk, flow, Witt vector, mode, prism statement or zero of a zeta function occurs.* §8(c) is the only statement with a hypothesis on K (G5(a)).
- *Some words name other objects elsewhere* (G8). The README says so once.

**Why `part-ii`.** The target is one part of the family that Part I opened, and it continues the family in the same direction: Part V states stages and games, Part VI the calculus on one stage and the binary selector, and this part the ternary step built on them, which Part IX consumes. Part I is the Base, by the board's convention for the later parts of a family (the triages of Parts II and V use it too). This part cites no statement of Part I directly.

**No merge, not a duplicate.** I compared the target by object with every open target and design on the board, with the roadmaps on main and at open heads, and with the libraries (the report has the searches). In short:
- *Parts VI, VII and IX are complementary.* Part VI owns the selector, forms, tracks, boxes, slopes, the moves and cut words, and names this part only as a consumer. Part VII owns the tie, rows of near-diagonal products and the power lemma, and states that it uses no triform. Part IX owns corrections, allocations, tokens and vocabularies, and takes from this part exactly the objects the filing lists (its "From Part VIII" paragraph). None of the three states a triform, a mesh, a resolution, a row of §4, a tile, a compatible vector, a patch or a folio.
- *No roadmap and no library owns these objects.* `roadmaps grep` finds no triform, corner knife, folio of this kind, slope bin, live game, gate calculus or compatible weights on main or at any open head, and no citation of Lemma 3.122 or Definition 3.124 of OAI26RHE. Tau Ceti has no such file. Mathlib has Cramer's rule, which §6(b) applies to one 2 × 2 system.
- *Other objects with the same words are different.* ObstructionToMixing I–III (#41706–#41708) have a "folio" of boards and steps (`GE/Folio.lean`); ActivationOfProjectedProducts IV (#41538) has its own stencils and says that the Stencil and Fence of §4 here are other objects; DispersiveHarmonicAnalysis 2.2 (main) treats bilinear Fourier multipliers with norm bounds and is compared only.

## Corrections and generality (binding on the design)

### G1. Single direction of supply, and forward references

**The edges.** The suppliers are Part V, Part VI and Mathlib. Every Needs and Dependencies line names only these and this part's earlier sections. No route needs anything else: I followed every route of §§1–8 to the statements it names (the report lists them), and each is a statement of Part V §§3–4, of Part VI §§3–7, 9, 13, of Mathlib, or of an earlier section here.

**Consumers are named, never cited as suppliers.** The filing names Part IX inside the scope paragraph and in the Classification of §8 ("It gives to Part IX …", "Consumer: the correction step and the token lemma of Part IX §§3(b), 8"). Part IX cites this part, so a section id of Part IX in this README would be an edge from a supplier to its consumer. The design:
- moves these sentences to a paragraph "Downstream consumers", which names Part IX (and Part X, below) by roadmap name and says what each takes, without section ids;
- keeps the Lean locators of the consumers (`GT/Correction.lean`, `GT/Tokens.lean`) out of the README; they are located in the report only.

**Comparisons with earlier parts.** The preamble compares with the tie of Part VII §1(a) and the power lemma of Part VII §7, and with the focus modes of Part V §8(b). These are comparisons, not uses: no Needs line names Part VII, and Part V §8(b) is not needed (no mode occurs). The design keeps them only in the orientation paragraph, and may name Part VII by title alone. If Part VII's design keeps its own citation of "Part VIII §1(a), §1(d)" (its preamble), the two comparisons form a cycle of citations; one of them must go, and it is Part VII's, the earlier part (R2).

**Other roadmaps named in the filing.**
- RankAndOrderOfVanishing (pull request #7620) is named in the preamble only to say that its statement P is not used. It is an end-goal roadmap, later than this part. The design says in words that no zero of a zeta function and no statement on ranks is used, and gives no section id.
- ZerosOfEllipticLFunctions (#7622), RankAndOrderOfVanishing (#7620) and TateShafarevichFiniteness (#7619), named under "Why it matters", are end goals. They are named by title in the Summary only, never with a section id. The design checks at design time that the names still exist.
- DispersiveHarmonicAnalysis 2.2 (main) is compared, not used, in §1's Classification. Its id is cited as the README writes it.

### G2. Section ids are the filed numbers

Part IX cites this part by filed numbers and clause letters: Notation (triples with total), §1(a), (b), (f), §3(a), §5(a), (c), §6(a), §7(a), §8(a), (b), (c). Part VI's Consumers sentences cite §§1(a), 3(c), 4(a), 5(a), 5(d), 7(a); Part VII cites §1(a), (d); Part X cites §§5(a) and 7(a) to say that its tiles and its Funded are other objects; ActivationOfProjectedProducts IV cites §4. Recommended scheme, as in the triages of Parts II and V: the minor id is the filed number.

| Layer | Filed §§ | README ids |
| --- | --- | --- |
| Layer 1 | §§1–2 | 1.1, 1.2 |
| Layer 2 | §§3–5 | 2.3, 2.4, 2.5 |
| Layer 3 | §§6–8 | 3.6, 3.7, 3.8 |

If a check refuses ids that are not contiguous, use 1.1–1.2, 2.1–2.3 and 3.1–3.3 instead. Either way the Conventions carry a table from every filed § to its README id, and the design keeps:
- the clause labels (a), (b), … of every section; new clauses (G5) are appended after the last filed clause of their section;
- the triples with total, interior triples, shift and v·s in the Notation (Part IX cites "Notation; Trio").

### G3. Citations of Parts V and VI by their README ids

The filing cites Parts V and VI by their filed numbers.
- *Part V.* Its triage (G3 there) recommends minor id = filed number: §3 → 2.3, §4 → 2.4, §8 → 4.8 (fallback 2.1, 2.2, 4.1). The design cites the ids Part V's design fixes, with clause letters: 2.3(a) (tripods indexing), 2.3(c) (compatible lines), 2.3(d) (admissible sums through products and slices, compatible high cuts commute), 2.3(e) (hues), 2.4(a)–(c) (watches and games, liveness, the budget rules). Part V's §3(f) (basic facts on cuts, its G2) is not needed here.
- *Part VI.* It is not yet triaged. The family's scheme gives 1.1–1.6 for its Layer 1, 2.7–2.8 for its Layer 2 and 3.9–3.13 for its Layer 3, so the citations would read 1.3(a), 1.3(b), 1.3(e), 1.4(a)–(d), 1.5(a)–(c), 1.6, 2.7(b)–(d), 3.9(b)–(d), 3.13(a). The design uses the ids Part VI's design fixes. If Part VI is still undesigned when this design starts, it waits (R1), or cites in the layer form "PressureLawsAndTaggedPacketsPartVI Layer k (its section on …)" and lists each citation as unresolved.
- Each citation of Part VI may add the library's declaration name (`Knife.select`, `Knife.unit`, `Form.pass`, `input`, `Over.mark` and the like), never a line number.

### G4. Locators

- *The manuscript.* OAI26RHE is cited by printed numbers only: 3.6.5 (p. 250), Lemma 3.121 (p. 250), Lemma 3.122 (p. 251), the paragraph "Selecting one fraction" (pp. 251–252), Definition 3.123 and the paragraphs "Two slots" and "Three slots" after it (pp. 252–253), Definition 3.124 with the claim after it and the paragraph "Assigning the ratios" (p. 253), Lemma 3.118 (p. 246). Printed pages equal page positions (checked by the running heads). The filing's lines of `build/main.tex` are dropped.
- *The library.* Cited by path and declaration name: `GT/Triform.lean` (`Interior`, `Stage.corner`, `Stage.tri`, `tri.sign`, `tri.shift`, `tri.lin1`–`tri.lin3`, `tri.diff`, `tri.rate`, `tri.grade`, `tri.ge`, `tri.graded`, `tri.mark`, `tri.track`, `tri.ink`, `tri.exclude`, `Stage.diced`, `tri.locate`, `tri.shape`, `Stage.Triple`, `tri.triple`, `Triple.port`, `Triple.map`, `Triple.sub`, `Watch.tri`, `Watch.tri_sum`); `GT/Binning.lean` (`Bounded`, `Near`, `Near.mono`, `Near.keep`, `Near.flip`, `Near.clip`, `Matches.keep`, `Mesh`, `Mesh.edges`, `Mesh.near`, `mesh`, `cover`); `GT/Preparation.lean` (`Resolution`, `After`, `Small`, `Prepared`, `after_iff`, `Small.bound`, `Prepared.take`, `prepare`); `GT/Separation.lean` (`Stencil`, `Row`, `Row.Spec`, `Row.Fence`, `Row.Sound`, `Total`, `Total.trans`, `shelf`, `orient`, `fence`, `refine_row`, `separate`); `GT/Triangle.lean` (`det`, `pick`, `Triangle`, `Triangle.Fits`, `Tile`, `Tile.Sound`, `Tile.Sound.fits`, `Tile.cut`, `Tile.Sound.read`, `Tile.fits`, `decompose`); `GT/Simplex.lean` (`Pair`, `Triangle.Compatible`, `Compatible.close`, `anchor`, `Near.mark`, `Near.label`, `Near.cover`, `post`, `Fits.sum`, `Fits.compatible`); `GT/Patch.lean` (`Share`, `Children`, `Spare`, `Patch`, `Patch.value`, `Patch.Replaces`, `Patch.reference`, `Replaces.fits`, `Replaces.ink`, `Funded`, `Replaces.track`, `Pages`, `Folio`, `Folio.Sound`, `Folio.Eval`, `Sound.eval`, `Eval.like`, `Eval.track`, `Sign`, `Game.folio`). Line numbers go in reports only.
- *Library names.* Written in plain type; they become Lean names of this roadmap only where `Suggested.lean` defines them. The predicate names the filing keeps for Part IX (Prepared, Fence, Sound, Total, Fits, Compatible, Replaces, Funded, Eval, Spare, Share, Children, Folio, Sign) stay as names of this roadmap's objects.

### G5. Generality: two general statements beside the filed ones

**(a) The reference folio over every field with 2 ≠ 0.** The route of §8(c) uses the characteristic only to invert −2: the decomposition (§5(d)), the anchors (§6(b)), the sums over out pairs (§6(d)) and the sign identity (§1(d)) hold over every field. In the library, `Game.folio` (`GT/Patch.lean`) carries `[CharZero K]`, and its only use is the proof that (−2 : K) ≠ 0; no other file restated here has a hypothesis on the characteristic. So the design states:
- **§8(c′) (T1).** Let K be a field in which 2 ≠ 0, G a live game over K, ρ a resolution and v a sign. Then Get(ρ + 1, some folio f has Sound(f, w, v) at every watch w of the scope).
- §8(c) as filed (characteristic 0) stays a final target and is derived from (c′) in one line. Characteristic 2 is excluded for a reason the README states: there 1 = −1, every sign is constant 1 and (−2)^(−1) reads as 0, so Sound would force e_p(e v) = 0.
- The definitions and (b) already ask nothing of K (the filing says so).

**(b) The triform at every knife.** The manuscript builds its selectors M_i(t) at every threshold t in [0.1, 0.9] (Definition 3.123, p. 252) and the corner value 0.9 is one choice; Part VI states the selector for every knife. The design defines, for every knife d (Part VI §7), tri^d_(n,p)(X) = e_p(X_0X_1X_2) − Σ_j sel^d_(n,p)(X_j, X_(j+1)X_(j+2)), with tri = tri^corner for the corner knife (0.9, 0.01), and states:
- §1(b), (c), (d) and (f) for every knife. Their routes use only that sel^d is a form all of whose values have rate r_p and that sel^d(x, 1) = e_p(x) for positive x (Part VI §7(b), (d)), which hold for every knife.
- **§1(e′) (T1).** For a real c, call a triple c-interior if 0 ≤ t_j ≤ c and Σt = 1. Let d = (t, η) be a knife and c a real with t + η < c and 1 − c < t − η. If each X_j has rate d_j ≥ 0, Σd = r_p and d_0 > c·r_p, then tri^d(X) = 0; and if X_0, X_1, X_2 are positive and tri^d(sl_i X) ≠ 0, some c-interior triple t has slice i_j at rate t_j·r_p for each j. Route: as filed, with d_0 > c·r_p > hi(r_p) and d_1, d_2 < (1 − c)·r_p < lo(r_p).
- The filed §1(e) is the case d = corner, c = 0.95 (0.91 < 0.95 and 0.05 < 0.89), and stays a final target. "Interior" keeps its filed meaning (c = 0.95).
- §§2–8 stay at the corner knife: their constants (the out mesh, the anchors, shares) are tuned to it, and Part IX consumes them in that form.

**(c) Smaller points of generality, permitted, not required.** §5(b) holds for every real γ > 0, not only the gap of a resolution (its route uses only γ > 0); the design may state it so and apply it at γ = e^(−256ρ). §1(f) may take x and y indexed by two finite sets.

### G6. Corrections to the filed text

- *The count of lines.* The route of §3(d) counts "at most 7·3·3 = 63 ≤ e^8 lines". A line has an axis in {0, …, 6} and two distinct rays, so there are 42; the bound 63 ≤ e^8 is still true and still what the batch rule needs. The design writes "at most 7·3·2 = 42 ≤ e^8".
- *The seven axes.* Part V's triage (G9 there) states tripods on any set of axes and fixes seven axes from its §6 on. This part uses seven axes, the spindle being axis 6, as Part VI does; the README says so in its Conventions and takes the lines from Part VI's Notation.
- *Cramer's rule.* §6(b)'s route cites `Matrix.adjugate_mul`, `Matrix.adjugate_fin_two` and `Matrix.det_fin_two`; the library instead checks the two identities by expansion (the private lemma `cramer` of `GT/Simplex.lean`). Either is a T1 route; the design states the two identities and may give both routes.
- *Statuses.* Every status of §§1–8 is T1 or a definition, and every inequality a route uses is written out in the filing. I checked the numerical side conditions of §2(b), §3(a), §3(d), §4(b), §5(b), §5(d), §6(b), §6(c) and §8(a) (the report records the checks); none fails.

### G7. Definitions without choice

The library's definitions make no choice: meshes take N = ⌈H/σ⌉ + 1 explicitly, the row and tile index types are finite products of label types, and a patch carries its share as data. The anchor (§6(b)) is an existence statement, and `Game.folio` uses `choose` only inside its proof. The design keeps it so: no `.choose` or `.some` in a definition of `Suggested.lean`.

### G8. Words with two meanings

The README says once which words name other objects in this family or elsewhere:
- *Sound* is three predicates here: of a row (§4(a)), of a tile (§5(a)) and of a folio (§8(a)); it is also Part IX's token predicate (its §7(a)) and a predicate of Part I that Part X uses.
- *Funded* (§7(a), of children at a patch) is not the Funded of a station (Part X §6(c)).
- *Tiles* (§5(a)) are not the tiles of a layout (Part X); *rows* (§4(a)) are not the Row predicate of Part VII §6.
- *Near(l, ε, a, x)* (§2(a)) is not Near(r, a) of Part VII §1(a) (the filing says so).
- *Stencils and fences* (§4(a)) are not the stencils of ActivationOfProjectedProducts IV; a *folio* here is not the folio of boards of ObstructionToMixing (`GE/Folio.lean`); a *patch* here is not the patch of NoPatchRuleByDiagonalization's patch rule.

### G9. Layers named by their mathematics

- Layer 1: the triform and slope bins.
- Layer 2: preparation, separation and tiles.
- Layer 3: simplices, patches and folios.

No layer is named after a chapter or paragraph of a source ("Three slots" is cited as a locator only).

## Final targets

**Notation and statuses** are as filed: T1 means the route is complete from Mathlib, the cited sections of Parts V and VI and earlier sections; definitions are marked as such. Library paths are under GT = `lean/OAI/NumberTheory/RankCircuits/Sharp/Gate` of OAI26lib at commit 25d68c0. Each target restates every clause of its filed section in the design's own words; the summaries below fix the objects and the corrections, not every clause. R is a stage over a field K (Part V §3), n ∈ ℕ, p a point, sel_(n,p) the select of the knife in question (Part VI §7).

### Layer 1: the triform and slope bins

- **T1 (§1) Triforms.**
  - (a) Definitions: interior triples; the corner knife (0.9, 0.01) with lo(r) = 0.89r, hi(r) = 0.91r; tri_(n,p)(X) = e_p(X_0X_1X_2) − sel(X_0, X_1X_2) − sel(X_1, X_2X_0) − sel(X_2, X_0X_1); the sliced triple sl_i X; Triple(d, x), the nested triple admissible sum. With G5(b), tri^d for every knife d.
  - (b) T1: shift invariance; linearity for R in each slot; the difference formula tri(X) − tri(Y) = tri(X_0 − Y_0, X_1, X_2) + tri(Y_0, X_1 − Y_1, X_2) + tri(Y_0, Y_1, X_2 − Y_2); tri(X) has rate r_p; Triple(i ↦ tri(sl_i X), tri(X)); a port containing every d(i) contains x; Triple passes through Regular maps and differences.
  - (c) T1: if B : M → ports of R (M a commutative additive monoid) has every B(a) Hardy and B(a)·B(b) ⊆ B(a + b), then X_j ∈ B(d_j) gives tri(X) ∈ B(d_0 + d_1 + d_2); the instances Ge, rates, Mark(l, ·) for l off the spindle, tracks T(k, d); the ink law: X_j − Y_j in a hue h for each j gives tri(X) − tri(Y) ∈ h.
  - (d) T1: x positive with x² = 1 gives tri(x, x, x) = −2·e_p(x).
  - (e) T1: exclusion (rates d_j ≥ 0, Σd = r_p, d_0 > 0.95r_p give tri = 0) and shape (positive X_j and tri(sl_i X) ≠ 0 give an interior t with slice i_j at rate t_j·r_p).
  - (e′) T1: exclusion and shape for every knife d = (t, η) and every c with t + η < c and 1 − c < t − η (G5(b)).
  - (f) T1: at a watch w, for finite sets E, F and signals with Σ_a x_a = X_0, Σ_a y_a = X_1 and Σ_c z_(a,b,c) = X_2 for all a, b: Σ_(a,b,c) tri_w(x_a, y_b, z_(a,b,c)) = tri_w(X).
  - Manuscript: K = raw − Σ_i M_i(0.9) after Definition 3.123 (OAI26RHE p. 252); the bit identity of Lemma 3.122 (p. 251) has no counterpart. Library: `GT/Triform.lean`.
- **T2 (§2) Slope bins.** Let l be a line.
  - (a) Definitions Bounded(l, H, x) and Near(l, ε, a, x); T1: monotonicity in ε, keep (Matches(box(l, a − δ, a + δ), x, x) for ε < δ), flip, clip (ε ≥ 0), and transport of Slope(m, c, ·) through a box on a line compatible with m.
  - (b) Definitions: meshes (σ, H), 0 < σ ≤ H, N = ⌈H/σ⌉ + 1, labels λ_i = iσ for −N ≤ i < N; T1: λ_(−N) < −H, H < λ_N ≤ 3H, 2N ≤ 6H/σ, |λ_i| ≤ 3H, and a box output on a label is Near(l, σ, λ_i, ·).
  - (c) **Theorem (T1, binning on a mesh).** G live, g ≥ 1, at most e^g labels, x integer of size g: Get(g, some integer signals f_i of size 65g, one per label, sum to x and satisfy Box_w(l, λ_i, λ_i + σ, x, f_i) at every watch where e(x) is Bounded(l, H)).
  - (d) T1: the cover identity Σ_i box(l, λ_i, λ_i + σ)x = x for x of rate r > 0 in Mark(l, −Hr) ∩ Mark(−l, −Hr).
  - Library: `GT/Binning.lean`.

### Layer 2: preparation, separation and tiles

- **T3 (§3) Resolutions and preparation.**
  - (a) Definitions: a resolution ρ ≥ 32; γ = e^(−256ρ), Θ = e^(10⁷ρ), ε = e^(−10⁹ρ); the meshes coarse (γ, e^(256ρ)), fine (ε, Θ), out (ε, 8Θ). T1: ε ≤ γ ≤ 1, Θ ≥ 100, 3e^(256ρ) + 4 ≤ Θ, at most e^(600ρ) coarse labels and at most e^(10¹⁰ρ) fine and out labels.
  - (b) Definitions: After(f, l, a, x), Small(i, f, x), Prepared(i, x) with its three clauses.
  - (c) T1: After along a matching map is a slope of the output; Small gives Bounded(l, Θ, ·) on axis i; Prepared(i, ·) passes along cut words over an axis j ≠ i.
  - (d) **Theorem (T1, preparation).** G live, ρ a resolution, x integer of size ρ, i an axis: Get(2ρ, e(x) is Prepared(i, ·) at every watch of the scope).
  - Library: `GT/Preparation.lean`.
- **T4 (§4) Separation on one axis.**
  - (a) Definitions: stencils on axis i (labels |s_j| ≤ 3Θ), rows, Spec(a, b, c, n), Fence(w, X), Sound(w, X), Total(X, Y). T1: Total composes over a product of index sets.
  - (b) **Theorem (T1, separation).** G live, q ≥ 10¹⁰ρ, X_j integer of size q, i an axis, a, b ≥ 0: Get(q, rows c_k on axis i, at most e^(10¹¹ρ) of them, with Total(X, (c_k.x)), each with Spec(a, b, 10⁶q, 2), each Sound(w, X) at every watch of the scope at which every e(X_j) is Prepared(i, ·)).
  - Library: `GT/Separation.lean`.
- **T5 (§5) Triangles and tiles.**
  - (a) Definitions: Δ(s, t); triangles (L on axis 0, R on axis 1, |Δ(L.s, R.s)| ≥ γ²); Fits(w, Y); tiles (signals integer of size 10²⁵ρ, raw words of length 4), Sound(w, v) of a tile, and its cut words of length 6.
  - (b) **Lemma (T1, the second direction).** If s_2 + γ ≤ s_0, some j ∈ {0, 1, 2} and a, b ≥ 0 give |Δ(shift_j s, t)| ≥ γ² for every t with (a + b)(t_2 + γ) ≤ a·t_0 + b·t_1. With G5(c), for every γ > 0.
  - (c) T1: a Sound tile reads each x_j through its cut word and Fits; reads through the cut words give Fits.
  - (d) **Theorem (T1, decomposition).** G live, ρ a resolution, v integer of size ρ: Get(ρ + 1, tiles e_k indexed by pairs of row indices, at most e^(2·10¹¹ρ), with Total((v, v, v), (e_k.x)) and every e_k Sound(w, v) at every watch of the scope).
  - Manuscript: the paragraph "Three slots" (OAI26RHE pp. 252–253) separates each slot from the hull of the other two on six axes; the Lean uses two axes and the determinant bound γ². Library: `GT/Triangle.lean`.

### Layer 3: simplices, patches and folios

- **T6 (§6) Simplices.**
  - (a) Definitions: out pairs b; vectors compatible with b for a triangle; the output word post(b), of length 2.
  - (b) T1: two vectors compatible with the same b differ by at most e^(−ρ) in each coordinate (Cramer's rule on the 2 × 2 system with determinant Δ, and 192εΘ ≤ e^(−ρ)γ²); the anchor: some interior v is within e^(−ρ) of every compatible vector.
  - (c) T1: for a stencil off the spindle and Near(c.l, 2ε, c.s_j, e X_j), a sliced triform at an interior v lies in Mark(c.l, (v·c.s − 2ε)r_p) and Mark(−c.l, (−v·c.s − 2ε)r_p); a nonzero box(c.l, λ, λ + ε) of it gives |v·c.s − λ| ≤ 4ε; the cover Σ_λ box(c.l, λ, λ + ε)(tri_w(X)) = tri_w(X) over the out labels.
  - (d) T1: Fits(w, X) gives Σ_b act(post(b))(tri_w(X)) = tri_w(X), and a nonzero act(post(b)) of a sliced triform has a vector compatible with b at its rates.
  - Manuscript: Definition 3.124 and the claim after it (OAI26RHE p. 253). Library: `GT/Simplex.lean`.
- **T7 (§7) Patches.**
  - (a) Definitions: shares, children, Spare(c, v, x), patches (a tile, an out pair b, a share σ within e^(−ρ) of every compatible vector), value(Z), Replaces(w, x, Z), Funded(prec, w, T, x, p, k).
  - (b) T1: a Sound tile gives Replaces for the constant children; Replaces gives Fits; the hue law: Replaces for x and x′ with Like_h(e x(s)_j, e x′(s)_j) gives value(Z) − value(Z′) ∈ h.
  - (c) T1: Replaces(w, x, Z) and Funded(ρ, w, T, x, p, k) give value(Z) ∈ T(k, r_p).
  - Library: `GT/Patch.lean`.
- **T8 (§8) Folios and the reference folio of a sign.**
  - (a) Definitions: pages (at most e^(10¹²ρ), T1), folios, Sound(f, w, v), Eval(f, w, x, v) ("for all large n", Mathlib's `Filter.atTop`), signs; (−2)^(−1) is the inverse in K, read as 0 where 2 = 0.
  - (b) T1: Sound gives Eval for the constant children; two evaluations with alike children give alike outputs (Like_h); Eval with Funded gives e_p(e u) ∈ T(k, r_p).
  - (c) **Theorem (T1, reference folio), as filed.** K of characteristic 0, G live, ρ a resolution, v a sign: Get(ρ + 1, some folio f has Sound(f, w, v) at every watch of the scope).
  - (c′) **Theorem (T1), general form (G5(a)).** The same for every field K in which 2 ≠ 0; (c) follows.
  - Manuscript: the bit identity of Lemma 3.122 (OAI26RHE p. 251), compared only. Library: `GT/Patch.lean` (`Game.folio`).

## Suppliers

This part comes after all of these in the merge order.

- **PressureLawsAndTaggedPacketsPartV** (Part V; triaged as `part-ii`, packages/PressureLawsAndTaggedPacketsPartV/target.md; not designed, not in the merge order). §3 and §4, at the ids of G3.
- **PressureLawsAndTaggedPacketsPartVI** (Part VI; claimed target #40971, not triaged, not in the merge order). §§3(a)–(b), 3(e), 4(a)–(d), 5(a)–(c), 6, 7(b)–(d), 9(b)–(d), 13(a), at the ids of G3.
- **Mathlib**: the names listed under Scope.
- **The Base, not a direct supplier:** PressureLawsAndTaggedPackets (Part I; #7656, head 4300cfd; merge order position 61). No statement of Part I is cited.
- **Compared only, not suppliers:** DispersiveHarmonicAnalysis 2.2 (main; bilinear Fourier multipliers, §1's Classification); Part VII §1(a) and §7 (the tie, the power lemma; G1).

## Consumers

**This family.**
- **PressureLawsAndTaggedPacketsPartIX** (#40990): triples with total (Notation), interior vectors (§1(a)), the triform with its difference identity and its expansion at a watch (§1(a), (b), (f)), resolutions (§3(a)), tiles, their cut words and Tile.Sound.read (§5(a), (c)), the output word (§6(a)), shares, children, Spare, patches, value, Replaces and Funded (§7(a)), folios, pages, Sound, Eval (§8(a)), Eval.like, Eval.track, Sound.eval (§8(b)), signs and the reference folio (§8(a), (c)). Its correction step (§§1–3) and token lemma (§8) are built on these.
- **PressureLawsAndTaggedPacketsPartX** (#40992) names §5(a) and §7(a) only to say that its tiles and its Funded are other objects.
- **PressureLawsAndTaggedPacketsPartVI** (#40971) and **PressureLawsAndTaggedPacketsPartVII** (#40973) name this part in Consumers and comparison sentences. Both are earlier parts; their triages should turn those mentions into names without section ids (R2).

**Other families.**
- **ActivationOfProjectedProducts** Part IV (#41538) names the Stencil and Fence of §4 only to say they are other objects.

**The library's own consumers.** `GT/Correction.lean` and `GT/Tokens.lean` (Part IX), located in the report only.

## Sources

- **OAI26RHE.** OpenAI, *The Riemann hypothesis for elliptic curves over Q and their symmetric powers*, OpenAI Math Release preprint, December 19, 2026 edition.
  - Where: repository openai/math at commit 25d68c0, file `paper.pdf`.
  - Licence: Apache-2.0; licence class author-page; certified in `sources.toml`. The key is the same as in Parts I, II and V.
  - Machine-written and not refereed. Printed pages equal page positions.
  - Locators, checked in the PDF text: 3.6.4 with Lemma 3.118 (p. 246); 3.6.5 (p. 250) with Lemma 3.121 (p. 250), Lemma 3.122 (p. 251), the paragraph "Selecting one fraction" (pp. 251–252), Definition 3.123 and the paragraphs "Two slots" and "Three slots" (pp. 252–253), Definition 3.124 with the claim after it and the paragraph "Assigning the ratios" (p. 253).
- **OAI26lib.** The formal library in the same repository at 25d68c0, `lean/OAI/NumberTheory/RankCircuits`.
  - Licence: Apache-2.0; author-page; certified, keyed by `Sharp/Gate/Triform.lean`.
  - Read through the sources service at the same commit: `GT/Triform.lean`, `Binning.lean`, `Preparation.lean`, `Separation.lean`, `Triangle.lean`, `Simplex.lean`, `Patch.lean` (restated); `GT/Knife.lean`, `Form.lean`, `Tokens.lean` (located). The service refused `GT/Correction.lean` as an unrecognised file; it is a consumer file of Part IX, located only, and nothing here depends on its text.
  - The design reads the other located files named in the filed Source lines (`Rates`, `Boxes`, `Planes`, `Stage`, `Track`, `CutWord`, `Scatter`, `Game`) in the same way if it needs them.
- **Nothing else is needed.** No book or paper is cited; Cramer's rule is Mathlib's. No references request was filed.

## Risks

- **R1. Sequencing.** Both suppliers are outside the merge order: Part V is triaged but not designed (and itself waits for Parts III and IV and for ArithmeticTensorProductFormulaPartX, its R1), and Part VI is a claimed target not yet triaged. The section gate refuses citations of such roadmaps, so this design waits until Parts V and VI are designed and ordered. Restating any of their statements here would make a second owner, so that is not an option.
- **R2. Coordination with sibling filings.** Parts VI and VII, both earlier, cite this part by section in Consumers and comparison sentences (Part VI's preamble, its §7 and its §13; Part VII's preamble). If their designs keep those ids, the citation graph has edges from suppliers to this consumer. Their triages should name this part by title only. Part IX cites the filed numbers, which G2 keeps. The worker or a maintainer passes this brief to the triages of Parts VI, VII and IX; this brief cannot edit their filings.
- **R3. Size of the acceptance test.** A roadmap file imports no other roadmap's file, so `Suggested.lean` cannot use Part V's stages or Part VI's selector. Priority, by what can be stated with simple local definitions:
  1. §5(b), the second direction, and §6(b), closeness of compatible vectors: statements about triples of reals, Δ and labels, self-contained;
  2. §2(b) and §3(a), the numerical facts of meshes and resolutions;
  3. §1(d) and §1(e′) for an abstract triform: a commutative K-algebra A, a K-linear map e_p, a set of positive elements and a map sel with the properties of Part VI §7(c)–(d) as hypotheses (no sorry'd data);
  4. §§3(d), 4(b), 5(d), 8(c), (c′) in the README only, unless a compact local model of games can be stated.
  No `.choose` or `.some` in a definition (G7), no `set_option`.
- **R4. Unrefereed sources.** Everything rests on a machine-written, unrefereed manuscript and library; nothing was built. The routes are complete from the statements of Parts V and VI, which are themselves only filings. The numerical side conditions are many; the report records the ones I checked, and the design rechecks every one it writes.
- **R5. Words with two meanings.** Sound, Funded, tile, row, Near, stencil, fence, folio and patch also name other objects (G8). The README says so once, so that the section gate and reviewers do not confuse them.
