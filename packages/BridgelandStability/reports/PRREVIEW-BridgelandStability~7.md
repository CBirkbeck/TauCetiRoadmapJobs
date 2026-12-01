# Review of BridgelandStability (pull request #3351 at fbceb09)

**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review is repaired, and no finding remains. The calculation of the stability conditions on the bounded derived category of finite-dimensional vector spaces is now stated in `Suggested.lean`, it elaborates against the pinned libraries, and its formula agrees with §8.1 and with the action of `ℂ` of §5.2; the replacement argument for the wall theorem in §7.3 was recomputed and is correct. There is one small correction (two docstring sentences that the new theorem makes inexact) and no format note; for the humans, the licence remark and the unread source of the previous review stand.

## C01 — Two docstring sentences about `[IsTriangulated C]` no longer describe every headline in the file

The module docstring of `Suggested.lean` says (lines 39–41) "Every headline theorem but the action of `ℂ` assumes `[IsTriangulated C]`", and the docstring of `exists_complexAddAction` (line 206) says that it, "unlike the other headlines", assumes neither that nor finite generation of `Λ`. Both were written when the file had four theorems. The new `exists_homeomorph_stabilityCondition_fgModuleCat` is about one concrete category and has no such binder: its elaborated type has only `Field k`, `Small k`, `HasDerivedCategory (FGModuleCat k)` and essential smallness of `DerivedCategory.Bounded (FGModuleCat k)`. A reader comparing the sentence with the signature finds a hypothesis that is not there. It would be enough to say "every headline theorem about a general `C`" in the first sentence and "unlike the t-structure and deformation theorems" in the second.

## Previous findings

- R01 — repaired: `exists_homeomorph_stabilityCondition_fgModuleCat` (line 257) states `∃ e : ℂ ≃ₜ StabilityCondition …, ∀ l, (e l).Z 1 = I * exp(−π l I)`; the docstring's list of unstated headlines now names only §8.2.
- C01 — repaired: §7.3 now reads "Argue instead at a point `σ ∈ 𝒞` where `E` is semistable of phase `φ` … by continuity of `Z` this persists on a neighbourhood of `σ`."
- N01 — repaired: the References entry for Bayer now reads "Assumption 4.1, Lemmas 4.2, 4.4 and 5.1, §§3–7."

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| `exists_homeomorph_stabilityCondition_fgModuleCat` (§8.1) | `l = 0, 1, 2, i`; `v[k]`; uniqueness of `e` | `Z(1) = i, −i, i, e^{π}i`; `l = 0, 2` same `Z`, phases of `k` `1/2`, `−3/2`; `finrank(of k) = 1`, forward map is degree 0 | true; agrees with §5.2 (`e^{−iπλ}Z`, `P(φ + Re λ)`) and §8.1 bullets | none |
| the same, its topology | neighbourhoods of `λ·σ₀`; a ball about an arbitrary slicing `s` | `edist(s_λ, s_μ) = |Re λ − Re μ|`; `μ ↦ edist(s, s_μ)` is 1-Lipschitz in `Re μ`, so the ball is open in `ℂ` | the instance topology is that of `ℂ` | none |
| the same, its hypothesis | essential smallness in the universe of `k` | objects: finite sums of `k[n]`, countably many classes; Homs finite-dimensional over `k` | not vacuous | none |
| §7.3 openness of the semistable locus | `τ ∈ 𝒞` near `σ`, `A` the first `τ`-HN factor of `E`; `a ∝ v(E)`; `B` an arc | `A ⊂ E` in `σ.P((φ−1/2, φ+1/2])`, `m_τ(A) ≤ m_τ(E)`, `τ ∈ B`; needs `Im(τ.Z a/τ.Z E) > 0`, but `< 0` at `σ` persists, and `= 0` when proportional | true; no ball in `𝒞` used | none |
| §6.1 route, Bayer Lemma 4.2 | the source at Bayer2019 lines 276–282 | after a `GL⁺(2, ℝ)`-translate `Q = |Z|² − ‖p‖²`, norm of `−Q` on `ker Z`, under Assumption 4.1 | the locator supports the sentence at README line 613 | none |

The rows for the untouched statements stand as in the previous review, of `bad54a3`.

- Source locators read at the text this round: 2 (Bayer2019 Lemma 4.2, lines 276–282; BridgelandK3 Proposition 9.3 and its proof, lines 825–864). No sampled section other than through these falls in the changed passages.
- Library declarations opened at the pins: `TauCeti.AbelianK0.boundedDerivedK0Equiv` (`CategoryTheory/GrothendieckGroup/Derived/Basic.lean:320`, forward map: the object in degree zero), `TauCeti.AbelianK0.finrankEquiv` and `finrank_of` (`CategoryTheory/GrothendieckGroup/FiniteDimensionalVectorSpace.lean:231, 217`).
- Elaboration: `lake env lean` on `Suggested.lean` gives five warnings, all `declaration uses sorry` (lines 135, 208, 223, 237, 257); no `set_option`, no `lemma`, no line over 100 characters; imports `Mathlib` and three `TauCeti` modules, each used. `#check @exists_homeomorph_stabilityCondition_fgModuleCat`: binders `k`, `Field k`, `Small k`, `HasDerivedCategory (FGModuleCat k)`, `EssentiallySmall (DerivedCategory.Bounded (FGModuleCat k))`, as §8.1 and the docstring say.
- One-tactic probe on a copy (`simp`, `rfl`, `infer_instance`, `exact?`) of the new theorem: none closes it. It is not padding.
- Dependency check: `depcheck: 42 roadmaps, 348 edges, 0 problem(s)`; no UPWARD or CYCLE line. The change adds no supplier: both Tau Ceti declarations were already in §8.1's `*Needs:*` line and in the supplier contracts (README lines 878, 880).
- Automatic checks: all passed on this head. Files changed outside the folder: none.
- Pull request text read against this head: no sentence contradicted; the description does not enumerate the statements of `Suggested.lean`, so the added theorem leaves nothing unstated.

Overlap check: read StableInfinityCategories, PrestableInfinityCategories, GrothendieckEulerForms; nothing shared. The change adds no object: the new theorem is stated on this roadmap's own `StabilityCondition` and on two Tau Ceti declarations it cites.

Source independence: changed passages only; 3 passages compared with 2 sources (the new sentences of §7.3 against BridgelandK3 lines 836–864, the §6.1 sentence against Bayer2019 lines 276–282, the new docstring against both), none shared beyond formulas; largest share Bridgeland 2007, about 40 of about 85 citations; the arrangement was not compared again, since no layer was added, removed or reordered. Happel–Reiten–Smalø could not be read.

Research link: The headline is the deformation theorem of Bridgeland (2007, Theorem 1.2) in the effective form of Bayer–Macrì–Stellari (2016, Proposition A.5) and Bayer (2019, Theorem 1.2); Layer 7 is the wall-and-chamber input of Bridgeland's K3 paper (2008, §9). Rests on the README's references and the texts read.

## Not verifiable

- Happel–Reiten–Smalø, Chapter I, Proposition 2.1 (AMS Memoir 575): no legal copy; untouched by this change.
- That `DerivedCategory.Bounded (FGModuleCat k)` is essentially small is a hypothesis of the new theorem and a target of §8.1; it was checked by hand, not in Lean.

## Source issues

- **Gap** in BridgelandK3 at the proof of Proposition 9.3, p. 23 (arXiv v2): the source says a metric ball around `σ` lies in the chamber and shows it lies in the semistable locus; it should argue by finiteness of destabilising classes and continuity at `σ`, since a chamber of a compact set need contain no ball; affects the proof.

## For the human reviewers

- **Licence.** The Provenance section of the README names the author's own repository derived-alg-geo-lean (MIT/Apache-2.0) as a source for Layers 0–6; an earlier review found its `Slicing` structure to have the same axioms under different field names.
- **Not tested.** Happel–Reiten–Smalø (AMS Memoir 575) could not be read; its one locator (§7.1) was checked only through Huybrechts' notes.
