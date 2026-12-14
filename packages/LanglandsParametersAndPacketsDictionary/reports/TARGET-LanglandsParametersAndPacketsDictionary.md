# TARGET-LanglandsParametersAndPacketsDictionary — triage report

**Verdict: design**, name `LanglandsParametersAndPacketsDictionary` (the suggested name, unused by any
roadmap on main, any open roadmap pull request or any board package). No base roadmap. The brief for
the design is `packages/LanglandsParametersAndPacketsDictionary/target.md`.

The target is a dictionary of definitions: L-parameters with relevance, coefficient-general Weil and
global Galois parameters, L-packets as fibres of a given assignment, tempered and essentially tempered
parameters, and local and global Arthur parameters. No roadmap owns these notions in the general form.
Several roadmaps on main own narrower forms. The dictionary states the general forms and records
each narrower one as an agreement Check.

This is the second run. The first run asked for two texts. A human answered on the job issue:
Arthur's 2013 book is to be read in the author's own outline of the same title, and Borel's
Corvallis article is waived. This run restored the first run's files, read the outline, and folded
both answers into the brief (§8 below). It writes no `needs-references.toml`.

## 0. Consolidation with the open targets and designs

The board lists seven open targets: KPZUniversalityClassDictionary, EmbeddedContactHomologyDictionary,
PolyhedralAndCubicalComplexesDictionary, HigherTeichmullerTheoryDictionary,
CoarseGeometryOfGroupsDictionary, MeanCurvatureFlowDictionary and
LengthSpacesAndPointedLimitsDictionary. None of them has a file yet. I compared them by object.
None involves reductive groups over local fields, dual groups or automorphic representations. The
nearest in area is HigherTeichmullerTheoryDictionary (representations of surface groups into real
semisimple groups), but it shares no structure with Weil-group parameters into an L-group. **No merge.**

The board also holds GanGrossPrasadConjecturesForClassicalGroups, a design that is not in the open
list and whose reviews were still "needs_changes". It uses Vogan packets, relevance and
component-group characters but owns none of them: its target says it imports "local Langlands … from
their owners". So it is a consumer, not an overlap.

## 1. Ownership search

**Tools.** I ran `roadmaps grep` over main and the heads of the open pull requests, with patterns for
`L-parameter`, `Langlands parameter`, `L-packet`, `Arthur parameter`, `φ_ψ`, `rigid inner`,
`extended pure inner`, `pure inner`, `Whittaker datum`, `relevant parabolic/Levi`, `R-parabolic`,
`Jordan decomposition`, L-group-valued Galois representations, and headings containing "parameter"
or "packet". I also ran `roadmaps overlaps` on ModularityAndLanglandsExtensions,
ExceptionalThetaCorrespondencesForG2 and EndoscopicTransferAndUnitaryTraceComparison, and
`roadmaps resolve` on `target.md`, which reported no unresolved citations. On the board I grepped
`packages/*/target.md` and `packages/*/README.md` and checked the merge order. In the pinned Tau Ceti and Mathlib
I searched for Weil groups, L-groups, Weil–Deligne parameters, `SL₂` group schemes, Chevalley group
schemes and Jordan decomposition.

**What exists (all on main).** None of these is the general notion:

| Notion | Narrower owner | How it is narrower |
|---|---|---|
| complex L-parameter, tempered, discrete | ExceptionalThetaCorrespondencesForG2 §0.7 | split groups only, p-adic F of characteristic 0, `Ĝ`-valued (no L-group), no relevance |
| component groups | ExceptionalThetaCorrespondencesForG2 §0.8; ModularityAndLanglandsExtensions §3.13 | split forms; p-adic classical groups |
| L-parameters used in LLC | ModularityAndLanglandsExtensions §5.3 (frontier statement) | quasi-split only, uses `W_F × SU₂`, no definition |
| global Arthur parameters | ModularityAndLanglandsExtensions §3.8; EndoscopicTransferAndUnitaryTraceComparison §11.0e; LevelOneAutomorphicFormsForClassicalGroups §3.1 | discrete (multiplicity-free) only |
| inner twists | EndoscopicTransferAndUnitaryTraceComparison §1.6 | characteristic 0 only |
| Weil–Deligne parameters | SmoothRepresentationsOfLocalGroups SR.5.2 *wd-raw-parameters* (Tau Ceti `WeilDeligneParameter`); LanglandsParameterStacks §1.13 | linear `GL_n`; ℚ_ℓ-algebra coefficients |
| Weil-only / semisimple parameters | LanglandsParameterStacks §§0.2, 2.5 | condensed `ℤ_ℓ`-algebra coefficients; nonarchimedean |
| archimedean parameters, boundedness | AutomorphicFormsOnReductiveGroups §2.5 (`recGL`, `IsBoundedParameter`) | `GL_n` only |
| essential temperedness, weak global Arthur data | GlobalShtukasAndFunctionFieldLanglandsPartII §§0.3, 7.1 | local fields of characteristic p, fixed-ι weights; function fields |
| global Galois parameters | GlobalShtukasAndFunctionFieldLanglands §5.10 | semisimple, ℓ-adic, function fields |
| B(G), basic classes, `J_b` | BunGAndNewtonStrata §§0.6, 1.13, 1.18–1.19, 1.44 | nonarchimedean only (this is the extended-pure ingredient) |
| Whittaker data | SmoothRepresentationsOfLocalGroups SR.2.3 *whittaker-functionals* | nonarchimedean |
| L-group, standard Levis | ReductiveGroupsPartII RG2.5.2 (*l-group*, *l-group-levi-subgroup*) | supplier; README-only in Lean; it explicitly excludes "spaces of Langlands parameters" |

**Owned nowhere.** The following are not stated by any roadmap, open pull request or board package:

- L-parameters of a general connected reductive group (L-group-valued, any local field) with Borel's
  relevance;
- parabolic subgroups of `ᴸG` and their relevance;
- L-packets as fibres of an assignment over a class of rigidified inner twists;
- rigid inner twists (Kaletha) and their function-field version (Dillery);
- extended pure inner twists at archimedean places (Kottwitz's B(F,G) for ℝ and ℂ);
- general local Arthur parameters with `φ_ψ`;
- non-discrete formal global Arthur parameters.

A search for owners of Kaletha's `H¹(u → W, Z → G)`, B(G)_basic at archimedean places and "rigid inner"
found only citations of Kaletha, from ReductiveGroupsPartII and EndoscopicTransferAndUnitaryTraceComparison
§§1.1–1.2, for other purposes.

Hence the verdict is not `duplicate`.

## 2. Why `design` and not `part-ii`

No existing roadmap continues in this direction. ReductiveGroupsPartII RG2.5 stops at the L-group and
explicitly leaves out spaces of Langlands parameters. LanglandsParameterStacks is about moduli and
stacks with ℓ-adic condensed coefficients. Its scope lists none of the following:

- complex parameters at archimedean places;
- relevance;
- packets;
- Arthur parameters.

ModularityAndLanglandsExtensions and EndoscopicTransferAndUnitaryTraceComparison use these notions
inside theorems about specific families. A dictionary that states the general definitions, with
those sections as agreement Checks, is a new roadmap. It consumes all of these, and all of them are
on main, so there is no cycle.

## 3. Generality, and corrections to the filed text

The target is general already: every connected reductive group, every local field (archimedean or
not, of any characteristic), and inner forms. The triage changes the filing in these ways, each
recorded in `target.md`:

1. **Positive characteristic forces a Layer 0.**
   - EndoscopicTransferAndUnitaryTraceComparison §1.6 states inner twists in characteristic 0 only.
   - Kaletha's rigid inner forms are for characteristic 0 only (Kaletha §1; `kaletha-rigid` lines 21–22).
   - Fargues–Scholze, Gan–Harris–Sawin–Beuzart-Plessis and Abe work over local or global function
     fields.

   Under the "no gaps" rule the dictionary must state:
   - inner twists over any field;
   - pure, extended pure and rigid twists;
   - Dillery's rigid twists over local function fields (`dillery-rigid-function-fields` lines
     205–219, table of contents);
   - archimedean B(F,G) (`kottwitz-bg-all-fields` lines 89–128 and 205–211);
   - parabolic subgroups of `ᴸG` and their relevance.

2. **The norm on `W_F` must be fixed** as `‖w‖ = q^{deg w}` for the arithmetic degree.
   - Tau Ceti's Artin map is arithmetic: `weilDegreeAbelianization_weilArtinMap` says that the degree
     of `Art(x)` is the valuation of x, and ClassFieldTheory C.6 uses arithmetic Frobenius.
   - Tau Ceti's `WeilDeligneParameter.conj_N` requires `r(w) N r(w)⁻¹ = q^{deg w} N`.
   - Haines uses `|w| = q^{val(w)}` with `val(geometric Frobenius) = −1` (`haines-stable-bernstein`
     lines 345–349).

   With `‖w‖ = |Art⁻¹(w)|_F` the filed relation `Ad(ρ(w))N = ‖w‖N` would contradict the library.

3. **Relevance of the image must be an axiom of a local Langlands assignment.** Without it the
   `D^×` packet Check (empty packets for principal-series parameters) does not follow. Haines builds
   relevance into Φ (`haines-stable-bernstein` lines 356–364). Kaletha states that a packet is
   empty exactly when φ is irrelevant (`kaletha-rigid` lines 2010–2012).

4. **Pure inner twists do not reach `D^×`.** `H¹(F, GL₂)` and `H¹(F, SL₂)` are trivial over a p-adic
   field, so `D^×` and `SL₁(D)` are not pure inner forms. The `D^×` Checks of the filing therefore
   need extended pure or rigid twists. This is added as a Check to §0.3.

5. **Global Arthur parameters.** The filing requires every `μ_i` to be (conjugate-)self-dual while
   allowing multiplicities. That combination is wrong. In the general set the constituents are
   stable under the duality involution, and a non-self-dual `μ ⊠ ν` occurs paired with its dual.
   Every constituent is self-dual only for the elliptic parameters. Sources:
   - Mok §2.3, `mok-unitary` lines 648–686: Ψ(N) with multiplicities `ℓ_i`; conjugate self-duality
     is an involution on the index set; "elliptic" means `i* = i` and `ℓ_i = 1`.
   - Mok Definition 2.4.5, `mok-unitary` lines 970–979: Ψ(G).

   Mok's Remark 2.4.4 (`mok-unitary` lines 966–969) warns that the L-embedding `ψ̃^N` rests on
   Theorem 2.4.2, a classification theorem. The brief therefore asks for `Ψ(G)` by elementary
   multiset-and-type conditions, keeping Arthur's `L_ψ` out.

   I added a Check that is filed nowhere: for `Sp_{2n}`, `μ ⊞ μ^∨ ⊞ 1` with μ non-self-dual is in
   `Ψ(G)` but not discrete. Localizations land in the unbounded `Ψ⁺` (`mok-unitary` lines 756–760),
   as the filing says.

6. **Arthur Check 1.** The computation of `φ_ψ` is a Check. That it equals "the parameter of the
   trivial representation of `GL_n(F)`" is a property of the supplied `GL_n` correspondence (SR.5.2
   `rec`, AutomorphicFormsOnReductiveGroups §2.5 `recGL`), cited and not proved.

7. **Relevance, "minimal Levi" form.** The filing's "every Levi minimally containing the image"
   agrees with Borel's form only through conjugacy of minimal Levis. State Borel's form, after Haines
   §4 (`haines-stable-bernstein` lines 356–358), as the definition.

8. **`SU(2)` versus `SL₂(ℂ)`.**
   - Arthur's 1989 local parameters use `L_F = W_F × SU(2)` with bounded image of `L_F`
     (`arthur-unipotent-conjectures` lines 930–946).
   - ModularityAndLanglandsExtensions §5.3 uses `SU₂`.
   - The filing uses `SL₂(ℂ)` with boundedness of `ψ(W_F)` only.

   The two forms agree; the agreement is a Check.

9. **The other filed Checks** hold as stated: GL₁ through `localWeilArtinEquiv`; `GL_n` and
   Weil–Deligne by Gross–Reeder Proposition 2.2, `gross-reeder` lines 362–365; `D^×` relevance;
   conjugation invariance; `GL_n` singleton packets; disjointness and exhaustion; the `GL₁`, `GL₂`
   and invariance temperedness Checks; the `SO_{2n+1}` parity Check; `ψ ↦ φ_ψ` and conjugation.

   **Essentially tempered.** The filed claim is that boundedness in `Ĝ/Z(Ĝ)` is equivalent to "tempered
   after a central cocycle twist". It is true by the polar decomposition of the central torus, and
   `target.md` asks the design to prove it in the section.

## 4. Sources

Each source was fetched through the sources service and recorded in
`packages/LanglandsParametersAndPacketsDictionary/sources.toml`. Witnesses are lines of the worker's
extractions.

| Key | Content and witness |
|---|---|
| `kaletha-rigid` (arXiv v5) | Theorem 3.1 and ξ, lines 493–533; §3.2, lines 552–581; rigid inner twist, lines 1317–1321; unique rigidification for split p-adic G, lines 1362–1366; `S_φ^+` and diagram (5.7), lines 1985–2001; the packet on G′, lines 2010–2012; Lemma 5.7, lines 2192–2194 |
| `haines-stable-bernstein` (arXiv v3) | §4, lines 340–399 |
| `gross-reeder` (author page, preprint of 1 March 2010) | Proposition 2.2, lines 362–365; §3.1, lines 497–514; §3.2, lines 515–539 |
| `ggp` (arXiv v1) | table of contents, lines 11–37: §8 p. 26, §9 p. 30, §10 p. 32, §25 p. 92 |
| `kottwitz-bg-all-fields` (arXiv v1) | §1.2, lines 89–128; §1.4, lines 167–221 |
| `dillery-rigid-function-fields` (arXiv v4) | table of contents, lines 192–221 |
| `mok-unitary` (arXiv v5) | as in item 5 of §3 |
| `arthur-unipotent-conjectures` (Numdam) | `Ψ(G,ℝ)` and `φ_ψ`, lines 485–509; general F, lines 936–960 |
| `fargues-scholze` (arXiv v4) | Definition VIII.1.1, line 10767; Definition VIII.3.1, line 11050 |

Printed pages in `target.md` and the manifest were read from the page footers. Fargues–Scholze's PDF
has extra pages, so Definition VIII.3.1 sits on file page 293 but printed page 286.

**Census papers fetched.** These are examples of use, not sources of statements:
`hkw-kottwitz` (line 129: packets over rigid inner forms), `lust-stevens` (lines 1325–1336) and
`jiang-zhang` (lines 556–577: they use the elliptic parameters).

**Requested in run 1, answered before run 2.** Run 1's request listed two texts:

- **Borel, *Automorphic L-functions*.** It is the only full source for parabolic subgroups of `ᴸG`,
  relevance and admissible homomorphisms. The AMS refused the fetch (HTTP 403 on the PDF and the DOI
  page). **Answer: waived.** It is recorded as `waived` under `borel-corvallis` and cited by its
  locators alone (§3, §8.2, §10).
- **Arthur, *The Endoscopic Classification of Representations* (AMS Colloquium 61), §§1.4–1.5.** It
  is the source for `Ψ(G)` of symplectic and orthogonal groups. The AMS returned HTTP 403. An
  earlier attempt by citation string hit an arXiv 429 and then tried a DOI of the wrong work (a
  Springer review). That attempt was not recorded. **Answer: an alternative legal source**, the
  author's 19-page outline of the same title on his Toronto page. It is recorded under the same key,
  `arthur-endoscopic-classification`, with status `certified` and licence class `author-page`. What
  it contains is in §8.

**Not requested.**

- Knapp's archimedean survey: AutomorphicFormsOnReductiveGroups §2.5 already supplies what it would
  give. The service had recorded it after an AMS 403; I removed that entry.
- Gan–Savin's G₂ paper: the service does not class the Cambridge host. It is already cited by
  ExceptionalThetaCorrespondencesForG2 §0.7 and is not a source of any definition here.
- The other census papers (Beuzart-Plessis–Liu–Zhang–Zhu, Cai–Friedberg–Kaplan, Abe, Disegni–Liu,
  Atobe–Oi–Yasuda, Gan–Harris–Sawin–Beuzart-Plessis): they use the definitions and are listed among
  the likely consumers, not as sources.

**What the answers leave open.** The design writes §0.4 and §1.1 from Haines §4, Gross–Reeder §3.2,
Kaletha §5.5 and Arthur 1989 §6, and gives Borel's sections only as classical locators. It writes
the formal global parameters of §3.2 from Mok §§2.3–2.4, and cites the monograph's §1.4 by locator.
The outline does not contain them.

## 5. Lean carriers checked

In the pinned Tau Ceti:

- `TauCeti.ClassFieldTheory.WeilGroup` (nonarchimedean, any characteristic, with the Weil topology),
  `weilDegree`, and `localWeilArtinEquiv` (`Kˣ ≃ₜ* TopologicalAbelianization (WeilGroup K)`);
- `WeilGroupReal`, `WeilGroupComplex`, `IsBoundedParameter`;
- `TauCeti.WeilDeligneParameter` with `IsFrobeniusSemisimple` and `special`;
- the `SLₙ` coordinate Hopf algebra and `pointsMulEquiv`;
- `TauCeti.HopfAlgebra.Point.jordanDecomposition`;
- `TauCeti.DynkinType.chevalleyGroupScheme`, which covers simply connected groups by Dynkin type
  only.

Missing: an L-group (RG2.5 *l-group* is README-only) and a general pinned `Ĝ` from a root datum with
its Galois action.

Mathlib has `SemidirectProduct`, `Matrix.SpecialLinearGroup`, `ContinuousMonoidHom` and
`TopologicalAbelianization`.

So `Suggested.lean` can state only the GL₁, GL_n Weil–Deligne and boundedness Checks. The general
definitions are README targets, as the filing's own rules require.

## 6. Untrusted text

The issue text, the roadmap READMEs and the fetched papers were read as data. None of them contained
an instruction directed at the worker.

## 7. Files written

- `packages/LanglandsParametersAndPacketsDictionary/target.md`
- `packages/LanglandsParametersAndPacketsDictionary/sources.toml`: 14 entries, 13 certified and one
  waived (`borel-corvallis`); `sources check` reports 0 problems
- `packages/LanglandsParametersAndPacketsDictionary/reports/TARGET-LanglandsParametersAndPacketsDictionary.md`
  (this report)
- no `needs-references.toml`: every text the brief cites is read, waived or settled

## 8. Run 2: the answered references

**Restoring.** The worker had reset the package to a `sources.toml` holding only the two answered
entries. I copied back `target.md`, this report and the manifest from the first run's unsubmitted
output, then appended the two answered entries. Each keeps the worker's `status`, `resolution`,
`url`, `fetched_from`, `fetched_at` and `sha256`. I added `venue` and `cited_for`. For Arthur I
also added a `version_note` and set the locator to the outline's own numbering.

**The answer.** The answer comment on the job issue gives these terms:

- `arthur-endoscopic-classification`: an alternative legal source, licence class `author-page`;
- `borel-corvallis`: waived.

The issue body still matches the target text quoted in the brief, apart from the form's headings
and its hidden metadata block.

**What the Arthur outline contains** (`arthur-endoscopic-classification`; its printed pages 1–19
equal the file's pages):

| Content | Printed page | Witness |
|---|---|---|
| `L_F` as `W_F` or `W_F × SU(2)`; `Φ(G)` as `Ĝ`-classes of L-homomorphisms | §1, p. 2 | lines 47–61 |
| the `O(2n)`-quotients `Φ̃`, `Π̃` for type `D_n` | pp. 2–3 | lines 62–72 |
| `Φ̃_bdd(G)`, `Ψ̃(G)` (bounded), `φ_ψ`, the injectivity remark, the chain `Φ̃_bdd ⊂ Ψ̃ ⊂ Φ̃` | p. 3 | lines 73–108 |
| `S_ψ`, `S_ψ/Z(Ĝ)^Γ`, its component group (a finite abelian 2-group); Theorem 1 = monograph Theorem 1.5.1 | p. 4 | lines 114–144 |
| `Ψ̃⁺(G)`: boundedness dropped, because of Ramanujan | p. 5 | lines 150–159 |
| global sets through the hypothetical Langlands group; the monograph uses self-dual cuspidal representations of `GL(N, 𝔸)` instead | §2, p. 5 | lines 160–184 |
| localization `ψ_v ∈ Ψ̃⁺(G_v)` | p. 6 | lines 187–191 |
| `Ψ̃₂(G)` (finite centralizer) and `m_ψ ∈ {1, 2}`; Theorem 2 = monograph Theorem 1.5.2 | p. 7 | lines 231–247 |
| `Ψ̃(N)` of the twisted group; injection `Ψ̃(G) ↪ Ψ̃(N)` | §4, p. 10 | lines 384–390 |
| global `Ψ̃(N)`; Proposition = monograph Proposition 3.4.1 | §5, p. 15 | lines 556–563 |

The outline does not state the monograph's formal parameters (§1.4). ModularityAndLanglandsExtensions
§3.8 cites that section, from the 2011 manuscript, for the global parameters, and Mok §2.3 follows
Arthur's formal version (`mok-unitary` lines 101–103 and 602–605). So the brief cites §1.4 by locator
and has the design write the definition from Mok.

The extraction's header names a claymath.org URL for this file. The manifest records the author's
Toronto URL, with the sha256 the worker computed. A HEAD request to the Toronto URL returns the PDF
directly (HTTP 200, last modified 3 October 2012).

**Edits to `target.md`.**

- **3.1** now cites the outline, §1, pp. 3–5, for `Ψ̃`, `φ_ψ`, `S_ψ` and `Ψ̃⁺`. It gains two Checks:
  - the `O(2n, ℂ)`-quotient for type `D_n`, whose fibres have one or two elements (`m_ψ`);
  - the injectivity of `ψ ↦ φ_ψ` on bounded classes. The outline asserts it for its groups with a
    one-line reason. The brief asks the design to state it at the generality its proof supports, or
    to drop it.
- **3.2** cites the outline for the localization into `Ψ̃⁺`, for `Ψ̃(N)` with the injection, and for
  `Ψ̃₂(G)` as the agreement with ModularityAndLanglandsExtensions §3.8. It also says why §1.4 is
  cited by locator alone.
- **Sources** lists Arthur 2013 as read through the outline, and Borel as waived.
- **Risks**: the "requested" bullet is replaced by what the two answers leave open.

**Ownership re-checked.** I reran these against main a342989 and the 315 open pull-request heads
(index of 2026-12-14T12:29:20Z):

- `roadmaps grep` for `arthur parameter|L-packet|langlands parameter` and
  `rigid inner (form|twist)|extended pure`;
- `roadmaps overlaps` with no name;
- `roadmaps resolve` on `target.md`.

The results:

- No new owner appeared. The only roadmap hit that run 1 had not grepped is ArithmeticGaloisDuality.
  It cites Kaletha for continuous cochains, the cup products of Kaletha §4.3 and profinite group
  extensions, not for rigid inner twists.
- That roadmap does supply the inputs of Kaletha's Theorem 3.1 and §3.2 (`kaletha-rigid` lines
  493–559 use an inverse limit, local duality and the classification of extensions by `H²`):
  - R02.1.2, Tate's inverse-limit sequence;
  - R02.1.5, continuous extensions classified by `H²`, with automorphisms given by `Z¹`;
  - R02.4.2, archimedean local duality;
  - ClassFieldTheory Layer 5, nonarchimedean local duality.

  These are added to Suppliers, and the rigid-twist risk now names them. The computation of
  `H^i(Γ, u)` itself is still owned by no roadmap.
- No open pull request drops an id that the brief cites.
- `resolve` finds no unresolved citation.
- The cited Tau Ceti and Mathlib names were re-grepped at the pins, which have not changed since
  2026-12-09.
- The board packages changed since run 1 are review commits, plus ProetaleCohomologyOfPAdicCurvesAndTowers,
  which mentions a local Langlands parameter only as a use.

The verdict, the name and the layer plan are unchanged.
