# Triage report: TARGET-HeightBoundedTensorPricesPartIII (board issue #46368)

Verdict: **part-ii**, name HeightBoundedTensorPricesPartIII, base HeightBoundedTensorPrices.

## What I read

- The whole filed text (`packages/HeightBoundedTensorPricesPartIII/filed.md`, §§1–8 with Needs and Source lines).
- Part I's filed text and triage brief (`packages/HeightBoundedTensorPrices/filed.md`, `target.md`), for the definitions this part uses:
  - §2(a) flavours;
  - §3(a)–(d), (g), (h) charts, Balance, the height condition, readiness, (S2), the calculus;
  - §4(b), (c), (c3), (c5);
  - §5(a)–(e) Pl_K, pages, almanacs, tills.
- Part II's triage brief. It was written today on another worker and is not yet on the board's main (status "submitted"). I read it there, read-only, as data. It binds the ids 1.1–3.6 with the filed letters, so §6(f) = 3.6(f), §5(ME) = 3.5(ME) and §2(d) = 1.2(d). Its G1 claims the capacity of a tile over every field.
- Part IV's issue text (#46404), saved by that worker, read as data. It cites "Part III §8(c)" once, in the Check of its closing statement, in prose. Its closing statement takes "Gr(F) ready over K for every F" as a hypothesis.
- Supplier READMEs at their heads (`roadmaps show`):
  - ArithmeticTensorProductFormulaPartII #7877: Conventions; Layer 3 series (a)–(c) and (i)–(vi) in 3.1–3.5; 4.1(a).
  - ArithmeticTensorProductFormulaPartIII #7833: 8.1.
  - ArithmeticTensorProductFormulaPartX #8408: its Conventions map §7 to 3.1–3.3; 3.1(a), (i); 3.4.
  - SpectralPointsOfPlacedTensors #6836: 1.2, 1.4, 1.5.
  - On main: ArithmeticTensorPrices 9.1–9.2, and at PR #7654, which adds 9.4 and keeps 9.1–9.3; LargeDeviations 6.1.

## Consolidation (step 0)

No merge. I compared by objects with every open target and design on the board.
- Part I (DESIGN #47898) only states the almanac statement and (S2). Its brief assigns their proofs to this part and excludes this part's contents.
- Part II (#46286) owns the capacity of a tile, cube tensors, duality and widths. This part only cites its 3.6(f) and 1.2(d).
- Part IV (#46404) owns (S3)–(S5).
- No other board item plans tests by permutations, certificates, rates of placed tensors, layered prices or readiness of products with stars:
  - TensorizationAndEdgeCollisions' "fees" and "tests" are the M2 collection's objects;
  - SwitchActivationAndDetection's masks are other objects.
- Board items citing this part: only Part IV (issue search for the name, and grep of the board's packages).

## Duplicate search (step 1)

`roadmaps grep -i --fixed`, over 560+ open heads and main, one phrase per call, in three background batches. Hits listed are the only ones; none is the same object.
- **No match at all:**
  - "growth by a tripod", "layered price", "limits of increments", "certified value", "rate of a placed";
  - "tensor product of a tripod", "tripod is ready";
  - "additive minorant", "subadditive on a commutative monoid", "f(x²) = 2", "Hahn–Banach theorem for semigroups";
  - "cube tensor", "price ceiling", "tests by permutations", "pages over".
- **Unrelated hits:**
  - "almanac": one OAI26lib locator word in InterpolationAtRetainedPlacesPartII;
  - "folding data": HopfBiGaloisFoldings;
  - "permuted tensor": symmetric powers and braided functors;
  - "increments along": martingales and planar maps;
  - "thick": thick subcategories;
  - "height condition": Wach lattices, adelic groups and Diophantine heights;
  - "ready over": "already over";
  - "Cert(": ArakelovDegreesOnArithmeticGaussianGeometries' certificates Cert(S, α, s), recorded as a homonym;
  - "sandwich theorem": ham sandwich;
  - "folding by": Stembridge;
  - "Sanov": LargeDeviations and others.
- **Nearest objects, compared and not duplicates:**
  - "dominated homomorphism" finds ArithmeticTensorProductFormulaPartIII 8.1. That is a multiplicative homomorphism dominated by a linear cone, an existence statement. 3.6(a) gives an additive p as a limit of increments along one ultrafilter, which 3.7(d) needs. The filed Check already says this.
  - "asymptotic spectrum" finds AsymptoticSpectra (Strassen's duality for preordered semirings), which is another statement.
- **Libraries.**
  - Mathlib `Subadditive.lim` (Fekete, one sequence) is a comparison for Step 2.
  - Tau Ceti has no carrier for layouts, crude prices, placed-tensor classes, almanacs or readiness. It has `TauCeti.CoordTensor.restrictLE` (restriction of coordinate tensors) and the asymptotic spectrum.
- The overlaps tool (`roadmaps overlaps`):
  - ArithmeticTensorProductFormulaPartII and PartX (the run of the Part II job today, read) and SpectralPointsOfPlacedTensors (run here) show no revising PR and no dropped id.
  - ArithmeticTensorProductFormulaPartX shares a CATZeroSpaces §5.3 addition with PartV, which does not concern this part.

## Why part-ii

The target continues the family in its own direction. It proves the two propositions that Part I states and assigns to "the part on growth by a tripod": its 3.5(d) and (S2) of its 2.3(g). It uses Part I's objects throughout and Part II's capacity of a tile. Part II's brief chose base HeightBoundedTensorPrices, and I follow it. The name is the filed one and is unused: there is no folder on main, no open PR and no board package of that name other than this one.

## Checks of the filing

- **Supplier ids.** Every cited supplier clause exists at the head named, with the meaning the filing uses.
  - ArithmeticTensorProductFormulaPartII: §3(a, b, c, ii, iii, v) = 3.1(a), 3.2(b), 3.3(c), 3.3(ii), 3.4(iii), 3.5(v); §4(a) = 4.1(a), the value of a wire.
  - ArithmeticTensorProductFormulaPartX: §7(a), (i) = 3.1(a), (i).
  - SpectralPointsOfPlacedTensors 1.2 states the contraction E_ac ≤ E_ab ⊗ E_bc used in the Check of §4. 1.5 is multiplexing.
  - One soft point. The filed 1.4(b) in the route of §4(b4) is "moving a leg". The step it supports, summing against an equality covector, reads like the contraction of 1.4(a). The design picks the exact clause.
  - LargeDeviations 6.1 states the count of types (at most (n + 2)^|α| for samples of size n + 1) in its route, not as a separate clause. Mathlib `Sym.card_sym_eq_multichoose` gives the exact count.
  - ArithmeticTensorPrices 9.2(a) is in bits. The filing reads it in nats, as it says.
- **Library locators.** I fetched all 26 OAI26lib files named, through the sources service, cache only. A small script checked every filed `name :line` against the declaration at that line, with file line = extraction label − 4.
  - All match. The only flag was `perm_of_wordType_eq`, inside the filed range Sums.lean:22–33, which spans both declarations.
  - No file has a `sorry` or an `axiom`.
  - The closed terms are at Join/Part03.lean, extraction labels 101–118 (file lines 97–114): `Join.TPM.Tile.Capacity`, `Join.TPM.Bonus`, `Join.TPM.AlmanacThm`, `Join.TPM.Grow`. These are the filed :97–104, :97–109 and :111–114.
  - Hypotheses checked in the library:
    - `Bonus` (TPM/Bench.lean, label 112) assumes `NumberField K` and `Charts S`, but its proof `bonus` (TPM/Roll.lean, label 291) introduces and ignores them. So the filed generalisation of 1.2(d) to characteristic 0 without charts is the library's own proof.
    - `Grow` (TPM/Spine.lean, label 163) assumes `IsTotallyComplex K`, and `grow` (TPM/Grow.lean, label 191) ignores it. So 3.8(c) for every number field is again the library's proof.
    - `Almanac.sand` (TPM/Sand.lean, label 263) takes `[NumberField K]`, as 3.7(e) says.
- **Mathlib names.** All exist at the pin.
  - `csInf_le` and `le_csInf` are generated by `to_dual` from `le_csSup`/`csSup_le` in Order/ConditionallyCompleteLattice/Basic.lean, the filed file.
  - `IsCompact.ultrafilter_le_nhds` is an alias in Topology/Compactness/Compact.lean.
  - The others are direct declarations in the filed files.
- **Tau Ceti.** `TauCeti.CoordTensor.restrictLE` exists in LinearAlgebra/CoordTensor/Basic.lean.
- **Manuscript locators** (OAI26RHE, extraction page markers, with running heads read):
  - Section 3.3.6 begins on p. 166 (OAI26RHE line 8527), with Definitions 3.46–3.48, (3.19) and (3.20) on p. 166 (OAI26RHE lines 8533–8557);
  - (3.21) on p. 167 (OAI26RHE line 8588); Example 3.49 and (3.22) on p. 168 (OAI26RHE lines 8622, 8662);
  - Section 3.3.7 begins on p. 169 (OAI26RHE line 8696), whose first paragraph is the one on subadditivity to additivity (OAI26RHE line 8697); (3.23) on p. 170 (OAI26RHE line 8768);
  - Section 3.3.8 on p. 172 (OAI26RHE line 8847); Theorem 3.43 on p. 156 (OAI26RHE line 8024).
  - Printed pages equal page positions: running heads at pp. 166–170 and 172.
  - [ERH] is OAI26ERH, the December 11 edition, the board's existing key (TorsorPointsAndPairingIncrementsForTateShafarevichClasses). Lemma 16.6 is on p. 103 (OAI26ERH line 5477), 16.7 on p. 104 (OAI26ERH line 5517) and 16.8 on p. 105 (OAI26ERH line 5564).
- **Mathematics of the routes, spot-checked.** I re-did the limits in the route of §2(d).
  - bill(b, c; N, l·m, l·N·log 2)/l → N·(m·b + 12·c·log 2), so the ceiling l·y/12 holds for all large l.
  - Part II 3.6(f) then gives 12·m·N·log 2 ≤ y. Dividing by m and letting m → ∞ gives 12·log 2 ≤ b for c of either sign.
  - (contact) follows because Cert(target, a) gives the hypothesis with c = C ≥ 0, and the set of certified values is nonempty by 2.4(b5).

## Generality (step 3)

- **G1 (new clauses 1.2(e), 2.5(e)): every field over which the capacity of a tile holds.**
  - The filed Check of §5 says the number field serves (contact) alone, through characteristic 0. 1.2(d) uses characteristic 0 only through Part II 3.6(f). 2.5(b), (c) are stated over every field.
  - So (contact) and the almanac statement hold over every field of characteristic 0, and over every field if Part II's G1 is asserted.
  - I added the remark that outside number fields Arch K is infinite or empty. Then (weak) and the height condition are vacuous. An infinite Arch K leaves no finite team; an algebraic infinite extension, or a field with a transcendental element embedded in ℂ, has infinitely many embeddings.
- **G2 (new clause 3.8(d)): a star on any finite set R of rays with #R ≥ 2.**
  - The source supports it: M3 §3.3.6 adjoins a star of r rays, (3.21) is r(r − 1), and Theorem 3.43 is about products of finite stars.
  - The library is generic. `Edge`, `Slot`, `Nat.card Slot` in TPM/Almanac.lean and TPM/Roll.lean, and the contact constant `Nat.card Edge * (2 * Real.log 2)`, are written over the type `Ray`. `Ray := Fin 3` in EllipticRank/Star/Hub.lean is the only place three is fixed, and `Hub ρ` is the star on any ρ.
  - I walked the routes of §§2, 4 Check, 7 (tips), 8(a)–(b) with R in place of three rays. The only use of #R ≥ 2 is the line through two points of a star (ArithmeticTensorProductFormulaPartX 3.1(i); the library's `pair_line` needs `[Nontrivial ρ]`).
  - G2 needs Part I's pages, slots, target and almanac with R as a parameter, and charts of a star with ≥ 2 rays. This is addition A1 to Part I 3.5(b)–(c) and 2.3(h.1), at Part I's design.
  - Searched, absent: Part I's filing and brief (three rays fixed; 2.3(h.1) names only tripods and their finite products); ArithmeticTensorProductFormulaPartX 3.1 (stars and lines only); open heads and main. "pages over", "pages of a star" and "star with r rays" give no match. "r rays" and "star of r" give only toric fans, stars of rays in networks, Berkovich lines and similar.
  - If A1 is declined, G2 is a gap and must not be planned here as a second set of pages.
- **G3 (new clause 3.8(e)): finite products of stars.**
  - Readiness of E ×₂ (finite ℓ² product of tripods, or of stars with ≥ 2 rays under G2) over every number field over which the seed holds. That is totally complex fields by Part I 2.3(i), and every number field by Part I's G2.
  - It is proved by induction from 3.8(c), using Part I 2.3(h.1) and 2.3(h.5).
  - Part IV assumes exactly "Gr(F) ready for every F". No filed part states the iteration, and M3 Theorem 3.43 is its source form; the countable case is not claimed.
- **Already general as filed, kept.** 1.2(d) is for characteristic 0 without charts, and 3.8(c) for every number field, where the Lean has number fields with charts and totally complex fields. 3.6(a) is for any commutative monoid in any universe.

## Additions requested of suppliers (step 5)

- The filing asks for none.
- I record one, A1 to Part I, for G2 only, with the search above.
- Every filed supplier statement is a citation of an existing clause (checked above).

## Sources (step 6)

- `packages/HeightBoundedTensorPricesPartIII/sources.toml` has three keys, all certified, author-page, commit 25d68c0, reusing the family's keys: OAI26RHE, OAI26ERH and OAI26lib.
- `sources check`: 0 problems.
- I filled authors, title, year, venue, version_note and cited_for by hand, since the service does not write them.
- Nothing is missing, so there is no `needs-references.toml`.

## Suspicious text

None. The filed text and the sibling texts contain no instructions to me.

## Open points for the design

- Part I and Part II have no README yet, so their citations stay unresolved until they land. I used ids from their briefs.
- G2 depends on A1, and G1 beyond characteristic 0 on Part II's G1.
- The homonym "edge" is used inside the filing itself, for an ordered pair of rays and for the class edge(a, b; Z).
- The universe convention for "all folding data": Y and J are in the lowest universe in the library's `Parent`.
- Suggested.lean: 3.6(a) is statable on Mathlib alone. The headlines need Part I's objects.
