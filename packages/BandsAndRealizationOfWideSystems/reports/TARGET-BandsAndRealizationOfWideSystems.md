# Triage report: TARGET-BandsAndRealizationOfWideSystems (board issue #50361)

**Verdict:** `design`, with the name BandsAndRealizationOfWideSystems (Part I of a seven-part roadmap).

## 1. Consolidation with the open board

I read the full filed text (packages/BandsAndRealizationOfWideSystems/filed.md). I then compared it,
by object, with all 268 open `[Target]`/`[Design]` issues of the jobs board, using their full
bodies, not the truncated brief.

- **The defining vocabulary appears only in #50361.** Only #50361 mentions wide systems, wide data,
  exact interval diagrams or single-coordinate increases. Among the 24 targets filed in the same
  batch (#50362–#50385), none uses kernel–cokernel pairs, `ShortComplex.Splitting`, finitely
  supported real poles or `Finsupp.degree`. The only "poles" hits are #50369 and #50372, which use
  poles of functions.
- **"Toll" and "fee" elsewhere are different objects.** They occur in GlobalAndLocalRegistersPartII,
  SpecializationToCommonQuotients, ArithmeticTensorProductFormula, ExtractionOfGaussianFlagsPartII,
  ObstructionToMixing, SamplingFromExpandingNetsPartII, TensorizationAndEdgeCollisions (Fee.lean of
  the ShaFiniteness folder) and RecordingOnMatchedPairs. I read the contexts: there they mean
  scored-norm tolls, tolls of tight sectors, least expected tolls over masks, fees of signs and the
  like. None is a monotone self-map of ℝ with coinitial and cofinal image, or a restricted product of
  such maps.
- **The supplier target is a different theory.** GrowthBoundsAndRankEstimatesForDepthMatrices
  (#50365, Part I) supplies the growth classes. Its §6 "tame systems" (marked families of objects and
  morphisms in a preadditive category) is a different notion from the tame families of tolls and fees
  of filed §10. It is a supplier, not an overlap.
- **IndAndProObjectsPartII (#50378) concerns a later part.** It names
  BandsAndRealizationOfWideSystemsPartIII §2 (BSD/P4/Wide/Band/Maps.lean) as a consumer of its §2.
  That is a later part of this roadmap, not this entry.

No merge is warranted.

## 2. Is it planned already?

I ran `roadmaps grep -i --readme-only` over main and all open roadmap pull requests for:

- wide system, exact interval diagram, interval diagram, single-coordinate increase, split wide;
- toll, coinitial, generali[sz]ed inverse, weighted Hamming;
- RestrictedProduct, moderate in, kernel.cokernel pair, IsKernelCokernelPair;
- Laurent functor, principal parts, WideBasic;
- BandsAndRealization, GrowthBoundsAndRankEstimates, and each consumer name the filing gives.

Results:

- No roadmap owns wide systems, wide data, exact interval diagrams, tolls, fees, back-payment,
  weighted pole sizes or dilations of poles.
- **Interval diagram** matches only ImplicitAtlases §0.11. Those are finite interval diagrams of
  complexes over a finite poset (Pardon): maps go to subintervals and there is no exactness
  condition, so it is a different object.
- **Coinitial** matches Forcing and PerfectoidSpaces, which use Mathlib's `IsCoinitial` for density
  and cofinality. **Generalized inverse** matches matrix generalized inverses. **RestrictedProduct**
  matches RestrictedProducts and OrthogonalSpinGroups, about adelic groups. **Moderate in** matches
  OAI residue-field notions in other families. **Kernel–cokernel pair** matches GrothendieckEulerForms
  §0.1 and GeneralAlgebraicKTheory, which cite the same Tau Ceti declaration.
- **Principal parts** matches only complex-analytic uses.
- Neither the open-PR index nor ORDER.txt has the name or any consumer name.

Libraries:

- **Tau Ceti** has no Waldhausen or S-construction in category theory: `grep` for Waldhausen and
  SConstruction hits only topology files. It has no interval-indexed S-diagrams. Its `FilteredObject`
  needs a total object. It has `TauCeti.IsKernelCokernelPair`.
- **Mathlib** has `CategoryTheory.Triangulated.SpectralObject`, the triangulated analogue over
  composable arrows. It is not the same object.

So the target is not a duplicate.

## 3. New roadmap or Part II?

It builds on no existing roadmap's theory in the same direction. It cites GeneralAlgebraicKTheory
only for a new definition (an addition) and GrowthBounds only for growth classes. So it is a new
roadmap (`design`), not a Part II. The name BandsAndRealizationOfWideSystems is unused: no roadmap,
pull request, board package or ORDER entry has it.

## 4. Generality

Generality already in the filing:
- The filing already states its general statements: §1(a)–(c) for lattices, anti-isomorphisms and
  ordered groups; §2(a), (b) for restricted products; §5(a) for any partial order; §8(a) for any
  weights.
- It already generalizes the manuscript in several ways: real poles instead of integral ones, V
  arbitrary instead of finite with at least two places, and any preadditive C instead of the
  bounded family category.

I checked each route of Layers 2–3 and found that they use only the linearly ordered abelian group
structure of ℝ: degree, update, max, min and negation of depths.
- So (1)–(5) hold for poles in Finsupp V Γ, for any linearly ordered abelian group Γ.
- The manuscript's integral setting (Γ = ℤ) and the Lean's (Γ = ℝ) are both instances.
- This is recorded as final target (G) beside the filed ones.
- Layers 1, 4 and 5 need ℝ: back-payment needs an archimedean natural witness, and dilations need
  real scalars.

While checking §10(d), I found that infima of tame families also close, with the witness back_f.
This is recorded as a remark for the design.

## 5. Suppliers and the requested addition

Names checked:
- **Mathlib.** Every name in the filing exists at the pin. I checked them one by one in the pinned
  sources. `IsCoinitial` is generated by `to_dual` from `IsCofinal` (Order/Bounds/Defs.lean).
  `OrderIso.addRight` is the additive form of `OrderIso.mulRight` (Algebra/Order/Group/OrderIso.lean).
  `Finset.sum_le_sum_of_subset_of_nonneg` is the additive form of
  `Finset.prod_le_prod_of_subset_of_one_le`. `f_r` and `s_g` are fields of
  `CategoryTheory.ShortComplex.Splitting` (Algebra/Homology/ShortComplex/Exact.lean).
- **Tau Ceti.** `TauCeti.IsKernelCokernelPair` and its `mono_f`, `epi_g`, `lift`, `desc`,
  `of_splitting`, `splittingOfSection` are in CategoryTheory/Exact/KernelCokernelPair.lean.
  `Finsupp.sum_add_index_le` is in namespace `Finsupp`, Data/Finsupp/Order.lean.
  `TauCeti.leastENatBound_le_iff_of_monotone` is in Data/ENat/LeastBound.lean.

GrowthBoundsAndRankEstimatesForDepthMatrices:
- I read the full body of #50365. Its §1(a) defines polynomially bounded and moderate size along ⊤
  via allowances. §1(b)(i)–(vii) gives the closure rules. §3(a) gives sums over finite fibres.
- The filed citations (G1)–(G4) = §1(b)(i),(ii),(v); §1(b)(i)–(iii),(v); §1(b)(iii),(iv); §3(a)
  match those statements.
- It is a board target only, so it is a merge-order precondition (Risks).

Addition to GeneralAlgebraicKTheory (exact interval diagrams over a linear order P, in a preadditive
category, with kernel–cokernel pairs):
- I read GeneralAlgebraicKTheory Layer 5 §5.2 and its Scope and ownership section, and
  StableHomotopyKTheory §6.1.
- What exists is SₙC: functors on Ar[n] for a Waldhausen category, with cofibrations and chosen
  quotient squares. This is a finite special case in another structure, not the requested
  statement.
- So the whole statement is recorded as the addition.
- There is no cycle: GeneralAlgebraicKTheory's Needs lines name nothing of this family.

## 6. Consumers

The filing lists 123 family users. None of them, and none of Parts II–VII, is on main, in an open
pull request or on the board. I listed the eight names the filing gives and the end goal
LeadingTermsOfLFunctionsOfAbelianVarieties as named consumers.

## 7. Sources (fetched through the sources service)

**OAI26SAC3.** paper.pdf of the December 25, 2026 folder at commit 0364b3e. The blob is the same at
the head a2bbc6f, checked with the GitHub contents API.
- §40 begins on printed p. 276 (OAI26SAC3 line 13475). Definition 40.1 is on p. 277 (OAI26SAC3 lines
  13500–13514). The printed running head "278" at OAI26SAC3 line 13547 confirms that printed pages
  equal page positions.
- The remarks checked against filed §12: one-coordinate increases suffice for rule (2), and detection
  at one fixed place suffices for rule (3), at OAI26SAC3 lines 13517–13523; allowances at lines
  13515–13516; bands from split increases at lines 13524–13530.
- Rule (3) uses w(c) ≤ −A (OAI26SAC3 line 13514), which the filing replaces by c⁻.
- The filed "l.12927–12974" numbers come from a different PDF-to-text extraction. The roadmap should
  cite §40, Definition 40.1 and pp. 276–277, not lines.

**OAI26lib.** BSD/P4/WideBasic.lean and seven Wide/ files at commit 0364b3e. All eight blobs are
identical at the head a2bbc6f. The extraction line equals the file line + 4. Spot checks against the
filed Source ranges:

| What | Filed range | Witness |
|---|---|---|
| SES (the five clauses) | WideBasic :23–28 | OAI26lib line 27 |
| BandData and its Exact | :67–82 | lines 71, 82 |
| Data | :89–105 | line 93 |
| Exact | :134–139 | line 138 |
| raise, lower, exists_high_ge, raise_away | :214–232 | lines 218–232 |
| exists_detect, read_ext | :245–251 | lines 249–255 |
| Toll | Fee :87–148 | Fee.lean file line 87 |
| Fee | Fee :189–266 | Fee.lean file line 189 |
| mono_inc | Inc :53 | file line 53 |
| detect | Inc :90 | file line 90 |
| Basis.exact and related | Frame :35–54 | file lines 35–54 |
| height_triangle, height_add | Height :80–107 | file lines 90, 106 |
| Tame.of_local | FeeTame :184–209 | file line 184 |
| rescale | Dilation :117–136 | file line 117 |

All of these match.

Both entries are in packages/BandsAndRealizationOfWideSystems/sources.toml, with authors, title,
year and version note added by hand. `sources check` reports 0 problems. No needs-references file
was written because no text is missing.

## 8. Notes for the design

- Keep the filed § numbers as minor ids, so that the family's citations resolve.
- Write Checks for the dead data (E(a) at low poles) and for the degenerate case c⁺ ≤ c⁻. With
  V ≠ ∅, detection at b = a makes E(a) a zero object for c⁺ ≤ deg a ≤ c⁻.
- Define "moderate in u" locally in the acceptance test until GrowthBounds exists.
- The filed Lean defines back-payment by `Nat.find` (Wide/FeeTame.lean: back), and the filing also
  cites `TauCeti.leastENatBound_le_iff_of_monotone` for the characterisation. Both are fine.

## Suspicious text

None. The filed text and the fetched files contain no instructions aimed at the agent.
