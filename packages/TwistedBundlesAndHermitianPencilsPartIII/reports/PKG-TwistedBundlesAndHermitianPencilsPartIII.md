# Package report: PKG-TwistedBundlesAndHermitianPencilsPartIII

Files written: `packages/TwistedBundlesAndHermitianPencilsPartIII/README.md`,
`packages/TwistedBundlesAndHermitianPencilsPartIII/Suggested.lean`,
`packages/TwistedBundlesAndHermitianPencilsPartIII/metadata.toml` (`topic = "math.AG"`,
`core = true`), `packages/TwistedBundlesAndHermitianPencilsPartIII/sources.toml` (updated),
`packages/TwistedBundlesAndHermitianPencilsPartIII/additions.json` and three units under
`packages/TwistedBundlesAndHermitianPencilsPartIII/additions/`. `design/plan.json` is unchanged.

The README carries every target, Check and worked example of the accepted design (30 sections in
three layers, 17.1–25.1), in the house shape: overview, Conventions, Layers 1–3 with Examples and
Dependencies, Downstream consumers, Scope and ownership, Exact supplier contracts, References.

**This run: repair of the section check.** I started from the earlier run's deliverables. Of all the
worker's checks, they failed only the section check, which refused 18 citations of
TwistedBundlesAndHermitianPencilsPartII on the *Needs:* lines of 20.5, 21.1, 21.3, 21.4, 22.3,
23.1, 23.2 and 25.1, each with "no roadmap has that name". Part II is earlier in the merge order
(ORDER.txt line 308; this roadmap is line 309). It is neither on content main nor in an open roadmap
pull request: its package is on the board branch `PKG-TwistedBundlesAndHermitianPencilsPartII`, and
the board-packages index this brief gives is empty. The section check reads a roadmap that is not on
main only from the head of an open pull request that adds it, so no signed citation of Part II can
resolve before that pull request exists.

The repair uses the board's form for a supplier that exists only as a board package: on every
*Needs:* line and in every Dependencies paragraph, each Part II section is written as the roadmap's
full name followed by the bare id, with no section sign. For example
`TwistedBundlesAndHermitianPencilsPartII 1.2; TwistedBundlesAndHermitianPencilsPartII 3.1` replaces
`TwistedBundlesAndHermitianPencilsPartII §§1.2 and 3.1`. Citations in prose (Conventions, routes,
Scope and ownership, Exact supplier contracts) keep `§`. DimensionModulesAndDefinableSubspaces and
ContinuousRankLatticesAndFiltrationsPartIV were repaired the same way, and the port puts the signs
back once the supplier is readable. Edits:

- *Needs:* lines of 20.5, 21.1, 21.3, 21.4, 22.3, 23.1, 23.2 and 25.1;
- the Dependencies paragraphs of Layers 2 and 3 (sentences on 20.5, 21.1, 21.3, 22.3, 23.1, 23.2
  and 25.1), re-wrapped;
- one Summary bullet (Depth) re-wrapped, with its text unchanged.

No statement, hypothesis, id, Check or citation target changed. `Suggested.lean`, `metadata.toml`,
`sources.toml`, `additions.json` and the three units are as the earlier run left them.

Why the edges survive (checked mechanically, not assumed):

- The content reader (`citereader`, run with the worker's Python) was given a set of known names that
  includes Part II, which is how it will read the README once Part II is on main or in an open pull
  request. It reads the same 34 Part II citations in the statements of dependency before and after
  the edit, with the same ids: 1.1 ×2, 1.2 ×9, 2.2 ×2, 2.3 ×2, 3.1 ×15, 3.2 ×2, 4.3 ×2. None is
  dropped. A bare id is dropped only when this roadmap has a section of that number, and this
  roadmap's ids are 17.1–25.1.
- `signs` reports 0 problems both with the host's default names and with `--names` set to the merge
  order (which contains Part II).
- The dependency check gives `73 roadmaps, 270 edges, 0 problem(s)`, the same before and after.
- The section check gives 0 findings (output below).

Part II's ids hold at its package. I read
`packages/TwistedBundlesAndHermitianPencilsPartII/README.md` on the board branch
`PKG-TwistedBundlesAndHermitianPencilsPartII` (commit ae8ddf8ba). Its headings are §§1.1, 1.2, 2.1–2.3,
3.1, 3.2 and 4.1–4.3. Every clause this roadmap cites says what is used here:

- §1.2(a): the flag of a cover over every base, lying over π∘p in degree d;
- §2.2(d): positioning;
- §2.3: the projected sheet;
- §3.1(a): a gauge as a pair (L_g, t_g), with the monoid on isomorphism classes;
- §3.1(c)–(e)(i)–(iii): families, attachment and containment, the panel flag, and base change over
  the good locus;
- §3.2(d): the pencil;
- §4.3(b), (d), (e): the lattice and the endpoint specification.

## Headline theorems

| headline | README | Suggested.lean |
|---|---|---|
| Descent of curve-zero classes along a finite map of pairs | 18.2 (filed form 18.1) | not statable: needs the pullback of relative classes along a map of pairs, `H^i(Q, ∂Q; ℤ/n) → H^i(P, ∂P; ℤ/n)`, i.e. the base change of étale extension by zero along a morphism of schemes, absent at the pins |
| Extension of the classes of a marked fibre over a cover of a curve | 19.2 (filed form 19.1) | not statable: the same pullback, along the inclusion of a fibre |
| Depth statement | 22.4 | not statable: echoes (22.1) need restriction maps of étale cohomology with supports along a closed immersion; Tau Ceti's `CategoryTheory.Sheaf.relativeH'` gives supported cohomology on one site only |
| Travel statement | 23.4 (filed form 23.3) | not statable: flags, split flags and panels (RankGapsOnThickCrosses §§1.1–1.2) are not at the pins, nor is the pullback of relative classes |
| Geometric deformation statement | 25.1 | not statable: panels, deformation data, the Kummer class c₁ (for the lattice clause; TwistedBundlesAndHermitianPencils Conventions (vi) records its absence), and the pullback of relative classes |

`Suggested.lean` therefore states no theorem and no definition: `module`, two imports (Mathlib's
small étale site and Tau Ceti's relative sheaf cohomology, the carriers its docstring discusses),
a module docstring naming each headline and what it lacks, and the empty namespace. The existence
of dilatations (21.2), which the design's Conventions (vii) had proposed for the file, is not
stated: it is the SchemeAndStackFoundations §5.14 statement applied, not a headline of this roadmap
(review note C03). SchemeAndStackFoundations' `Suggested.lean` carries only its headlines, not
per-section signatures, so the §5.14 unit has no `.lean` file; the same holds for
EtaleCohomologyFoundations and AdicEtaleGeometry.

`#check` pass: there is no declaration in `Suggested.lean`, so there is nothing to compare.

## Elaboration

Command: `lake env lean <absolute path>/Suggested.lean`, run from the content checkout in this run
on the final file. Output: none; exit status 0. `sorry` warnings: 0. Other messages: none. Both
imported modules (Mathlib's small étale site and Tau Ceti's relative sheaf cohomology) had their
object files, so nothing was built. The file declares nothing, so the `#check @name` comparison has
nothing to compare. I checked again at the pin that the reason the docstring gives for 18.1–18.2 and
19.1–19.2 still holds. Tau Ceti has extension by zero (`smallEtaleExtensionByZero`, with its
adjunction, its stalks and `j^* j_! ≅ 𝟭`) and the pullback of cohomology (`Sheaf.H.pullback`).
It has no isomorphism `f⁻¹ j_! ≅ j'_! f'⁻¹` (a grep of the pinned Tau Ceti for extension by zero
combined with a base-change pullback finds only the vanishing lemma
`isZero_smallEtalePullback_smallEtaleExtensionByZero_obj`). So the pullback of relative classes
along a map of pairs is still missing.

## Supplier additions

All three `gaps` entries of the plan are realised as units, one record each in `additions.json`.
The worker's own check (`additions.package_problems` against content main) returns `[]`: each unit
applies at the end of its layer with the id it carries, and the README cites each id.

| slug | supplier, layer | id | title |
|---|---|---|---|
| proper-excision | EtaleCohomologyFoundations, Layer EC.4 | F.2.8 | Proper excision |
| dilatations-of-a-section | SchemeAndStackFoundations, Layer 5 | 5.14 | Dilatations of a section by a section of a line bundle on the base |
| uniform-approximation-over-a-base | AdicEtaleGeometry, Layer A1 | A1.17 | uniform approximation over a base |

Ids: Layer EC.4 ends at `### F.2.3`; F.2.4–F.2.7 are headings of Layer EC.5, and no heading or
citation uses F.2.8, so the next free id is F.2.8. SchemeAndStackFoundations Layer 5 ends at
`### 5.13`; "5.14" occurs only inside Stacks numbers (65.14.1). AdicEtaleGeometry Layer A1 ends at
`### A1.16`; its ids A1.0.x and A1.x do not form flat groups for the worker (not all match `X.g.n`),
so the unit goes at the end of the layer, before its `### Examples`.

What changed in the units against the plan's texts:

- **F.2.8.** Written in the layer's form (heading, bold label, statement with route, inline
  *Needs:*, Checks). The Needs line is §§0.7, F.0.4 and F.2.1 (the plan said §§F.0.4 and F.2.1;
  §0.7 supplies the derived functors of the square). The plan's "Compare … PrismaticCohomology §2.0
  and ArcTopologyAndDescent §1.4" is left out of the unit, since both roadmaps stand above
  EtaleCohomologyFoundations; the comparison is in this README's Scope instead. A Check for Z = ∅
  (topological invariance) was added, and the nodal-cubic Check is now over an algebraically closed
  field (H¹ of the node vanishes only over a separably closed field).
- **5.14.** Clause (e) (flatness) is proved by a route that needs no noetherian or
  finite-presentation hypothesis: locally the dilatation is `O[x/δ] = colim_n I^n` for the regular
  pair `I = (δ, x)`, each `I^n` is flat over the base by quasi-regularity (Tau Ceti
  `RingTheory.Sequence.IsWeaklyRegular.associatedGradedEquiv`) and the Tor-dimension of `O/I` over
  `A`, and a filtered colimit of flat modules is flat. The plan's route ended with "the local
  criterion of flatness", which no section earlier than SchemeAndStackFoundations, no Mathlib
  declaration and no Tau Ceti declaration provides (searched); AdicSpacesPartIII §R2.1 has it but
  stands above SchemeAndStackFoundations. So the clause drops "T locally noetherian" and "s locally
  of finite presentation" (MRR20 Proposition 2.16(3) needs one of them; the comparison sentence says
  so), and states that separatedness and the finiteness properties pass from s to b. The local form
  and the exceptional fibre now cite Tau Ceti `Ideal.adjoinRootEquivAffineBlowup` and
  `Ideal.affineBlowupQuotEquivPolynomial`. Clause (d) claims y regular only where x is a
  nonzerodivisor on O as well (a regular pair δ, x does not make x a nonzerodivisor on O without a
  separation hypothesis).
- **A1.17.** Route (a) now says why `V(H + J)` is the non-smooth locus for a finitely presented
  algebra over any ring: the split injectivity of the conormal map (Mathlib
  `Algebra.FormallySmooth.iff_split_injection`, `Algebra.smoothLocus`), with Elkik §0.2 (p. 555,
  noetherian base) as the source, a locator AdicEtaleGeometry's references already give. I opened
  Elkik §0.2 (it states that the image of Σ K(α)Δ(α) in B has support the singular locus, for A
  noetherian). Route (b) spells out the unit argument (`p^h = η + pⁿv`). The Needs line is A1.0.4
  and the Mathlib declarations; the plan's "SchemeAndStackFoundations §0.14" is not needed (the
  henselian pair enters only through A1.0.4). A degenerate Check (p = 1) was added.

**Two adders of one id.** Open revision #6898 (DonaldsonThomasTheoryDictionary's Segre classes of
cones) adds a SchemeAndStackFoundations §5.14 at its head, and the board package
DonaldsonThomasTheoryDictionary records the same id: the second to merge renumbers its addition and
its citations. The overlap tool lists SchemeAndStackFoundations §5.14 under "ids only an open
revision defines"; here the id is defined by this package's own unit on main, so it is no
dependency on #6898.

## Review notes applied (REV-DESIGN~2)

- **C01 — applied differently.** Exact ids now stand in the Dependencies paragraphs of Layers 1 and
  2, in the routes, Conventions (iv), Scope and the contracts. On the six *Needs:* lines (17.4,
  18.2, 21.1, 21.2, 22.4 twice) the layer form stays ("EtaleCohomologyFoundations Layer EC.4 (its
  section on proper excision)", "SchemeAndStackFoundations Layer 5 (its section on dilatations)",
  "AdicEtaleGeometry Layer A1 (its section on uniform approximation over a base)"). Reason: the
  package-stage section check writes the README into a clone of content main and applies no
  supplier unit (`sections.check_overlay`). With the exact ids on those lines it reported six
  blocking lines, for example
  `UNRESOLVED: README.md:282: EtaleCohomologyFoundations §F.2.8: not in the README` (also lines 401,
  670, 699, 910, 911). The layer form resolves; the port, which applies the units first, can turn
  them into ids.
- **C02 — applied.** In 21.4's route the dilated section is y′ throughout, and "over U_z" is
  defined: the open where z = y + w generates H, as RankGapsOnThickCrosses §1.1 has the marks;
  21.4's Needs and the Layer 2 Dependencies now include RankGapsOnThickCrosses §1.1.
- **C03 — applied.** Conventions (vii) now says that no headline is statable at the pins and why;
  Suggested.lean states none (above).
- **N01 — recorded** (two adders of §5.14, above).
- **Question on ArcTopologyAndDescent.** Answered in Scope and ownership: the isomorphism case of
  proper excision, for finitely presented abstract blow-up squares of qcqs schemes, is also reached
  through h-descent (ArcTopologyAndDescent §§1.3–1.4); §F.2.8 differs in allowing universal
  homeomorphisms off the closed set, no finite presentation, and a direct stalkwise proof. I read
  §§1.3–1.4 on main: they state the h-topology and the abstract-blowup criterion for presheaves on
  finitely presented S-schemes, not the long exact sequence for étale cohomology.

Other edits against the design (none changes a statement of this roadmap):

- The Summary names five neighbouring roadmaps instead of ten, and its Depth headline now carries
  the hypotheses of 22.3 exactly (a bound N₀, f affine, b flat and locally of finite type).
- Process wording removed: "Cited at the section ids of its triage, which its design is to keep.
  This roadmap is accepted after that design fixes them" (Part II contract) and "nothing was built
  for this design" (Provenance).
- A library identifier outside a Locator line (`exclusion_of_boundedExponent`, in Scope) became the
  file citation.
- Statuses "T1 given the cited sections and the addition" read "T1 given the cited sections
  (EtaleCohomologyFoundations §F.2.8 among them)" in 18.1 and "T1 given the cited sections" where
  the addition is cited on the Needs line.
- Contracts: the full texts of the three units are replaced by what this roadmap uses of each, and
  bullets for Tau Ceti `CategoryTheory.Sheaf.relativeH'`, EtaleCohomologyFoundations §F.7,
  SchemeAndStackFoundations §5.5, RankGapsOnThickCrosses §1.4 and PerfectoidQuotientsPartII §Q7.5
  (each named in the text) were added. Elkik is in the References for the §A1.17 contract.
- Conventions (iii), following Part II's accepted §3.1(a), now defines a gauge as a pair (Λ, t) of
  a line bundle and a section, not as a pair up to isomorphism. Isomorphism classes form the monoid,
  and an equality of gauges on an open (the filed "δ = (r^*g)^N on some open", 22.3) is read as an
  isomorphism of pairs over that open. The filed wording of 22.3 and the uses in 21.4, 22.4 and 23.4
  are unchanged. Every one of those uses either names a section of Δ (21.4's marks, 23.4's
  δ = r^*σ_g^N·σ_m^(−μ)) or trivialises Δ locally (22.4's δ = a·q^N). Each needs the pair. A class
  alone fixes the section only up to a unit, so the marks of a hull would not be determined.

## What the README could not support

- Nothing blocks. The 18 section-check lines on TwistedBundlesAndHermitianPencilsPartII are resolved
  by the bare form described at the top of this report. The Part II supplier is real, and its edges
  are kept for the content reader. The only thing deferred is the section sign on those citations,
  which returns once Part II's content pull request exists.
- No notion was moved down from a later roadmap.
- Ownership against open work was checked: the 75 open roadmap pull requests the brief lists,
  through `roadmaps grep` and `roadmaps show`, plus the board packages of the family on their
  branches.

## Duplication sweep

No definition or theorem was removed: none is stated elsewhere. Searched by object in main and the
427 open roadmap pull requests (`roadmaps grep`), the board packages and the pins:

- marked covers with extension of relative classes, dilated families, evaluations at jets, hulls,
  echoes, docks, routes, deformation data, the geometric deformation statement: no other owner
  ("marked cover" hits are Hurwitz-space covers in InverseGaloisAndArithmeticFundamentalGroups,
  BelyiMaps and EnriquesSurfaces, a different object; "deformation data" hits are Galois
  deformation problems);
- dilatations: only quasiconformal dilatations (QuasiregularMaps) and a Check example of a group
  scheme dilatation in FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII; no general statement. The
  affine blow-up algebra is Tau Ceti's `Ideal.affineBlowup`, and its regular-pair form is
  PerfectoidQuotientsPartII §Q7.5, cited;
- proper excision: CrystallineCohomologyPartII §1.4 (Witt-vector cohomology), ArcTopologyAndDescent
  §§1.3–1.4 and the cdh/KH statements of MotivesAndAlgebraicCycles(PartII) and
  GeneralAlgebraicKTheoryPartII concern other theories or the h-criterion; none states the étale
  long exact sequence for a universal homeomorphism off a closed set;
- uniform approximation (a power p^h in H + J): no hit; AdicEtaleGeometry §A1.0.4 owns the Elkik
  ideal and approximation, cited;
- pins: Tau Ceti has extension by zero, relative cohomology of a site morphism, Zariski cohomology
  with supports of O-modules (`TauCeti/AlgebraicGeometry/Cohomology/Support.lean`), total spaces,
  regular-pair blow-up algebras and quasi-regularity, all cited where used; it has no dilatation,
  echo or proper excision.

Ownership against open work was checked with the tools above (427 open pull requests at their
heads, and the board packages); no declaration of `Suggested.lean` exists to collide with a name.

## Adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conv. (i) sign of c₁^ζ | n = 2, 3 | −1 ≡ 1 in ℤ/2; −1 ≡ 2 ≠ 1 in ℤ/3 | separates signs from n ≥ 3, as stated | none |
| Conv. (i) change of ζ | n = 5, u = 2 | 2⁻¹ = 3 in ℤ/5; c₁^(ζ∘2) = 3·c₁^ζ against 2·c₁^ζ | conventions distinguished | none |
| Conv. (iii) gauge as a pair | (O, 1) and (O, u) on Spec k[t, t⁻¹], u = t | both good everywhere; isomorphic by multiplication by t⁻¹, so one class; as pairs the hull marks f^*m·h differ by t | classes do not fix the marks, pairs do; equality on an open read as isomorphism | Conventions (iii) edited |
| 17.1 | identity cover; U = ∅ | degree 1, W = U ∪ {φ}; {m} open in an irreducible curve: impossible | Checks hold | none |
| 17.2 | n = 1; Z = X; constant family | all groups 0; H²(X_W, X_W) = 0; projection splits restriction | Checks hold | none |
| 17.3 | ℙ² with a line, a conic, ∅ | 𝔸² affine; ℙ² ∖ conic affine; ℙ² proper of dim 2, not affine | Checks hold | none |
| 17.4 (b), (c) | nodal cubic Y, n invertible | E = 2 points, H¹(E) = 0; H¹(Y) = ℤ/n → H¹(ℙ¹) = 0 onto; H²(Y) = ℤ/n → 0 ⊕ ℤ/n injective | true | none |
| 17.4 negative | Y = Spec k, X elliptic, n = 1, 2 | 0 → 0 onto; 0 → (ℤ/2)² not onto | needs n > 1 (present) | none |
| 17.5 | ℙ², line class, char ≠ 2; nodal cubic in degree 1 | h restricts to the generator of H²(ℙ¹; ℤ/2); loop class ℤ/n pulls back to 0 on ℙ¹ | as stated | none |
| 17.6 | 𝔾_m, double cover t ↦ t², m = 1 | stalk (ℤ/2)², global sections ℤ/2, germs the diagonal | hypothesis needed | none |
| 18.2 | ℙ² with a smooth conic, n = 2; f = id; n = 1 | H¹(conic) = 0, H²(ℙ²) → H²(conic) is ×2 = 0, H²(P, ∂P) = ℤ/2 with π(v) = h not curve-zero | curve-zero subgroup 0, holds | none |
| 18.2 gluing | (0, π(v)) in H²(Z) ⊕ H²(P) | its image in H²(f⁻¹Z) is ±π(v)|_(f⁻¹Z) = 0 by 17.5 | w exists | none |
| 19.2 (1) | X_σ = ℙ², Z_σ a line | H^i_c(𝔸²; ℤ/n) = 0 for i < 4, so H^i(ℙ², line) = 0 for i < 2 | true | none |
| 19.2 (6) | E₂ page, R⁰, R¹ supported at m | E₂^(a,b) = 0 for a > 0, b < 2; d₂ : E^(0,2) → E^(2,1) = 0, d₃ → E^(3,0) = 0 | edge map onto | none |
| 19.2 negative | Legendre family, n = p > 2 | H¹(E_λ; ℤ/p) = ℤ/p (ordinary), 0 (supersingular) | not locally constant | none |
| 20.1 | product path, j = 0, 1, 2; τ = σ² | k[τ]/(1) = 0, k[τ]/(τ) = k; with σ²: length 2 at j = 1 | Checks hold | none |
| 20.2 | Δ = O, δ = 1; Δ = O(−1) on ℙ¹ | degrees 0 and −1; Γ(O(−1)) = 0 | as stated | none |
| 20.3 | δ(c) = 0 | ι_1^*π^*δ = δ(c) = 0 ≠ 1 | no evaluation | none |
| 20.4 | deg Δ = 1, κ = 0 | 1 ≤ 0·e false for every e ≥ 1 | no travel | none |
| 20.5 | corner section σ, d = 2 | σ^*m_(b,j) = t_g if j = i, 0 else; read through t_g: δ_(ij) | split-flag values | none |
| 21.1 | x = v, δ = t^N; x = 0, δ = t | k[t, v, u]/(t^N u − v) ≅ k[t, u]; k[t, u]/(tu) with u t-torsion | universal ≠ blow-up of (t) | none |
| 21.2 | basic example; x = 0 | Y ≅ 𝔸², y = u regular; k[t, u]/(tu) not flat | needs x regular | route rewritten on §5.14 (a), (c)–(e) |
| 21.2 hypotheses | r flat, T locally noetherian | the route uses r affine (for f affine) only; §5.14(e) needs no noetherian hypothesis | both unused, kept as filed | none (Doubts) |
| 21.4 | r = id, ink = 1, δ = 1 | h = 1, marks f^*m·1, Δ = O of degree 0 | hull = M.X | notation y′, U_z (C02) |
| 22.1 | 𝔸¹ ⊃ {0}, n invertible; {0, 1}, n = 2; n = p | ℤ/n → ℤ/n; ℤ/2 → (ℤ/2)² diagonal; [t] ≠ 0 in H¹(𝔸¹; ℤ/p) since deg(f^p − f) = p·deg f ≠ 1 | Checks hold | none |
| 22.2 | S = Y; S = ∅ | Y′ = ∅ gives H^q(Y, E) = 0 iff H^q(Y) ≅ H^q(E); u = id | consistent | none |
| 22.3 | good(g) = B | bad(δ) inside an open where δ = (r^*g)^N is a unit: bad(δ) = ∅ | depth automatic | none |
| 22.4 Check | 𝔸²_(t,u) along t = 0; origin of 𝔸¹ | H^1_(t=0) = coker(ℤ/n → ℤ/n) = 0, H^2 = H¹(𝔾_m) = ℤ/n(−1), H^(≥3) = 0; same for H^q_0(𝔸¹) | values agree | none |
| 22.4 (2) | r constant into bad(g) / good(g) | δ = 0 near bad(δ) contradicts good(δ) ≠ ∅ on integral C; δ good near bad(δ) gives bad(δ) = ∅ | r nonconstant | none |
| 22.4 (4) | 0 → O/q → O/q^(m+1) → O/q^m → 0 on Z and W | q regular on both; iso for m = 1; five lemma for every m | local criterion applies (noetherian rings: A″ of finite type over O(W′)) | none |
| 23.1 Check | z² = xy − b·w², char ≠ 2 | gradient (−y, −x, 2bw, 2z) vanishes at (0:0:1:0) for b = 0 only | fairness not automatic | none |
| 23.4 (6) | ord_m r^*σ_g^N = μ ≥ 1 | good(δ) = r⁻¹U ∪ {m} = W; deg Δ = eκ − μ ≤ κe − 1 | as stated | none |
| 23.4 Check | V = B, ink = 1, r = id, F = {a} | g = O(a), μ = N, Δ = O, δ = 1, κ = N, 0 ≤ N | holds | none |
| 24.1 Check | H_x on D_S | ample on a projective curve, positive degree, not trivial | excluded | none |
| 24.2 Check | n = 5, u = 2; n = 1, r = 0 | r′ = 3r prime to 5; gcd(0, n) = n = 1 only for n = 1 | as stated | none |
| 25.1 | p = 2, e = 1; ℓ = 3, t = 0 | d = 3 ≥ 2; at ℓ⁰ = 1 all groups 0 but a datum and a travel are still required | as stated | none |
| Summary headlines | each against 18.2, 19.2, 22.3–22.4, 25.1 | Depth lacked "N₀" and "locally of finite type"; the rest match | made equal | Summary edited |
| F.2.8 | nodal cubic over k̄, K = ℤ/n | coker((a, b) ↦ (a − b, a − b)) on (ℤ/n)² is ℤ/n = H¹(Y) | Check holds | "over an algebraically closed field" added |
| F.2.8 | Z = ∅ | E = ∅; cartesian iff K ≅ Rg_*g^*K, topological invariance | consistent | Check added |
| F.2.8 negative | X = 𝔸¹, X′ = Z = {0}, n = 2 and n = 1 | stalk at 1: K = ℤ/2 against i_*K = 0; for n = 1 both 0 | needs n > 1, present | none |
| F.2.8 stalk route | x̄ ∈ Z; x̄ ∉ Z | (Rg_*g^*K)_x̄ = RΓ(g⁻¹x̄) = (Rg_E*…)_x̄; for x̄ ∉ Z, g⁻¹x̄ → x̄ universal homeomorphism, so RΓ = K_x̄ | square cartesian | none |
| 5.14 (a)–(c) | S = T = 𝔸¹, x = v, δ = t^N | Y = Spec k[t, u], {u = 0} = Spec k[t] = D ×_S T, iso over t ≠ 0 | as stated | none |
| 5.14 (d) | δ, x a regular pair | O[u]/(δu − x) ≅ O[x/δ]; mod δ: (O/(δ, x))[u]; y = x/δ regular when x is regular on O | as stated | y-regularity hypothesis made explicit |
| 5.14 (e) | B = colim I^n; Tor over A | I^n/I^(n+1) ≅ (O/I)^(n+1); Tor_2^A(O/I, −) = 0 via 0 → A → A → A/δ → 0 | I^n flat for all n, so B flat | route replaces the local criterion; hypotheses reduced |
| 5.14 negative | x = 0, δ = t | k[t, u]/(tu): u ≠ 0 and t·u = 0 | not flat; x not regular | none |
| A1.17 (a) | ℤ[X]/(X² − 7), p = 14 | H = (2X); 14 = X·2X − 2(X² − 7); 1 ∉ H + J (mod 2 it is ((X + 1)²)) | h = 1 exactly | none |
| A1.17 negative | same, p = 2 | H + J ⊆ (7, X), ℤ[X]/(7, X) = 𝔽_7, 2^h ≠ 0 | no h | none |
| A1.17 (b) unit step | p^h = η + pⁿv, n > h | η = p^h(1 − p^(n−h)v), 1 − p^(n−h)v a unit as pV ⊆ Jac(V) | p^h ∈ H(a) | none |
| A1.17 degenerate | p = 1 | H + J = (1), h = 0; (V, V) henselian forces V = 0 | (b) empty | Check added |
| Needs and Dependencies of 20.5, 21.1, 21.3, 21.4, 22.3, 23.1, 23.2, 25.1 (citation form of Part II) | content reader with Part II unknown, then with Part II known | unknown: 18 UNRESOLVED before, 0 after; known: 34 Part II citations both before and after (1.1 ×2, 1.2 ×9, 2.2 ×2, 2.3 ×2, 3.1 ×15, 3.2 ×2, 4.3 ×2); depcheck 270 = 270 edges | no edge lost, no id read as this roadmap's own (its ids are 17.1–25.1) | bare form |

## Dependency check

    depcheck: 73 roadmaps, 270 edges, 0 problem(s)

There is no UPWARD, CYCLE or moved line. The README before this run's edit gives the same output
(270 edges). TwistedBundlesAndHermitianPencilsPartII is in the merge order at line 308, directly
above this roadmap at line 309.

## Section check

Run on the final README against content main facbd496:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: TwistedBundlesAndHermitianPencils (#7673 at 825b153); RankGapsOnThickCrosses (#7685 at 2ce376f)
    sections: 0 finding(s) against facbd496d8ba (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Before the edit, the same command printed 18 UNRESOLVED lines, all of the form
`TwistedBundlesAndHermitianPencilsPartII §<id>: no roadmap has that name`, on the *Needs:* lines of
20.5, 21.1, 21.3, 21.4, 22.3, 23.1, 23.2 and 25.1. They are repaired as the top of this report says.

Other checks re-run on the final files:

- `signs`: 0 problems, both with the default names and with `--names` set to the merge order.
- `sources check`: 0 problems.
- The worker's text scan (`gates.scan_folder`, with the configured dropped names and the merge
  order): no nonzero count.
- `additions.package_problems` against content main facbd496: `[]`. The three units still apply at
  the ends of their layers under F.2.8, 5.14 and A1.17, and the README cites each id.
- The sources-manifest check (`manifest_problems`): `[]`.
- Dropped names: no mention in the README, `Suggested.lean` or the units.

`roadmaps overlaps` is unchanged. No open pull request changes this roadmap or drops an id it cites.
SchemeAndStackFoundations §5.14 is added both by #6898 (DonaldsonThomasTheoryDictionary) and by
this package, so the second to merge renumbers its addition and its citations. The pins have not
moved (`lake-manifest.json` unchanged).

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 17.2, 18.1–18.2, 19.2, 22.2, 24.2 | TwistedBundlesAndHermitianPencils §§1.1, 4.3, 4.4 | yes, #7673 head | yes | Kummer class; pairs and their sequence; curve-zero (k algebraically closed; 24.2 reads it over k) |
| 17.4, 18.2 | EtaleCohomologyFoundations Layer EC.4 (§F.2.8) | layer on main; unit in this package | the unit states it | Needs line in layer form (C01) |
| 17.4, 19.2 | EtaleCohomologyFoundations §F.3 | yes, main | yes | finiteness, Artin vanishing |
| 17.5 | EtaleCohomologyFoundations §F.0.4 | yes, main | yes | topological invariance |
| 17.5, 19.2 | SchemeAndStackFoundations §4.13 | yes, main | yes | normalisation of an integral curve |
| 19.2 | EtaleCohomologyFoundations §§0.7, F.0.2, F.2.1, F.2.3 | yes, main | yes | |
| 19.2 | EtaleDualityAndPerverseSheaves §4.1 | yes, main | yes | support estimates and weak Lefschetz |
| 19.2 | SchemeAndStackFoundations §§2.2, 2.11 | yes, main | yes | Leray; finite pushforward |
| 19.2, 22.2, 22.4 | RankGapsOnThickCrosses Conventions (iii) | yes, #7685 head | yes | (EB) |
| 20.x, 21.3–21.4, 23.x, 24.1, 25.1 | RankGapsOnThickCrosses §§1.1, 1.2 | yes, #7685 head | yes | flags, marks over U_z, panels |
| 20.2, 21.3–21.4, 23.4 | AlgebraicModuliForArithmeticGeometryPartII §0.1 | yes, main | yes | additivity, pullback degree, divisor of a section |
| 20.5, 21.x, 22.3, 23.x, 25.1 | TwistedBundlesAndHermitianPencilsPartII §§1.1, 1.2, 2.2, 2.3, 3.1, 3.2, 4.3 (bare form on Needs and Dependencies lines) | merge order line 308; package on its board branch (ae8ddf8ba), no content pull request | yes: §§1.2(a), 2.2(d), 2.3, 3.1(a)–(e), 3.2(d), 4.3(b), (d), (e) as listed at the top | the reader keeps all 34 edges once Part II is readable |
| 21.1, 21.2, 22.4 | SchemeAndStackFoundations Layer 5 (§5.14) | layer on main; unit in this package | the unit states it | Needs line in layer form (C01) |
| 22.1, 22.4 | PurityForFlatCohomology §0.2 | yes, main | yes | étale excision bullet |
| 22.4 | AdicEtaleGeometry §A1.0.4 and Layer A1 (§A1.17) | yes / unit | yes | henselian-approximate-solutions |
| 22.4 | SchemeAndStackFoundations §§0.12–0.14 | yes, main | yes | henselisation of a pair |
| 22.4 | LefschetzPencilsAndVanishingCycles §2.5 | yes, main | yes | homotopy invariance |
| 22.4 | AdicSpacesPartIII §R2.1 | yes, main | yes | adic-local-flatness-criterion, noetherian case |

## Sources

- Added `Elkik` (Numdam, open repository, certified): §0.2, p. 555, cited in the route of the
  §A1.17 unit through the locator AdicEtaleGeometry's references already give.
- Opened OAI26lib `SurfaceTate/Transport.lean` and `SurfaceDeformation/Bridge.lean` at commit
  25d68c0 through the sources service (add-only; the manifest entry is unchanged). `Transport` and
  `GeometricDeformation` are classes whose fields are the statements of 18.1, 19.1 and 25.1; their
  hypotheses match the README (Cover: B integral, smooth of relative dimension 1, projective, f
  finite, surjective, flat, étale over U; descend: P projective, integral, dim 2, ∂P integral of
  dim 1, Q separated of finite type, f finite with f⁻¹∂Q = ∂P, iso over V ∋ f(x), (n : k) ≠ 0; move:
  Y projective, smooth, integral, dim 2, U.X and D_U smooth, data for every prime ℓ ≠ p sufficient
  at every ℓ^t).
- `MRR20` cited_for now says §5.14 (it said 5.15); process references removed from version notes.
- No `needs-references.toml` request: every cited text was read or is cited by a locator already
  verified.

## Filed text

| filed section | where in the roadmap | how |
|---|---|---|
| Scope (statement or topic) | Summary; Downstream consumers; Scope and ownership | reworded |
| What the statuses mean | Conventions (v) | reworded |
| Owned elsewhere | Scope and ownership; Exact supplier contracts | cited: Part I §§3.1, 4.3–4.5 and Conventions; RGTC §§1.1–1.2, 1.4, Conventions (ii)–(iii); Part II §§1.1–4.3 through the alias table, written in the bare form on Needs and Dependencies lines because Part II is a board package with no content pull request, and with `§` in prose; DCS §5(b) in prose; the other roadmaps at the filed ids |
| Conventions (i)–(v) | Conventions (i)–(v) | reworded; (iv)'s class inputs carried as cited theorems at their homes |
| §17(a)–(c) | 17.1–17.3 | reworded |
| §18 | 18.1 (statement as filed); 18.2 general form; the route's Steps A and B as 17.4 and 17.5 | same / reworded |
| §19 | 19.1 (as filed); 19.2 general form; route step (5) as 17.6 | same / reworded |
| §20(a)–(d) | 20.1–20.4 | reworded |
| §21(a)–(d) | 21.1–21.4; the filed addition to SSF §5.5 as SchemeAndStackFoundations §5.14 at the end of Layer 5 | reworded; moved (placement rule) |
| §22(a)–(d) | 22.1–22.4; the filed addition to AEG §A1.0.4 as AdicEtaleGeometry §A1.17 at the end of Layer A1 | reworded; moved (placement rule) |
| §23(a)–(c) | 23.1–23.3; 23.4 general form | reworded |
| §24(a)–(b) | 24.1–24.2 | reworded |
| §25 | 25.1 | same (reworded) |
| §26 | Scope and ownership, "Comparison with the manuscript" | reworded; printed numbers and pages for the build/main.tex lines |
| Relation to DivisorClassesOnSurfacesOverFiniteFields | Scope and ownership, same heading | reworded |
| §18 Needs: proper excision, "ECF §F.2.1, with the addition" | EtaleCohomologyFoundations §F.2.8 at the end of Layer EC.4 | moved (placement rule) |

Statuses are carried as filed: definitions; T1 (17.4–17.6 and 22.1–22.2 as the design derived them;
18.1 "T1 given the cited sections … ; proved in the collection's Lean development"); T2 (19.1, 21.4,
22.4, 23.2, 23.3); applied (21.2); proved in the collection's Lean development (18.1, 19.1, 21.2,
21.4, 22.2, 22.4, 23.2, 23.3, 25.1). No row is `corrected` or `NOT CARRIED`. The end goal of "Why it
matters" is the Summary's first two sentences.

## Beyond the filed text

- The general forms 18.2 (any algebraically closed k, any n ≥ 1), 19.2 (n invertible) and 23.4 (n
  invertible), each with the filed form beside it, said to follow from it.
- Sections for the route lemmas 17.4, 17.5 and 17.6, and for painted flags (20.5, from the filed
  Conventions (iii)); clauses (a)–(c) of 23.1 (docks from contained sheets, the boundary of a dock,
  fairness near a dock).
- Checks and worked examples throughout (as in the accepted design).
- The three supplier units written in full with routes and Checks (the filing gave them as
  additions in its Needs lines): proper excision for every bounded-below torsion complex; dilatations
  over any base with flatness without noetherian hypotheses; the uniform approximation with its
  degenerate Check.
- Supplier contracts, Downstream consumers, and the comparison with ArcTopologyAndDescent.
- Sources: Elkik 1973 (§0.2), MRR20 and the Stacks lemmas, as comparisons and route inputs.

## Doubts about the filed text

- §21(b) assumes r flat and T locally noetherian; the route uses r affine only, and flatness of b
  needs no noetherian hypothesis (SchemeAndStackFoundations §5.14(e)). Kept as filed.
- §20(b) admits δ = 0 (then δ is not regular). Harmless: a dilated family with δ = 0 has no
  evaluation (ι_1^*π^*δ would be 0), so no travel. Kept as filed, with 20.2(a) for δ ≠ 0.
- "DCS §5(b) (the resolution statement (R₀))": DivisorClassesOnSurfacesOverFiniteFields is a board
  package whose triage keeps (R) and (R₀) as records of the formal route, with no section §5.2. The
  citation stays in prose, as the home of the formal class, and is not a supplier; the case used is
  SchemeAndStackFoundations §4.13.
- The filed §22 route cites EtaleCohomologyFoundations §0.7 for excision along étale maps, which
  §0.7 does not state; the roadmap cites PurityForFlatCohomology §0.2 for it (a plain slip of the
  citation, corrected at the design stage).
- The statuses "proved in the collection's Lean development" rest on instances (SurfaceTate/
  TransportProof.lean, SurfaceDeformation/Main.lean, supplied at Assembly/TateSurface.lean) that I
  did not open; I opened only the class statements (Transport.lean, Bridge.lean). The statuses stay.
