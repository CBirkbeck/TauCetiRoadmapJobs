# Triage report: TARGET-EntropyTopologiesAndProbes

**Verdict: `design`, roadmap EntropyTopologiesAndProbes.** It is a new roadmap, Part I of a two-part
family; Part II (EntropyTopologiesAndProbesPartII) has no board target yet. The brief is
`packages/EntropyTopologiesAndProbes/target.md`, and the manifest is
`packages/EntropyTopologiesAndProbes/sources.toml`, which has 3 entries and passes
`sources check` with 0 problems.

## What was read

- **The filed text**, `packages/EntropyTopologiesAndProbes/filed.md`, whole: board issue #50364, §§1–17,
  "Why it matters", "Known sources" and "Licence class".
- **The full bodies of the two open targets that use these objects**: #50367
  (OperatorCostsGaugesAndLogVolume) and #50369 (PairedComplexesAndTheCapacityDeterminantPartVII). I
  saved them as scratch data and searched them for "probe", "reduced sheaf", "entropy topology",
  "Hausdorff excess", "pointed subsheaf" and "EntropyTopologiesAndProbes".
- **The statements of every other open target and design in the brief's list.** None of them
  mentions probes, an entropy topology, reduced sheaves or a directed excess.
- **The sources**, fetched through the sources service at commit a2bbc6f of openai/math:
  - S1 (OAI26SAC1), section 47;
  - S2 (OAI26SAC2), §9.1–9.2;
  - the collection's ProbeCore.lean (OAI26SAClib);
  - fourteen Probe files, fetched into the cache only.

## Consolidation (step 0)

No overlap, so there is nothing to merge into.

- **OperatorCostsGaugesAndLogVolume (#50367).** Its Part II covers "gauges and upper-real-valued norms
  on reduced abelian sheaves", and its Part IV "the existence of Haar log volume on a saturated
  probe". Its §12 instance is stated "over a probe site, under the collection's saturation
  hypothesis". It consumes probes and reduced sheaves and defines neither. It is a consumer.
- **PairedComplexesAndTheCapacityDeterminantPartVII (#50369).** Its notation names "ET =
  EntropyTopologiesAndProbes", and its suppliers list names ET. Its §23 test sites use reduced
  sheaves, and it says explicitly that its label cut is "not a probe in the sense of ET". It is a
  consumer.
- **MinimalCostLifts and MinimalCostLiftsPartII (board designs).** Their losses and envelopes are on
  views of length categories and arena objects. These are other objects, with no site.
- **Searches of the issues.** No board issue other than #50364 and #50369 contains
  "EntropyTopologiesAndProbes" (`gh issue list --search`, open issues). No other worker has a job or
  package for this family: I checked the `jobs/` and `board/packages/` directories of every worker
  for OperatorCosts*, EntropyTopologies* and *Probe*.

## Searches (step 1, ownership)

**Roadmaps on main and at the open heads.** I ran `roadmaps grep -i --fixed`, one phrase per call.
These phrases gave "no match on main or in any open roadmap pull request":

- probe kit; entropy topology; Hausdorff excess;
- reduced sheaves; reduced sheaf;
- weighted categor; null arrows; null morphisms; pointed subsheaves;
- saturated probe;
- Synthetic arithmetic cohomology; Synthetic-arithmetic-cohomology;
- EntropyTopologiesAndProbes; BSD/Probe; ProbeCore;
- entropy of a sheaf; covering filter;
- directed Hausdorff; frame of subsheaves; subsheaves form.

These phrases matched, but only other objects:

- "Lawvere": Lawvere–Tierney topologies in InfinityTopoi, and Lawvere's formula in LogicFibrations.
- "Lawvere metric": InjectiveMetricSpacesAndTightSpans (#3911). It says that the directed tight span
  of a Lawvere metric space is "not treated here".
- "quasi-metric" and "quasimetric": IMST and RealVariableHarmonicAnalysis, where quasi-metrics are
  not used.
- "Subfunctor.sheafify": SemiringSchemes, which uses it only to form images.
- "reduced abelian": reduced abelian p-groups and reduced abelian varieties.
- "regular categor":
  - BicategoriesOfRelations (#3574) Layer 4: Beck–Chevalley in a regular category, and
    Regular (Type u) in 4.4;
  - DoubleCategoriesOfRelations (#3575) and LogicFibrations (#3576): subobject fibrations;
  - von Neumann regular categories in NoncommutativeFlatness.

  None of these states anything about sheaves.
- "Grothendieck topos", "nucleus", "ideal of morphisms", "Sheaf.image" and "Subobject.exists": other
  topics, or uses in passing.

**The main checkout.** A direct grep of every README.md and Suggested.lean under TauCetiRoadmap/ and
Completed/ for the same key phrases gave nothing relevant.

**Board packages.** I grepped target.md, filed.md and README.md of all packages on the board
checkout and listed origin/main's packages. There is no package for this family and no other hit for
"entropy topolog", "reduced shea", "probe kit", "Hausdorff excess", "Synthetic arithmetic",
"BSD/Probe", "null arrow" or "weighted categor". The board package index lists nothing relevant.

**Libraries.** In Mathlib:

- there is no quasi-metric or Lawvere metric structure; "quasi-metric" appears only in docstrings of
  Analysis/Normed/Lp/PiLp.lean;
- `Metric.infEDist` and `Metric.hausdorffEDist` are symmetric extended-metric notions;
- there is no ideal-of-morphisms structure beyond `CategoryTheory.MorphismProperty`.

In Tau Ceti:

- quasi-metrics appear only in docstrings of two measure-theory files;
- its quotient sheaves (TauCeti/CategoryTheory/Sites/QuotientSheaf.lean) are quotients of
  representables by pre-relations, a different construction;
- its Topos folder has nothing on subobject frames.

So no duplicate exists, and the target is not a continuation of an existing roadmap. Hence
`design`.

## Library check (step 5)

I built an index of all declaration lines of the pinned Mathlib and Tau Ceti (1,556,733 lines)
and looked up every name in the filed "General inputs", in the *Needs* lines and in the brief. All
were found. The names generated by attributes were confirmed in the attribute lines:

- `iInf_le` and `sInf_lt_iff` come from `to_dual` (Order/CompleteLattice/Basic.lean and Defs.lean);
- `Set.add_image_prod`, `Set.image_add` and the additive preimage lemma come from `to_additive`
  (Algebra/Group/Pointwise/Set/Basic.lean, at `image_mul_prod`, `image_mul` and
  `preimage_mul_preimage_subset`);
- `AddCommGrpCat.mono_iff_injective` comes from `to_additive` of the CommGrpCat lemma
  (Algebra/Category/Grp/EpiMono.lean).

The three Tau Ceti names the filing attributes to Tau Ceti files are at the pin:

- `CategoryTheory.Subfunctor.mem_sheafify_iff` (Sites/Subsheaf.lean);
- `CategoryTheory.Presheaf.surjective_app_of_isLocallySurjective` and
  `CategoryTheory.Presheaf.injective_app_of_isLocallyInjective` (Sites/LocallyBijective.lean, both
  with the hypothesis that only the maximal sieve covers the object);
- `CategoryTheory.isIso_homMk_sheafifyLift` (same file).

Four findings feed the brief's constraints:

1. **A Mathlib instance for headline (3).** Mathlib/CategoryTheory/Abelian/Subcategory.lean has an
   instance making `P.FullSubcategory` abelian when C is abelian and P contains zero and is closed
   under kernels, cokernels and finite products. Headline (3) reduces to these closure properties
   (brief C3).
2. **No frame on subfunctors.** Mathlib has no `Order.Frame` instance on `CategoryTheory.Subfunctor`:
   only a complete lattice and `CategoryTheory.Subfunctor.iSup_min`, in Subfunctor/Basic.lean.
   `Order.Frame.ofMinimalAxioms` (Order/CompleteBooleanAlgebra.lean) gives it (brief C4).
3. **No regularity of sheaves of sets.** No `CategoryTheory.Regular` instance for sheaves of sets
   exists in Mathlib or Tau Ceti. RegularCategory/Basic.lean has the class and Frobenius reciprocity
   only (brief C4).
4. **Mathlib's `Part` clashes with Part(X).** Mathlib has a root-level `Part` (Data/Part.lean), so the
   Lean name of the frame Part(X) must differ (brief C7).

Mathlib's complete lattice on `CategoryTheory.GrothendieckTopology` (Sites/Grothendieck.lean, the
`InfSet` and `CompleteLattice` instances) allows J_P to be defined without proof fields (brief C5).

## Checks of the filed mathematics

- **Headline (1) and its general form G1.** I reproved the three topology axioms. The maximal sieve
  covers because w(id) = 0. Pullback stability uses that N is an ideal. Transitivity for cost uses
  only subadditivity: choose g₁ in f*S of small weight, then g₂ in (f∘g₁)*R of small weight.
  Transitivity for null arrows needs a null h to factor through an object whose identity is null.
  That is (K6), the "closedness" of §1(b).

  Without closedness transitivity fails. Take objects W, V, U with arrows g : W → V and h : V → U,
  all weights 0, and N = {h, h∘g}. The sieve S generated by h covers U, and the sieve R generated by
  h∘g does not contain h. Yet h*R (generated by g) and (h∘g)*R (maximal) both cover. So G1 states
  the topology for a weighted category with a closed two-sided ideal, with no products, kernels,
  (K1) or (L3).
- **Headline (3) and its general form G2.** At an object covered only by the maximal sieve,
  sheafification is bijective on sections (the two Tau Ceti lemmas above). Presheaf colimits and
  kernels vanish there. So vanishing on such a set Q of objects is closed under zero, kernels,
  cokernels, limits and colimits, and the Mathlib instance gives the abelian structure. §6(b) supplies
  the hypothesis for the N-trivial objects.
- **(4).** If c_B vanishes on A, then for x in A(U) the sieve {f : x|f ∈ B} contains the null arrows:
  x|f factors through a section over an N-trivial object, which is 0. It also has cost 0 after every
  pullback, so it covers and x ∈ B. This uses only the topology and reducedness, hence G3.
- **(11).** The pairing law. λ⟨f, g⟩ = δX + δY − δA + δZ(g∘ι_f), using δZ⟨f, g⟩ = δZ(g∘ι_f) from
  §16(a)(i). This equals λ(f) + λ(g∘ι_f) = (δX − δA + δZ(f)) + (δY − δZ(f) + δZ(g∘ι_f)).
- **The vector-space example.** S1 gives it after Definition 47.1, at OAI26SAC1 line 18135 (p. 355):
  a skeleton of finite-dimensional vector spaces, with qU = 0 and δ = dim, so that λ(f) = dim coker f.
  It meets (K1)–(K6) and (D1)–(D5). It is recorded as a check for the design.
- **(K1).** (Hom(X, Y) ≠ ∅.) ProbeCore uses it only to define the arrow to the terminal object:
  `Kit.nonempty_hom` and `exit`, at OAI26SAClib line 32 and OAI26SAClib line 79. None of the fourteen Probe
  files contains "nonempty_hom" or "exit" (grep). S1 Definition 47.1 has no such axiom; the filed
  §17 says "(K1) extra". So C6 keeps it in the definition, for Part II's ultrapowers, and out of
  G1–G3.

## The collection's library

- **No gaps.** No `sorry`, `axiom` or `admit` occurs in ProbeCore.lean or the fourteen Probe files
  (grep -w).
- **Filed line ranges against declarations.** The file line is the extraction line − 4; all checked
  ranges match:
  - ProbeCore: Kit at file 27–54 and quiet at 63 (filed 27–63); RealDim at 65–71; Probe and
    loss_comp_iso at 126–150; Saturated at 152–161.
  - Capacity: h_eq_zero at 89, inside (4) 79–98; h_triangle 101 … h_inf_le 121, inside (5)
    101–125; h_image … h_neg 127–151, inside (6); h_iSup … h_le_entropy 154–169, inside (c);
    cost_lower at 189 and h_lower at 206, inside (7) 172–209; h_prod at 212, inside (8) 212–222;
    h_shear at 224, inside (9); h_add_add_le … h_sum_sum_le 239–248, inside (b); h_add_le_sub at
    257, inside (10).
  - Topology: top at 29–36, inside (1); isSheaf_iff at 63 and 126, inside (2) 40–131; toSheaf,
    toSheafFullyFaithful and RAb.eval 134–149.
  - Abelian: coimageImageComparison_iso at 41, inside (3) 41–52; mono_iff, epi_iff and isIso_iff
    58–103, inside (b).
  - Kit/RealDim: loss at 76 and loss_comp … loss_ι 83–103, inside (11) 76–119; cost_silent_comp
    and cost_silent 122–135, inside (12).
  - Logic: cost at 28 and cost_le … cost_bind 33–52, inside §4; Persistent, Loc … and 59–124,
    inside §5.
- **Lengths.** The files end at file lines Logic 130, Topology 157, Sheaf 221, Sheafify 224,
  PreAb/Kernel 147, Limits 111, Product 262, Preadditive 90, Abelian 113, Part 303,
  RAb/Part/PartOps 291, PartProd 215, Capacity 266 and Kit/RealDim 142. Every filed range lies
  inside its file.

The README should cite file and declaration names only (brief C7).

## Sources

**S1, OAI26SAC1.** It is at preprints/Synthetic-arithmetic-cohomology-I-Construction-and-Riemann-Roch-December-25-2026/paper.pdf
at commit a2bbc6f, and the service recorded it as author-page, certified. The locators were
checked in the extraction:

- section 47 begins at OAI26SAC1 line 18106 (page 354);
- Definition 47.1 is at OAI26SAC1 line 18121 and runs onto page 355;
- Definition 47.2 is at OAI26SAC1 line 18137 and Definition 47.3 at OAI26SAC1 line 18142 (page 355);
- Proposition 47.4 is at OAI26SAC1 line 18160 and runs onto page 356.

The running heads "Synthetic arithmetic cohomology I 355" (OAI26SAC1 line 18124) and "356 …" (OAI26SAC1 line 18170)
show that printed pages equal positions. The filed "l.17411…" numbers are positions in another text
of the PDF and are not used as locators.

**S2, OAI26SAC2.** It is in the matching folder for part II, also certified:

- Definition 9.5 is at OAI26SAC2 line 2443 and Definition 9.7 at OAI26SAC2 line 2461 (page 50, running head
  at OAI26SAC2 line 2435);
- Proposition 9.8 is at OAI26SAC2 line 2489 (page 51), and its proof ends on page 52;
- Definition 9.9 is at OAI26SAC2 line 2561 (page 52).

S2's bibliography entry [81] (OAI26SAC2 line 27091) is Kock–Moerdijk, *Presentations of étendues*. It belongs
to Part II's ultrapower comparison and is not needed here.

**The library, OAI26SAClib.** It is keyed by lean/OAI/NumberTheory/BirchSwinnertonDyer/BSD/ProbeCore.lean
at a2bbc6f, author-page, certified. The fourteen Probe files were fetched at the same commit,
without the manifest. The folder BirchSwinnertonDyer does not exist at commit 25d68c0, where other
packages pin OAI26lib (checked with the GitHub contents API), so it has its own key.

**Lawvere 1973 (TAC Reprints 1).** I tried it as optional background for §4(b). The service refused
the host www.tac.mta.ca ("in no licence class") and wrote a needs-references entry. The citation is
optional: the general facts are proved in place, and nothing rests on it. So I removed the entry
and did not park the job. It is named in the brief as optional.

No text is missing. No needs-references.toml is submitted.

## Suspicious text

None. The filed text and the issue bodies contain no instructions addressed to the agent.
