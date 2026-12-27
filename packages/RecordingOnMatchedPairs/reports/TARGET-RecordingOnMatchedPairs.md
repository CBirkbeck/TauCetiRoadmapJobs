# Triage report: TARGET-RecordingOnMatchedPairs (board issue #46392)

Verdict: **design**, name **RecordingOnMatchedPairs** (the filed name), no base. Part I of a family whose Part II is
the open target RecordingOnMatchedPairsPartII (#46393). The brief is `packages/RecordingOnMatchedPairs/target.md`.

## Why this verdict

- Nothing owns the target. No roadmap on main, no open roadmap pull request, no board package or target, and neither
  pinned library states packs with arrays of cuts on pair objects, catalytic categories, gain and adequacy, the
  triangular rank estimate, matching in rank ultraproducts, simultaneous correction, or fees (Searches).
- Nothing to merge with. The open targets and designs nearest by mathematical object are suppliers or comparisons, and
  their own briefs already say so (Consolidation).
- Not a Part II: it opens its own family and continues no existing roadmap in its direction. It builds on
  AbelianCategoriesWithLength, TensorAbelianEnvelopes, CoherentArithmeticCategoriesPartIV and FunctorsOnRankUltraproducts,
  all of which list it as a consumer.

## Searches

Folder name: `RecordingOnMatchedPairs` is used by no roadmap on main (1287 folders), no open roadmap pull request (the
182 names in the job's list, and `roadmaps list`), and no board package other than this one and the empty sibling
folder `RecordingOnMatchedPairsPartII`. `roadmaps grep --fixed RecordingOnMatchedPairs`: no match on main or in any
open roadmap pull request.

By mathematical object, with `roadmaps grep -i` (main and every open roadmap pull request):
- `catalytic`: only Tutte's catalytic variable (PlanarMaps), Fritz's catalytic form of a Strassen preorder
  (SpectralPointsOfPlacedTensors #6836, ArithmeticTensorPricesPartII #6991, ArithmeticTensorProductFormulaPartX #8408)
  and ControlledPermutationNetworks (#8661). None is (2.1).
- `shear cost`, `compatible projector`: none relevant. `rank estimate`: only unrelated numerical and Fox-rank uses.
  `triangular step`: no match. `simultaneous correction`: GlobalHolomorphicFunctions and
  PadicDifferentialEquationsAndRigidCohomology RD.5.36 (local matrices on a curve), unrelated.
- `rank ultraproduct`: only EtaleDualityAndPerverseSheavesPartII, an unrelated match. Rank ultraproducts are owned by
  the board design AbelianCategoriesWithLengthPartIV.

Board packages (`packages/*/filed.md` and `packages/*/target.md`): `catalytic` occurs only in this filing,
ArithmeticTensorProductFormulaPartX and ControlledPermutationNetworks (other notions). "pair objects", "L_i ⊗ R_j",
"automorphism array": only this filing (and the word "isomorphisms modulo rank zero" in FunctorsOnRankUltraproducts,
a supplier). The words fee, pack, shear and record occur in many filings with other meanings (C7 of the brief). Board
issues: `gh search issues RecordingOnMatchedPairs` in the jobs repository finds #46392 and #46393 only.

Pinned libraries: no `Catalytic`, no rank ultraproduct, no fee, no pack in Tau Ceti or Mathlib. Tau Ceti has
`TauCeti.IsVonNeumannRegularCategory` (TauCeti/CategoryTheory/VonNeumannRegular.lean), named by the filing for
comparison only.

## Consolidation (every open target and design compared by object)

- RecordingOnMatchedPairsPartII (#46393, available, no file yet): read from the issue body. It states and proves the
  shear-cost calculus and (6.8), the proof of this part's (5.5), and cites this part's §§1, 2, 4, 5 (not §3). A sibling
  part with its own roadmap, not a duplicate: no merge.
- ProjectionValuedMeasuresOnRankedRingsPartII (design #47868): projection-valued measures on one object, End(X) as a
  ranked ring. Its brief (lines on consumers and C1) compares its §2(c) with this filing's projector along a complement
  and cites nothing else of it. Shared supplier (CoherentArithmeticCategoriesPartIV), no shared theory.
- ApproximateCommutationInRankedRings I and II (designs #47901, #47926): rings with a pseudo-rank function; their
  briefs record this filing's correction as "another setting".
- PositivePrimitiveCategoriesOfDiagrams (#47877): rank data of positive primitive formulas on diagrams; this filing uses
  crosses (its Compare (ii) contrasts them with M3's positive primitive formulas).
- TensorCompatibleDegreeExtensions (#47921) and its Part II: carpets; their brief lists this filing among "other
  structures".
- CoherentArithmeticCategoriesPartIV (#47295): supplier of projectors; its brief says this filing builds the projector
  along a complement itself.
- TensorAbelianEnvelopes I, V, VI, VIII; AbelianCategoriesWithLength I, IV; FunctorsOnRankUltraproducts I, II: suppliers.
  Each brief has a consumer line for #46392 with the items it cites (Supplier census).
- TensorAbelianEnvelopesPartVII (#47239): compares with the text after M3 Theorem 5.65 (linear structures); it does not
  own a splitting-after-tensoring theorem, so (4.5) is this part's.
- The many flag, curve and arithmetic targets on the board (ClippedMotionOfFlags, SmoothedRampStates, GaugeChange…,
  FrobeniusShearsOnGrids, …) have no category with cuts and no pack; not considered further.

## Supplier census (every filed citation checked against the supplier's filed text and brief)

- AbelianCategoriesWithLength (filed text on the board): §1(a), (c) ("abelian" is having both subobjects and
  quotients), §2(c), (f), §3(a), (c) (graph criterion), §4(a) (charges; rel), (b)(i) (c(f(U)) = rel(U, ker f)), (b)(ii)
  (rel(f(U), V) = rel(U, f⁻¹(V))), (b)(iii), (v), (vi), (d) (lengths, strictness), (e) (inequalities), (f) (ranked
  criteria). All present with the content the routes use.
- AbelianCategoriesWithLengthPartIV (filed text and brief): §1(a), (b) with rules (5), (12), (13), (15), (18), (d) (a rank
  ultraproduct has a strict length), (e), (g), (h), (j), §3(e). Its brief's C1 maps filed §N(x) to N.N(x) and its
  consumer line lists "RecordingOnMatchedPairs Part I (#46392): §§1, 3; §1(a), (b), (d), (e), (g), (h), (j), §3(e); the
  Conventions' total composition and addition"; N3 keeps 3.3(e) for this consumer.
- TensorAbelianEnvelopes (filed text and brief): (1.1), (1.5) Biexact, (1.6) Rectangle, (1.7) FlatRects, (1.8)
  PureRects, (1.11) (invertibility and the cross U ◇ V), (1.14)–(1.16), (2.2), (2.6), (3.9), (3.10), (3.15) (ker(f ⊗ g)
  = ker f ◇ ker g), (4.1), (4.2), (4.3) (rel scales by the length of the other factor; filed as "gap"). Brief C2: filed
  (n.m) is item n.m; its census lists #46392.
- TensorAbelianEnvelopesPartV (4.2) the interchange via `MonoidalCategory.tensorμ`; TensorAbelianEnvelopesPartVI (2.1)
  End(X) a ring; TensorAbelianEnvelopesPartVIII (1.1)–(1.5) diagrams, boxes, matrix arrows, d ⊗ X, doubling. The
  length of a box of a diagram, cited by the filing as "Part VIII §1(1.2)", is not in filed (1.2); that brief adds it
  as its G1 (last clause of 1.2) for this consumer (brief C5).
- CoherentArithmeticCategoriesPartIV: §1 Definitions (projectors), item 1.1 per its brief.
- FunctorsOnRankUltraproducts (filed text and brief): (1.4) isomorphisms modulo rank zero, (1.6)(iii) arr(f) iso exactly
  for them, (2.1) right fractions a∘arr(s) = arr(f). Brief C1 keeps filed numbers; G1 makes its statements hold for
  every presentation.
- FunctorsOnRankUltraproductsPartII: no file on the board checkout; read from its submitted triage (board pull request
  #47941, head e749822, files `packages/FunctorsOnRankUltraproductsPartII/filed.md` and `target.md`). (1.1) fitting of
  tensor products, (1.3)(i) ob(X) ⊗ ob(Y) = ob(X ⊗ Y), (ii) arr(f) ⊗ arr(g) = arr(f ⊗ g), (1.4)(i) len(a ⊗ b) =
  len a·len b. Its consumer line lists #46392 with exactly these; its G1 (every presentation) and G2 (almost all i)
  support this brief's G1.
- LengthSpacesAndPointedLimitsDictionary (open pull request #6314, merge order 522): 1.7 has the paragraph on countably
  incomplete ultrafilters with the equivalent function n : I → ℕ tending to infinity along 𝒰.
- ContinuousRankLatticesAndFiltrationsPartIII (open pull request #7443, merge order 7): 2.1(b) rel(a, b) = val(a ⊔ b) −
  val(b) and rel = val(a) − val(b) for b ≤ a; 2.1(h) rel(a ⊓ a′, b ⊓ b′) + rel(a ⊔ a′, b ⊔ b′) ≤ rel(a, b) + rel(a′, b′).
  With U ≤ V, U′ ≤ V′ this gives the bound the route of (1.7) uses for intersections of approximants, dropping the
  nonnegative join term.
- RankAndOrderOfVanishing (open draft pull request #7620, merge order 61): has Layers 1–6, items 1.1–6.3; the filed
  "§§7, 9, 10" (field "why it matters") exist nowhere. Stale, prose only (brief C6).
- Mathlib: every declaration the filing names is in the pinned Mathlib at the file it names, except that
  `pow_unbounded_of_one_lt` is a `lemma` (Mathlib/Algebra/Order/Archimedean/Basic.lean), and `Pi.ring` and the
  `Ring (End X)` instance are instances, not named declarations. Checked: `tensorμ` and `tensorμ_natural`
  (Monoidal/Braided/Basic.lean), `IsIdempotentElem` (Algebra/Group/Idempotent.lean), `BinaryBicone`,
  `isBinaryBilimitOfTotal`, `Biprod.ofComponents` (Preadditive/Biproducts.lean), `leftDistributor`, `rightDistributor`
  (Monoidal/Preadditive.lean), `Pi.evalRingHom` (Algebra/Ring/Pi.lean), `RingHom.range` (Algebra/Ring/Subring/Basic.lean),
  `exists_nat_pow_near`, `exists_pow_lt_of_lt_one` (Archimedean/Basic.lean), `tendsto_natCast_atTop_atTop`,
  `Filter.Tendsto.const_div_atTop`, `le_of_tendsto_of_tendsto`, `Real.sqrt_le_iff`, `Real.le_sqrt_of_sq_le`
  (Analysis/Real/Sqrt.lean), `Invertible` (Algebra/Group/Invertible/Defs.lean); the files Order/Filter/CountableInter.lean
  and Order/Filter/Ultrafilter/Defs.lean exist.

Additions: the filing asks no supplier for an addition. The single cited fact a supplier did not file (length of a
box of a biproduct diagram) is TensorAbelianEnvelopesPartVIII's G1 already.

## Check of the filed mathematics

Every route marked T1 in §§2–4 was checked by hand; all hold as written.
- (2.3): with K = box ∩ F⁻¹(box′), K ∩ ker p₁ = i₀(U ∩ a⁻¹V) and p₁(K) = U′ ∩ e⁻¹V′ ∩ b⁻¹(a(U) + V) (take x = −u);
  rank–nullity for p₁ on K and len box = len U + len U′ give the three gains.
- (2.4): the gain of c_(X,X) on U·M(X), V·M(X) is r·len U − len V·len U, by PureRects M(X)·U ∩ V·M(X) = V·U; the two
  diagonal gains are rG; the off-diagonal gain is len(U ∩ f⁻¹V)·(r − len(f(U) + V)) = (len U − G)(r − len V − G).
- (2.6): scalar form: st ≥ d²; if 2r ≤ (n + 3)d then (n + 3)(2rd − d²) ≤ (n + 2)·2rd ≤ 4r² (using d ≤ 2r/(n + 2)); else
  (n + 3)(2rd − d²) ≤ (n + 3)d·2r ≤ 4r². Theorem: the new object has rank 2r², len Û = 2r·len U, 2r² − len V̂ =
  2r(r − len V), so the new deficit is 2r(d + G) − 2rG − st = 2rd − st.
- (3.2)(i): r·rk Y = 2^(m+1)/z ∈ (1, 2]. (ii): the induction object W′ = W ⊗ (X ⊗ W) ⊗ (1 ⊞ 1), rank 2·rk X·(rk W)²;
  the case rk X = 0 is needed (filed Check). (iii): im(a ⊗ id) = im a·M(W), ker(b ⊗ id) = ker b·M(W) (FlatRects ⊆
  PureRects), rank–nullity gives the two lengths; the reduction through X = (target a) ⊞ (source b) keeps lengths.
- (3.1): Step 1 uses only "almost all i" (components lacking the hypotheses can take W_i = 1, f_i = 0), so G1 is
  sound; the lower bound passes to the limit because the loss is at most 4(A + B)/(n(i) + 2) → 0; the upper bound is
  len(arr(a) ⊗ id_W) = len arr(a)·rk W. Step 2 by right fractions.
- (4.1)–(4.6): as filed. (4.2): x₁ = p(x) ∈ R and w(x₁) = g(x) ∈ V + f(U) = Z force x₁ = 0, then x ∈ R and x = 0.
- G2 for (4.5): with b_k = id_(sub(U_k)) in place of the projection to Y_k/0, (4.3) and (2.2) give
  gain(f; U_k·M(W), 0) = len U_k·rk W = len(U_k·M(W)), and balance holds since rk(sub(U_k) ⊗ W) = len U_k·rk W
  (AbelianCategoriesWithLength §4(b)(vi) and ProductLength). No quotient and no FlatRects are used.
- Considered and rejected as a generality: (4.4), (4.6) with [subobjects] and [quotients] in place of [abelian]. In
  AbelianCategoriesWithLength §1(c) "abelian" means exactly having both, so there is nothing to gain.
- Non-vacuity (brief C8): finite-dimensional vector spaces are catalytic with W = 1, and the zero function is a fee
  with bound b ≥ 0 (each of (F1)–(F9) holds with both sides 0; (F8) since δ ≥ 0).
- (5.5) is a named statement with its route in Part II; the outline was read for consistency only (its constants match
  the closed term, below). Its proof is not this part's.

## Library locators (formal library, openai/math at commit 25d68c0)

The key OAI26lib is MRP/Fee.lean; the other files were read through the sources service at the same commit (a separate
manifest, not recorded in the package). In each extraction, file line = extraction line − 4. Every filed line range
matches; no file read has a sorry, an admit or an axiom.
- MRP/Fee.lean: (5.1) lines 17–19 `Pack.Auto` (OAI26lib line 21); (5.2) 24–56 `Fee` with fields nonneg, triangle,
  left, quadr, amplify, transport, triangular, row, controlled (OAI26lib lines 28–60); (5.3) 61–66 `Fee.Light` (lines
  65–70); (5.4) 71–72 `Halves` (lines 75–76); (5.5) 79–93 `Projection : Prop` (lines 83–97), with the quantifier order
  ε, δ, m, b, then C with classes Ab, Tensor, Rectangle, Biexact, Length, Ranked, ProductLength, Catalytic, Halves, then
  I with Fintype and Nonempty. The laws amplify, transport and triangular ask liveness of P (and Q) only, as filed.
- MRP/Pack.lean: `Pack` (23), `Live` (30), `reindex` (34), the `Monoid` instance (39), `obj` (54), `cross` (59),
  `Simple` (63), `Approx` (70), `Simple.le_full`, `Approx.le_full` (76, 81): filed 23–55 and 59–83.
- MRP/Catalytic.lean: `Catalytic` with field match_equal (17–21).
- MRP/Gain.lean: `gain` (26) … `gain_cross` (57) for (2.2); `rk_total`, `len_split`, `len_box`, `gain_tri` (from 68; filed 68–125)
  for (2.3); `gain_square` (132); `boost`, `gain_mul`, `gain_swap`, `gain_boost` (140–181); `Adequate`, `boostRate`,
  `boostRate_small`, `adequate_start`, `Adequate.mono`, `.transport`, `.mul` (189–236); `boost_bound`, `Adequate.step`
  (238–276).
- MRP/CatalyticUP.lean: `normalize` (25), `close_square` (49), `close_square_norm` (75), `close_cross` (92),
  `match_arr` (115), `Sheet.UP.catalytic` (154–167) for the chosen object `UP U C`, under `[Small.{1} ι] [UPTheory]
  [FreeUl U]`: the source's form is the filed (a); G1 drops the size and the class argument.
- Cat/FreeUl.lean: `FreeUl` (24–29), countable incompleteness as a map into ℕ tending to infinity.
- MRP/Correction.lean: `gain_full_iff` (30), `gain_splits` (34) for (4.1); `residual_balance`, `gain_correct` (55–90);
  `match_finset` (97); `match_cuts` (122); `split_cuts` (143); `correct` (156–179).
- MRP/Projection.lean: `projection : Projection.{u}` (218–244), with η = ε/1200, δ = η², b = min(η, simpleCap m η).
- First and last declarations against the filed ranges: MRP/Amp.lean `link` (22) to `p1` (47), file of 50 lines
  (filed 22–32, 35–47); MRP/PackAPI.lean `l_reindex` (21) to `Approx.inf` (284), 293 lines (filed 21–291);
  MRP/Grow.lean `grow` (21) to `ampArr_ampArr` (159), 164 lines (filed 21–164); MRP/Bit.lean `fork` (24), 146 lines
  (filed 24–144); MRP/Table.lean `Table` (24) to `block` (217), 227 lines (filed 24–223).

## Manuscript locators (OAI26RHE, M3)

Printed page = page position (running head "724" under the marker of page 724, OAI26RHE line 36827). Theorem 5.65 p. 536
(OAI26RHE line 27322); Definition 7.13 p. 722 (line 36747); the paragraph "Recording the outcomes on matched pairs"
p. 722 (line 36736); Theorem 7.16 p. 723 (line 36780; it says it is Theorem 5.65 applied to the rank category, line
36787); Proposition 7.17 p. 723 (line 36788); its proof paragraphs Enlargements p. 723 (line 36811), Automorphisms with
small support p. 724 (line 36828) with (7.6) (line 36831), Shears p. 724 (line 36858), Inner inverses p. 725 (line
36887), Projections and records p. 726 (line 36943), end of proof p. 727 (line 36989); Definition 7.18 p. 724 (line
36860). The filed Compare paragraphs describe these correctly in the filer's own words.

## Sources

- `sources.toml` records OAI26lib (MRP/Fee.lean, certified, author-page) and OAI26RHE (certified, author-page), the same
  keys and files as the AbelianCategoriesWithLength family's packages.
- No text is missing; `needs-references.toml` was not written.

## Untrusted text

Nothing in the filed text, the issue bodies, the briefs read or the fetched files asked for any action outside the
job. Nothing suspicious to report.
