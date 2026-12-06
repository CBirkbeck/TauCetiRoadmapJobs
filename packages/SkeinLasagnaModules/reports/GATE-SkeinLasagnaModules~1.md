# GATE-SkeinLasagnaModules~1: answers to the review of 0e60f14

The review (CBirkbeck, of `0e60f14`) was answered by the author's commit `fbbc043` (kim-em's comment). Each point
below was checked against `fbbc043` and the sources. Where that repair was incomplete or added an
error, this round repairs it in commit `ca7d842`. File: `TauCetiRoadmap/SkeinLasagnaModules/README.md`
(line numbers at `ca7d842`) and `TauCetiRoadmap/SkeinLasagnaModules/Suggested.lean`.

## H01 (CBirkbeck) — applied

`fbbc043` removed `LasagnaSInvariant`, `LasagnaSInvariant.toFun_zero_le`, `H₂`, `H₂.map` (and
`FramedLink`, `BoundaryFramedLink` with their `empty`), so `Suggested.lean` now declares nothing. Its
docstring names the monotonicity and `s(X; 0) ≤ 0` (Ren–Willis, Corollaries 4.18–4.19) among the
targets that cannot be stated at the pins, because the Lee skein lasagna module and its generators are missing. README §7.4 (l. 790–798) keeps the
deduction in prose. No headline is statable at the pins. Every one needs `S₀^𝓗`, which needs a functorial link
homology on surfaces in abstract `S³ × [0, 1]`, and no carrier for these exists in the pinned Mathlib or Tau Ceti.
Stating nothing is therefore the required form.

## H02 (CBirkbeck) — applied differently

§1.1 now takes `e(Σ)` to be SurfacesInFourManifolds §3.2's `e(Σ; φ)` and cites §6.3 for additivity
(`fbbc043`). The scope section (l. 873–874) owns only `e(Σ) = w(L₁) − w(L₀)` in `S³ × [0, 1]`.
SurfacesInFourManifolds §3.2 gives the vanishing criterion componentwise ("`e(f; φ) = 0` on each
component exactly when `φ` extends"). The remark's paraphrase, and `fbbc043`'s "it vanishes exactly
when the boundary framings extend", drop that qualifier. That claim is false for two disjoint disks bounded by the split unlink
framed `+1`, `−1`: `e = 1 − 1 = 0`, yet neither framing extends.
This round makes three changes:
- l. 158–159 now reads "the boundary framings extend to a normal framing of `Σ` exactly when its
  value on each component of `Σ` is `0`", and that example is a new negative-control Check (l. 176–178).
- l. 156–157 adds "(for closed `Σ`, the normal Euler number of its §3.1)", because §3.2 assumes
  `∂Σ ≠ ∅` and the §1.3 bidegree formula uses `e(Σ)` for closed `Σ` too.
- The *Needs:* line and the supplier contract now cite §§3.1–3.2.

## H03 (CBirkbeck) — applied

l. 701–703: "(the action is by `A^{⊗n}`-module automorphisms … hence `±1` …)" → "(the square of each
generator acts by `A^{⊗n}`-module automorphisms of a rank-one module, hence by `±1`, and the sign is fixed by a cup)".
This matches the proof of Manolescu–Neithalath, Lemma 5.1, which works with `β(σᵢ²)` (MN20 line 586–597). No other
passage of the README makes the claim for `β(σᵢ)`.

## H04 (CBirkbeck) — applied

l. 244–247 derives strict monoidality over a field from the Künneth theorem and cites
Manolescu–Walker–Wedrich, opening paragraph of §4, which states it for `KhR_N` (MWW22 line 715–717).
The free complexes are stated in the proof of *Invariants of surfaces*, Theorem 2.2, not in the
theorem itself (MWW24 line 227–232), so this round changes the locator to "in the proof of … Theorem 2.2".

## H05 (CBirkbeck) — applied

l. 778–780 defines `s(X; L; α₊, α₋) := q(x_{α₊,α₋}) − 2α₊ · α₋` and `s(X; L; α) := s(X; L; α, 0)`,
as in Ren–Willis, Definition 4.10 (RW24 line 1289–1292). The new definition's domain `H₂^{L,×2}(X)` (§7.2) lacked
Ren–Willis's condition `ε_{i,±} ∈ {0, 1}` (§4.1, RW24 line 918–925). Without it, the unknot in `∂B⁴` has the
infinitely many double classes `(k∗, (1 − k)∗)`, against `dim KhR_Lee(U) = 2`. This round adds the
condition with its locator (l. 761–762) and that instance as a Check (l. 771–775).

## H06 (CBirkbeck) — applied

l. 795–798: "Deduce the last from the first and Theorem 4.11 (1) … by embedding a small ball" → "Deduce
the last from the monotonicity, applied to the inclusion of the empty manifold, and Theorem 4.11 (0),
`s(∅; ∅; 0) = 0`, as Ren–Willis do". This is the proof of Corollary 4.19 (RW24 line 1393–1394). It needs
no nonemptiness, and the statement now reads "for every compact oriented `X`".

## H07 (CBirkbeck) — applied

l. 633–636 defines `(α, η)` and `ηᵣ` from Manolescu–Walker–Wedrich (8) and the paragraph after it
(MWW22 line 365–377). The text matches the source, including the cable `K(r − α⁻, r + α⁺)`. This round
changes "image … under the exact sequence (8)" to "under the first map of the exact sequence (8)".

## H08 (CBirkbeck) — applied

`FramedLink`, `BoundaryFramedLink` and their `empty` are removed. Conventions 3 (l. 93–100)
describes framings in prose and takes the underlying boundary link as
`TauCeti.SmoothLinkEmbedding (𝓡 3) ((𝓡∂ 4).boundary W) n`. This type checks at the pin, because
`TauCeti.boundaryChartedSpace` puts a `ChartedSpace (EuclideanSpace ℝ (Fin 3))` on
`(𝓡∂ (3 + 1)).boundary W` (`TauCeti/Geometry/Manifold/Boundary/Charts.lean`, l. 195). It is the
form SurfacesInFourManifolds §6.1 uses.

## H09 (CBirkbeck) — applied

The §7.4 *Needs:* now reads "GeometricTopology §1.7 (genus of compact surfaces)". §1.7 on main defines the
genus as `(2 − χ − b)/2`, and SurfacesInFourManifolds' scope section assigns "compact surfaces and their
genus" to GeometricTopology. The supplier contract lists §1.7 (l. 993). SurfacesInFourManifolds
§3.3 gives classes only in `H₂(W)` and `H₂(W, ∂W)`, but §7.4 needs `[S] ∈ H₂(X, L)`. This round therefore adds §6.1
(relative classes of surfaces bounded by a link), l. 801–802.

## H10 (CBirkbeck) — applied

l. 858–862: "are the subject of a future roadmap. Contributors should not attempt them from this
roadmap." → "lie outside this roadmap."

## H11 (CBirkbeck) — answered

On 2026-12-06 the arXiv abstract page of 2402.10452 shows versions v1–v3 (v3 of 2025-12-18) and no
journal reference. The README cites v3 and uses its numbering, which is the text the locators were
checked against. No change.

## H12 (CBirkbeck) — answered

The misprint in Manolescu–Walker–Wedrich, Remark 3.9 (`A_N`, MWW22 line 584) does not reach the README. §6.2
(l. 712–713) states the quotient as `(A₀ − 1, A₁, …, A_{N−1})`. No change.

## H13 (CBirkbeck) — answered

The README also does not repeat the misprint in Example 3.8 (`A_{n−1}`, MWW22 line 571). §6.2 (l. 711)
writes `A₁ = ⋯ = A_{N−1} = 0`. No change.

## H14 (CBirkbeck) — answered

The README does not use Manolescu–Neithalath (6). §1.3 cites Ren–Willis (9) and BHPW for
`Kh^{h, −q−w(L)}(mL)`, and Conventions 6 uses `q = −j − (N − 1)w`. The `n`-framed unknot at `N = 2` agrees: `1` sits in
`q = −1 − n`, and `−q − w = 1 + n − n = 1` is its Khovanov degree. MN's `−q − 2w` would give `1 − n`.
No change.

## H15 (CBirkbeck) — answered

§6.3 (l. 729–731) already states Manolescu–Neithalath, Proposition 3.8 "with `KhR₂` in place of
`Kh` (Ren–Willis, Proposition 2.10 and footnote 10)" (RW24 line 668). No change.

## H16 (kim-em) — answered

Every fix the comment lists is present at `fbbc043` and is checked above (H01–H10). Two of those
repairs needed more:
- The F02 repair asserted a vanishing criterion that fails for disconnected surfaces and left
  `e(Σ)` undefined for closed `Σ` (H02).
- The C02 repair rests on a double-class definition that lacked `ε_{i,±} ∈ {0, 1}` (H05).

The C01, C04 and C06 locators were also tightened (H04, H07, H09). All of this is in `ca7d842`.

## Adversarial pass on the statements changed in `fbbc043` and `ca7d842`

| Statement | Instances | Values computed | Result | Change |
|---|---|---|---|---|
| §1.1 `e(Σ) = w(L₁) − w(L₀)` | `n`-framed unknot disk from `∅`; product `L × I`; closed `Σ` | `e = n`, `w = n`; `e = 0` (product framing extends), `w − w = 0`; `H₂(S³ × I) = 0` so `e = 0 = w(∅) − w(∅)` | holds | closed case given its definition (§3.1) |
| §1.1 vanishing criterion | split unlink framed `+1`, `−1`, two disks | `e = 1 + (−1) = 0`, `w = 1 − 1 + 0 = 0`; `±1` framings do not extend over a disk | total-`e` "iff" false; componentwise true | reworded; Check added |
| §1.1 direction (pre-existing Check) | `e = w(L₀) − w(L₁)` variant | gives `−n` | excluded | none |
| §1.3 bidegree `(0, (1 − N)(χ + e))` | `j`-degree `(N − 1)χ`, `q = −j − (N − 1)w` | `q₁ − q₀ = (1 − N)χ + (1 − N)(w₁ − w₀)` | agrees with `e = w₁ − w₀` | none |
| §1.3 strict monoidality | over `ℤ`; over `𝔽_p` | Tor terms for split links over `ℤ` (Check, l. 586); Künneth over a field for free complexes | field only, as stated | locator |
| §5.2 `(α, η)`, `ηᵣ` | `n = 0`; `W = B⁴`, `K` the `0`-framed unknot | `ℕ⁰` is one point, `ηᵣ = η`, module `S₀(W; L, η)` (Check, l. 651); `H₂^{L'}(B⁴)` a single class, so `ηᵣ` is unique | holds | wording |
| §6.2 Lemma 5.1 sketch | `n = 2` unlink | `β(σ₁)(X ⊗ 1) = ±(1 ⊗ X)`, not `A ⊗ A`-linear; `β(σ₁²) = id` | squares only | (fixed in `fbbc043`) |
| §7.2 double classes | unknot in `∂B⁴` | `H₂(B⁴, U) ≅ ℤ`; `{(∗, 0), (0, ∗)}`, 2 classes = `dim KhR_Lee(U)`; integer `ε` gives `(k∗, (1 − k)∗)`, infinitely many | needs `ε ∈ {0, 1}` | condition and Check added |
| §7.3 `s(X; L; α₊, α₋)` | `(B⁴, U)`; positive Hopf link split `K₁ | K₂` | `s(∗, 0) = q(a) = 1 = s(0, ∗) = q(b)` (Thm 4.11(2)); parity `1 ≡ 0 + #L = 1`; Hopf `α₊ · α₋ = lk = 1`, homological degree `−2` | holds | (fixed in `fbbc043`) |
| §7.4 `s(X; 0) ≤ 0` via `∅ ⊂ X` | `X = ∅`, `S⁴`, `B⁴` with `L = ∅` | `s(∅; 0) = q([∅]) = 0`; `s(S⁴; 0) = 0`; `s(B⁴; ∅) = s_gl2(∅) + 1 = (0 − 1) + 1 = 0` | holds, no nonemptiness needed | none |
| Conventions 3 boundary links | `n = 0`; closed `W` | `Fin 0` family is the unique empty link; closed `W` modelled on `𝓡 4` has no boundary link, only `L = ∅` | holds | none |
| `Suggested.lean` docstring | the added Corollaries 4.18–4.19 | both mention `s`, defined from `q` on `S₀^{Lee}`, which has no carrier at the pin | not statable, as said | none |

`#check` comparison: `Suggested.lean` has no declarations, so there was nothing to elaborate or compare.
Ownership: this round adds no construction. The relative normal Euler number is now consumed from
SurfacesInFourManifolds §§3.1–3.2, 6.3 (open roadmap pull request, new folder). That roadmap lists this roadmap only as a downstream consumer.
Sources: Ren–Willis v3, Manolescu–Neithalath v2, Manolescu–Walker–Wedrich v2, Morrison–Walker–Wedrich
v3 (*Invariants of surfaces*) and Morrison–Walker–Wedrich v3 were read from arXiv. The roadmap folder
has no `sources.toml`, and this job does not edit one. No text was missing and no
`needs-references.toml` was written. No suspicious passage was found in the review text.

## Build and gate

- `lake build TauCetiRoadmap.SkeinLasagnaModules.Suggested`: `Build completed successfully (18239 jobs).`
- Gate after commit `ca7d842`: `gate SkeinLasagnaModules: set_option=0 blob=0 latex=0 tex=0 prnum=0
  sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 mathlib-subimports=0
  no-import-mathlib=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0
  empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=1 metadata=0
  stray-files=0 dirty=0 outside-folder=0 source-material=0 FAIL`, with
  `depcheck: NOT IN ORDER: SkeinLasagnaModules (insert it after its last supplier)`.
- Dependency check: `NOT IN ORDER: SkeinLasagnaModules (insert it after its last supplier)`, then
  `depcheck: 50 roadmaps, 245 edges, 1 problem(s)`. There is no UPWARD and no CYCLE line. The roadmap is at the design
  stage and not yet in the merge order, which is not a defect. This is the gate's only failing check.
- `roadmaps resolve`: no cross-roadmap citation or Lean name found nowhere.
