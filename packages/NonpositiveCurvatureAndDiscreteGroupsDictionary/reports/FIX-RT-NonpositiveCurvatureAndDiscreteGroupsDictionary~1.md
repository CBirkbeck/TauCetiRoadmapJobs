# FIX-RT-NonpositiveCurvatureAndDiscreteGroupsDictionary~1

Repair of red-team round 1 (passes a and b). Four findings: one disputed, three applied (the two
F02 findings overlap and are settled once). The small corrections and format notes of both passes
are applied, except one format note raised by both passes, which is disputed below.

## RT-NonpositiveCurvatureAndDiscreteGroupsDictionary~1a/F01 (P2) — disputed

The finding says that RealSemisimpleLieGroups §2.4 on main defines "hyperbolic" only for `X ∈ 𝔤₀`
and has no notion for group elements, so that "`g_h` hyperbolic" in the unit
`additions/jordan-projection.md` is undefined. That premise is false. The second paragraph of §2.4
(`TauCetiRoadmap/RealSemisimpleLieGroups/README.md`, line 483 on main) reads, in substance: for `G`
with semisimple Lie algebra, `g ∈ G` is called hyperbolic if `g = lieExp X` with `X` hyperbolic.
The unit's "hyperbolic elements are those of §2.4" sits in a sentence that defines kinds of elements
of `G`, so it names exactly that group-level definition. This is the reading the finding's own
repair proposes.

Under that definition the witness fails. `−1 ∈ SL₂(ℝ)` is not hyperbolic: a hyperbolic
`X ∈ 𝔰𝔩₂(ℝ)` is semisimple with real eigenvalues `±a`, so `exp X` has positive eigenvalues `e^{±a}`.
The only decomposition of `−1` is therefore `(−1, 1, 1)`, with `−1` elliptic since `Ad(−1) = 1`.
Uniqueness holds for any centre, by the unit's route. A second decomposition `g = g′_e g′_h g′_u`
maps under `Ad` to the decomposition of `Ad(g)`. So `exp(ad X′) = exp(ad X)`, with both operators
diagonalizable over `ℝ`, which gives `ad X′ = ad X`. Then `X′ = X` (`ad` is injective), and likewise
`N′ = N`. Hence `g′_h = g_h`, `g′_u = g_u` and `g′_e = g_e`.

The clause the finding asks for would restate §2.4 inside the unit. Pass b's computed pass agrees:
"uniqueness through `Ad` and injectivity of `ad` | holds with any centre". No edit.

## RT-NonpositiveCurvatureAndDiscreteGroupsDictionary~1a/F02, RT-NonpositiveCurvatureAndDiscreteGroupsDictionary~1b/F02 (P2) — applied

Old: in 3.2, the item on the ray through `λ(γ)` cited "RealSemisimpleLieGroups §5.8, with the Jordan
projection `λ` of RealSemisimpleLieGroups §2.6".

New: the same item adds "Qui02, §II.2.5, the spectral radius formula, for the real points of
connected reductive groups". The locator of the unit `additions/jordan-projection-limit.md` is
therefore now one this README gives.

Verified: the formula `μ(gⁿ)/n → λ(g)` is the last display of Qui02 §II.2.5 (Qui02 lines 547–550).
In `sources.toml`, Qui02's `cited_for` gains a 3.2 entry for §II.2.5. The unit is unchanged.

## RT-NonpositiveCurvatureAndDiscreteGroupsDictionary~1b/F01 (P2) — applied

Old: in the last Check of 2.4, "… while the masses of a conformal density of positive dimension
vary".

New: "… while the masses of a conformal density need not be constant (those of the visual density
of the first Check are all `1`, those of the following density are not)". The `PSL₂(ℤ)` witness
stays and now ends "`= 1/√2`, not `1`".

Recomputed:
- First Check: the Poisson kernel integrates to `1` against `ν_0`, so every `ν_x` has mass `1`.
- Last Check: at `x = (i, 1)` the kernel ratio is `(ξ² + 1)/(ξ² + 2)` and the mass is
  `(1/π)·π/√2 = 1/√2`.

## RT-NonpositiveCurvatureAndDiscreteGroupsDictionary~1a/C03, RT-NonpositiveCurvatureAndDiscreteGroupsDictionary~1b/N01 (small correction / format note) — disputed

Both ask for `RealSemisimpleLieGroups §2.6` on the `*Needs:*` line of 3.1 and
`RealSemisimpleLieGroups §§2.6 and 5.8` on that of 3.2. On a scratch copy of the README with exactly
that change, the section check gives three blocking lines:

    UNRESOLVED: …/README.md:758: RealSemisimpleLieGroups §2.6: not in the README
    UNRESOLVED: …/README.md:816: RealSemisimpleLieGroups §2.6: not in the README
    UNRESOLVED: …/README.md:816: RealSemisimpleLieGroups §5.8: not in the README
    sections: 3 finding(s) against e2f9257c36a8

The reason is that the check reads the supplier on main, where the two units are not applied yet.
The `*Needs:*` lines therefore keep the layer and a description. The exact ids stay in the statements,
the Conventions, the Layer 3 Dependencies paragraph, the Scope and the supplier contracts, which the
check does not refuse. Once the worker applies the units, the ids can go on the needs lines.

## Small corrections and format notes applied

- 1a/C01 (3.3): the cited bound `ψ_Γ ≤ 2ρ` now cites "LWW26, §2.2, p. 9; Qui02, Théorème IV.2.2, for
  Zariski dense `Γ`, where Quint's `ρ` is the sum of the positive roots counted with multiplicity,
  the `2ρ` here" (Qui02 lines 2026, 2069–2070, 80–81). §III.1.2 stays for the definition, and
  `sources.toml` records Théorème IV.2.2.
- 1a/C02 (Conventions): the gloss of a metrically proper action now reads "for every bounded set
  `B`, only finitely many group elements `g` have `g·B ∩ B` nonempty". This is
  CoarseGeometryOfGroupsDictionary §2.2 on main, line 435.
- 1a/C04 and 1b/C04 (needs lines). The `*Needs:*` lines and Dependencies paragraphs now list:
  - 2.6: HyperbolicDynamicsAndThermodynamicFormalism §10.4 (cited item);
  - 6.3: Tau Ceti `TauCeti.TitsSystem` (cited item; `TauCeti/GroupTheory/TitsSystem/Basic.lean`,
    namespace `TauCeti`);
  - 7.1: ReductiveGroupsPartII §§RG2.1.4 and RG2.2.1 (cited item). The bare "§RG2.1.4" there now
    names ReductiveGroupsPartII.
  - 5.5: "fifth Check" corrected to "sixth Check".
  - 5.2: DistanceRegularGraphsCodesAndPolygons Layer 8 is now marked for its second API item and
    its third Check.
  - 2.3: §2.2 and CoarseGeometryOfGroupsDictionary §5.4 are now marked for its cited item and its
    fifth Check.

  The same pattern was repaired in the Scope sentence on Bruhat–Tits buildings and in the "From
  other roadmaps" contract line.
- 1a/C05 and 1b/C02 (4.5): the hypotheses stay. They are the README's standing hypotheses and those
  of the filed statement ("a locally compact group"), and dropping them would strengthen a filed
  statement. Instead:
  - the README route of the compact-set form now says it does not use local compactness;
  - its docstring says the same;
  - the docstring of the Fraczyk–Gelander form says that the Hausdorff property follows from the
    hypothesis on small subgroups.

  Only docstrings changed in Lean; no signature changed.
- 1b/C01: the README Conventions now take `𝔞`, `Π` and `𝔞̄⁺` from RealSemisimpleLieGroups'
  Conventions, and the opposition involution `ι = −w₀`, "with `w₀` the longest element of `W(Σ)`",
  from RealSemisimpleLieGroups §2.6. In the unit `additions/jordan-projection.md`, "(Conventions)"
  moves to after "closed chamber `𝔞̄⁺`".
- 1b/C03 (2.6 cited remark): now reads "For `Γ` cocompact and torsion-free in `Isom(ℍⁿ)`, the
  normalized measure `m_Γ/m_Γ(GX/Γ)`, on the unit sphere bundle of the compact manifold `ℍⁿ/Γ` (2.5),
  is the Bowen–Margulis measure of HyperbolicDynamicsAndThermodynamicFormalism §10.4". That section
  on main states the unique measure of maximal entropy of a basic set, a probability measure.
- 1b/C06 (3.1): "proximal if it is `1`-proximal (for `d = 1`, where there is no second modulus,
  every `g` is proximal)". This agrees with the first and fourth API items, and with the filed
  parenthetical "a unique, algebraically simple eigenvalue of maximal modulus".
- 1b/N02 (7.1): `D(δ₁, δ₂)` now cites KL97 §4.1.2, p. 150 (KL97 lines 1341, 1364–1365); §4.1.1,
  p. 149 is kept for the polyhedron and the directions. KL97's `cited_for` notes it.
- 1a/N01 and 1b/C05 (the id 5.8 of RealSemisimpleLieGroups is also added by
  HyperkahlerAndQuaternionKahlerGeometryDictionary, in its open pull request and its board package):
  a remark, "the second to merge renumbers its addition and its citations". Nothing in this package
  decides it.

## Checks

**Elaboration.** `lake env lean` on the absolute path of `Suggested.lean`, run from the content
checkout: exit 0. Three warnings `declaration uses 'sorry'` (lines 61, 102, 117), no other message.

**Signatures.** One scratch copy with `#check @name` for all six declarations, elaborated once. The
types are unchanged from the package and match the README:
- `isConfined_iff_exists_isCompact` and `isConfined_iff_exists_isCompact_of_noSmallSubgroups` carry
  `[IsTopologicalGroup G] [LocallyCompactSpace G] [T2Space G]` in their own signatures;
- `exists_forall_busemann_eq_add` carries `[PseudoMetricSpace X] [TauCeti.IsCATZeroSpace X]`;
- the three definitions carry `[Group G] [TopologicalSpace G]` only.

Nothing changed after the comparison.

**Dependency check** (after the edits):

    depcheck: 113 roadmaps, 513 edges, 0 problem(s)

No UPWARD or CYCLE line.

**Section check** (after the edits):

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: HigherTeichmullerTheoryDictionary (… at 46f2fb3); GromovHyperbolicGroups (… at b78d487); LatticesInLieGroups (… at 6d68aca)
    sections: 0 finding(s) against e2f9257c36a8 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

### Adversarial pass on the changed statements

| statement | instances | computed | result | change |
|---|---|---|---|---|
| 2.4 last Check, masses | visual density of `ℍⁿ`; `PSL₂(ℤ)` on `ℍ³`, `x = (i, 1)` | `∫P(x, ξ) dν_0 = 1` for every `x`; kernel ratio `(ξ²+1)/(ξ²+2)`, mass `(1/π)∫dξ/(ξ²+2) = 1/√2`; mass `1` at `o` | constant in one case, not in the other | general sentence replaced |
| 3.2 ray item, spectral radius formula | `g = [[2,1],[0,1/2]]` | `gⁿ` upper right `(2/3)(2ⁿ − 2⁻ⁿ)`, `σ₁ ~ 2ⁿ√13/3`, `(log σ₁)/n → log 2 = α(λ(g))/2` | limit is `λ(g)`, first term is not (`σ ≈ 2.248 > 2`) | locator added |
| 3.3 cited bound `ψ_Γ ≤ 2ρ` | `SL₂(ℝ)`, `Γ = SL₂(ℤ)`, `H = diag(t, −t)` | `α(H) = 2t`, multiplicity `1`: `2ρ(H) = 2t` = Quint's `ρ(H)`; Killing `‖H‖ = 2√2 t`, `δ_Γ` for the Killing metric `1/√2`, `ψ_Γ(H) = 2t` | equality for a lattice, as the bound allows | locator corrected |
| 3.1 proximal, `d = 1` | `g = (a) ∈ GL₁(K)`; `d = 2`, `diag(2, 1)` | `V⁺_g = K`, `dim = 1`; `ℙ(K)` one point, attracting with `U` that point; `|2| > |1|` | the three items agree | clause added |
| 2.6 cited remark | closed surface of genus 2; `(2,3,7)` triangle group; `μ` vs `2μ` | `δ = 1`, `m_Γ` finite, normalized = Liouville (HyperbolicDynamicsAndThermodynamicFormalism §10.4, third Check); torsion: `GX/Γ` not a sphere bundle of a manifold; `m_{2μ,2μ} = 4m_{μ,μ}` | normalization and torsion-free hypotheses needed | restated |
| Conventions, metrically proper | infinite group fixing a point | one translate of every `B`, infinitely many `g` with `gB ∩ B ≠ ∅`: not metrically proper; 2.1: `γo ∈ B(o, R)` gives `γB ∩ B ∋ γo`, so `N_Γ(R, o)` is finite under §2.2 | gloss now matches §2.2 | gloss replaced |
| Conventions, `ι = −w₀` | `SL₃(ℝ)` | `w₀` reverses coordinates, `ι(a₁, a₂, a₃) = (−a₃, −a₂, −a₁)`, fixes `(1, 0, −1)` | matches 3.2's third Check | pointer corrected |
| 4.5 remark, no local compactness | `G = ℚ` with the real topology (Hausdorff, not locally compact), `H = ℤ` | conjugates `= ℤ`; `C = {1}` compact, `0 ∉ C`, meets `ℤ`; the neighbourhood `{F : F ∩ {1} = ∅}` of `{0}` misses `ℤ` | both sides true | remark added |
| Lean docstring, `T2Space` from `hG` | indiscrete `ℤ/2` | the only neighbourhood of `1` is `G`, a nontrivial subgroup: `hG` fails; generally `closure{1} = ⋂_{U ∈ 𝓝 1} U` is a subgroup inside `U`, so it is `{1}` | consistent | docstring sentence |
| 7.1 `D(δ₁, δ₂)` locator | tree, `W = {±1}` | `D(δ, δ) = {0, π}`, finite | KL97 §4.1.2, p. 150 | locator split |
| 1a/F01 witness | `−1 ∈ SL₂(ℝ)` | `exp X` for hyperbolic `X` has eigenvalues `e^{±a} > 0`, so `−1` is not hyperbolic; the decomposition is `(−1, 1, 1)` | unit correct as written | none |

## Ownership and overlaps

- Ownership was checked with `roadmaps grep` (README text, main and the open heads) for the objects
  this repair touches:
  - "Jordan projection": no match outside this package;
  - "spectral radius formula": only Gelfand's formula for operators (EigenvalueAndSingularValueInequalities,
    IterativeMethodsForLinearSystems, OperatorKTheory);
  - "Bowen–Margulis measure": only HyperbolicDynamicsAndThermodynamicFormalism (§10.4 and its
    Checks), which 2.6 cites.

  Nothing changed hands. The repair adds no new target.
- The overlap report lists RealSemisimpleLieGroups §5.8 as defined only by the open revision of
  HyperkahlerAndQuaternionKahlerGeometryDictionary ("5.8 Quaternionic hyperbolic space"). The §5.8
  this README cites is its own supplier unit, `additions/jordan-projection-limit.md`, which takes the
  same next free id on main. Whichever merges second renumbers its addition and its citations of it
  in this README: the Conventions, 3.2, the Layer 3 Dependencies, the Scope and the contracts.

## Notes for the maintainer

- No name that other roadmaps cite changed. No Lean name changed. The supplier unit
  `jordan-projection` changed by one moved parenthetical; its id, placement and statement are
  unchanged. `jordan-projection-limit` is unchanged.
- Pass b's two questions for the author:
  - Quint's formula, stated for `𝐆(ℝ)`, restricts to `Int(𝔤₀) = 𝐆(ℝ)°`. The Cartan decomposition of
    the identity component is one of `𝐆(ℝ)`. The Jordan parts of an element of `𝐆(ℝ)°` are `lieExp`
    of Lie algebra elements, or a product of such with the element. Conjugacy into the closed chamber
    under `𝐆(ℝ)` reduces to `W_G = W(Σ)`, since `M` meets every component (RealSemisimpleLieGroups
    §2.3).
  - Finiteness of `ψ_Γ` for reductive `G` follows from the exponential volume growth of
    `K exp(B_R) K`.

  Neither was added to the text: no finding asks for it.
- Pass a's question for the author on 7.1: the cited remark rests on ReductiveGroupsPartII §RG2.2.1,
  now on its needs line. Which statement there gives the CAT(0) metric is for that roadmap's text; it
  was not changed here.

## Filed text

| Filed section | Where | Status |
|---|---|---|
| Proximal element | §3.1 | reworded: the `d = 1` case made explicit, as the filed parenthetical "a unique, algebraically simple eigenvalue of maximal modulus" reads; otherwise as the package carried it (corrected: REV-DESIGN-NonpositiveCurvatureAndDiscreteGroupsDictionary/F04) |
| Limit cone | §3.2 | same; Qui02 §II.2.5 added to the ray item |
| Growth indicator function | §3.3 | same; the cited bound's locator corrected to Qui02 Théorème IV.2.2 |
| Conformal density | §2.4 | reworded (as in the design); the last Check, not filed, corrected |
| Bowen–Margulis–Sullivan measure | §2.6 | corrected: REV-DESIGN-NonpositiveCurvatureAndDiscreteGroupsDictionary/F02 (as the package carried it); the cocompact remark, not filed, restated |
| Rank of a parabolic fixed point | §2.3 | corrected: REV-DESIGN-NonpositiveCurvatureAndDiscreteGroupsDictionary/F01 (as the package carried it); needs line only |
| Confined subgroup | §4.5 | same; hypotheses kept as filed, remark on the route added |
| Thickness of a chamber complex | §5.2 | same; needs line only |
| Euclidean Coxeter complex | §5.5 | reworded (as the package carried it); needs line only |
| Strongly transitive action on a building | §6.3 | same; needs line only |
| Apartment of a Euclidean building | §7.1 | reworded (as in the design); locator of `D` and needs line only |

## Beyond the filed text

Added in this repair:
- the sentence in the route of 4.5 that local compactness is not used, and the two Lean docstring
  sentences on the hypotheses;
- the `d = 1` clause of 3.1;
- the normalization and torsion-free hypotheses of the cocompact remark of 2.6;
- the Qui02 locators §II.2.5 (3.2) and Théorème IV.2.2 (3.3), and the KL97 locator §4.1.2, p. 150
  (7.1), all read in the cached texts.
