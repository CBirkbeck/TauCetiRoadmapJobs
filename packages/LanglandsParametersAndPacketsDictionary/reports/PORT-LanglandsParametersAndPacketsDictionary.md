# PORT-LanglandsParametersAndPacketsDictionary

- **Branch:** `roadmap/langlands-parameters-and-packets-dictionary`, from `e9a7cf5` (main plus the
  worker's supplier-additions commit).
- **Head commit:** `1664d81a7` — `LanglandsParametersAndPacketsDictionary: roadmap (README, Suggested.lean, metadata)`.
- **Files:** `TauCetiRoadmap/LanglandsParametersAndPacketsDictionary/{README.md,Suggested.lean,metadata.toml}`.
  Nothing outside the folder was edited by the port.

## Checks

- **Build** (`lake build TauCetiRoadmap.LanglandsParametersAndPacketsDictionary.Suggested`):
  `Build completed successfully (7682 jobs).` — **0 warnings**. The file declares nothing, so it
  has no `sorry` either.
- **Gate:** `gate LanglandsParametersAndPacketsDictionary: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 OK`.
  The first run, before the commit, failed only on `dirty=1` (the folder was not yet committed).
- **Dependency check** (`gate --depcheck … --movable`), full output:

  ```
  depcheck: 25 roadmaps, 109 edges, 0 problem(s)
  ```

  There is no UPWARD, CYCLE or `moved:` line. Every supplier is on main (checked: all 18 roadmaps
  the README cites are folders under `TauCetiRoadmap/`).
- **`roadmaps resolve`** on the ported README: one lead,
  `AutomorphicLFunctionsAndLocalFactors §AL.4.1.3` ("checked main (7466abf)"). It is a false
  positive. The tool looks at main before the worker's commit `e9a7cf5`, which adds that section,
  and the section is present on this branch (`TauCetiRoadmap/AutomorphicLFunctionsAndLocalFactors/README.md`
  line 2116, `#### AL.4.1.3 Signs of conjugate self-dual cuspidal representations`). No Lean
  names were reported.
- **`#check` scratch:** `Suggested.lean` has no declaration, so there are no elaborated signatures
  to compare. Instead, before writing the final file, I temporarily put
  `#check @name` for **every library declaration the README and the docstring name** into
  `Suggested.lean` and built it once. Those are the 27 `TauCeti.*` names and the Mathlib names
  `continuousCohomology`, `Matrix.SpecialLinearGroup`, `ContinuousMonoidHom` and
  `TopologicalAbelianization`. Every name elaborated at the pins. `SemidirectProduct` failed only
  because its module was not in that scratch header; `Mathlib/GroupTheory/SemidirectProduct.lean`
  exists at the pin. Two attributions checked there:
  - `TauCeti.ClassFieldTheory.weilArtinMap` carries no `CharZero` hypothesis, so it is available
    in every characteristic, as §0.1 says.
  - `localWeilArtinEquiv` is in a `[CharZero K]` section, so it holds in characteristic 0 only, as
    the contracts say.

  The final `Suggested.lean` is byte-identical to the package's.

## Draft pull request body

This roadmap builds the common vocabulary in which research papers on the local and global
Langlands programme state their theorems, for a connected reductive group over a local field of
any characteristic, archimedean or not. It covers:
- the Weil group with its norm, and the complex L-group with its semisimple elements;
- the identification of L-groups along inner twists, and the three rigidifications papers use
  (pure, extended pure, and Kaletha's rigid inner twists with the cohomology of his profinite
  group u);
- parabolic subgroups of the L-group and relevance;
- L-parameters in both their `W_F × SL₂(ℂ)` and Weil–Deligne forms, with coefficient-general Weil
  and Galois parameters;
- centralizers, the four component groups and (essential) temperedness;
- Whittaker data, local Langlands assignments, L-packets and Whittaker-normalized enhancements as
  data subject to stated axioms;
- local Arthur parameters, and the formal global Arthur parameters of quasi-split classical groups
  with their localizations.

Its headline theorems are:
- the Weil–Deligne comparison, a bijection on `Ĝ(ℂ)`-classes that respects relevance;
- the vanishing of `H¹(Γ, u)` and the computation of `H²(Γ, u)`, which make rigid inner twists
  canonical;
- the characterization of essentially tempered parameters as the central twists of tempered ones.

Papers across the Tau Ceti roadmaps already use this vocabulary (refined local Langlands
conjectures, Kottwitz's conjecture for local shtuka spaces, Arthur's and Mok's classifications),
but until now only narrower forms existed (split groups, p-adic fields of characteristic 0, or
`GLₙ`). This roadmap gives each notion once, at the generality the papers use, with Checks that
pin every sign and normalization. It builds on:
- ReductiveGroupsPartII for the dual group and the L-group;
- ReductiveGroups for inner twists over an arbitrary field;
- EndoscopicTransferAndUnitaryTraceComparison for nonabelian Galois cohomology and Kottwitz's map;
- BunGAndNewtonStrata for `B(G)`.

It constructs no correspondence and asserts no conjecture.

## Roadmaps this one depends on that are still pull requests

None. Every supplier is on main. The two sections this roadmap needs from suppliers are its own
supplier additions in this pull request:
- ReductiveGroups §9D.10 (*Inner twists over an arbitrary field*);
- AutomorphicLFunctionsAndLocalFactors §AL.4.1.3 (*Signs of conjugate self-dual cuspidal
  representations*).

**Two adders of one id.** The open revision of ReductiveGroups (#3027) adds a different
"9D.10 Unitary groups of Hermitian spaces" to the same layer. The second of the two to merge
renumbers its addition and its citations. This roadmap cites ReductiveGroups §9D.10 in §§1.1,
1.2, 1.7, the Dependencies of Layer 1, Scope and ownership, and the ReductiveGroups contract.
It does not depend on #3027, because the 9D.10 it cites is its own addition. (The overlaps tool
lists §9D.10 under "only an open revision defines"; that lead is false for the same reason.)

## What moved from the Lean to the README

Nothing. The package's `Suggested.lean` already met the Lean form: it declares nothing. Its
module docstring names the three headline theorems (README §§1.6, 3.2 and 4.2) and the carrier
each lacks at the pins:
- the L-group `ᴸG = Ĝ ⋊ W_F` with its dual group, centre, adjoint quotient, Lie algebra and
  algebraic `SL₂`-homomorphisms;
- Kaletha's group u as a topological Γ-module.

I confirmed at the pins that neither Tau Ceti nor Mathlib has a Langlands dual group or L-group
of a general reductive group. I grepped Tau Ceti for `LanglandsDual`, `leviDual`, `WeilLGroup`
and "Langlands dual": no matches. The `GLₙ` special cases would be stand-ins and stay unstated.
The imports (three modules, all at the pins) are unchanged.

## Supplier replacements and duplication removals

The duplication sweep compared objects against main and the open roadmap pull requests
(`roadmaps grep` for rigid, extended pure and pure inner twists; Whittaker data; relevance;
L-packets; enhancements; essential temperedness; the Weil–Deligne form and Jacobson–Morozov;
L-parameter, `S_φ`, `Ψ⁺` and Arthur-parameter definitions). Results:

- **Whittaker data over nonarchimedean fields** are SmoothRepresentationsOfLocalGroups SR.2.3's
  (*whittaker-functionals*: generic characters, Whittaker data, Whittaker functionals, and "the
  genericity depends only on the T(F)-orbit of ψ").
  - §5.1's bullet "Genericity depends only on the Whittaker datum" now cites SR.2.3 for
    nonarchimedean F, and gives the archimedean argument itself (`λ ↦ λ ∘ π(g⁻¹)`).
  - Scope and ownership lists SR.2.3 as the owner, and §5.1's ownership now reads "Whittaker data
    as conjugacy classes over every local field, with genericity over archimedean fields".
  - No statement was deleted: SR.2.3 was already in §5.1's *Needs:*.
- **LanglandsParameterStacks §1.15** (the ℓ-adic Weil–Deligne comparison by Grothendieck's
  monodromy) is a different statement from §3.2 (the complex comparison of the `SL₂(ℂ)` factor
  with N, by Jacobson–Morozov). It is now named in Scope and ownership, with one clause on how
  §3.2 differs. Nothing was removed.
- **Checked and found distinct:**
  - EndoscopicTransferAndUnitaryTraceComparison uses extended pure inner twists in §§11.2–11.4
    and cites Kaletha for `H¹`, but defines neither those twists nor rigid inner twists.
  - ExcursionOperatorsAndSpectralActionPartII uses `G*_b` (BunGAndNewtonStrata's `J_b`).
  - GanGrossPrasadUnitaryGroups uses unitary-specific component groups.
  - LocalLanglandsCorrespondenceForG2 is about `G₂` and `Spin₇` only.
  - ModularityAndLanglandsExtensions §3.8 (discrete parameters of Sp/SO) is the narrower form
    already recorded as an agreement Check.
  - ReductiveGroupsPartII §RG2.5.2 has `LLevi` but no parabolic subsets of the L-group and no
    relevance.
  - Of the open pull requests whose files the brief gives, only RepresentationTheory (#1146)
    mentions "inner twist", and only as a twist of a spin representation, unrelated. The
    OrthogonalSpinGroups and GlobalNumberFields heads hold no such folder.
- **Contracts:** EndoscopicTransferAndUnitaryTraceComparison §1.6 was listed as consumed but no
  section uses it. It is now only a deferral in Scope ("a special case"). The combined subsections
  "From the other suppliers", "ArithmeticGaloisDuality and ClassFieldTheory" and
  "SmoothRepresentationsOfLocalGroups and AutomorphicFormsOnReductiveGroups" are split into one
  `### From TauCetiRoadmap.<X>` per supplier, each saying where it is used.
- **README and Lean agreement:** the docstring names three pinned declarations the README did
  not: `TauCeti.zHat`, `TauCeti.NormTorus.diagonalRootsOfUnity` and Mathlib's
  `continuousCohomology`. They are added to §1.6's *Needs:* and to the Mathlib and Tau Ceti
  contracts.

Ownership: this roadmap owns its Layers 0–7, as Scope and ownership says. No roadmap on main or
in the open pull requests the brief gives owns the rigidifications, Kaletha's u, relevance, the
four component groups, the assignment/packet/enhancement axioms, or Arthur parameters for a
general G. No declaration of `Suggested.lean` carries another roadmap's name, since it declares
nothing.

## Review remarks applied (REV-PKG~2, accepted review)

The red-team repairs (FIX-RT~1, FIX-RT~2) had already applied C03 and N01. C01, C02 and C04 were
still open in the package and are applied here. Each was checked against the cached text:

| item | change | evidence |
|---|---|---|
| C01 | §0.2: "Haines, §4, p. 9, and Remark 4.0.2, p. 10" → "Haines, §4, p. 9, for the Weil–Deligne group, and §5.1, p. 10, for `ι_F`"; §6.1: "Mok, §2.2, p. 10" → "Mok, §2.2, (2.2.9)–(2.2.10), pp. 14–15" | `haines-stable-bernstein` line 378 (page 10 marker), line 410 (`w ↦ (w, diag(|w|^{1/2}, |w|^{−1/2}))` in §5.1); `mok-unitary` line 551 ((2.2.9), p. 14), lines 556–558 (`Ψ⁺`), line 579 ((2.2.10), p. 15) |
| C02 | §1.5 now says it is the archimedean analogue of Kaletha, *Rigid inner forms vs isocrystals*, §4, p. 12 (made over p-adic fields), with Kottwitz's algebraic 1-cocycles, §§2.3–2.6, pp. 8–9 | `kaletha-rigid-isocrystals` line 185 ("F will denote a p-adic field"); `kottwitz-bg-all-fields` lines 343, 365, 375, 386 (§§2.3–2.6 on pp. 8–9) |
| C04 | §7.2 Check: "The multiplicity-free self-dual parameters … are the discrete parameters" → "the parameters of `Ψ₂(G)` are the discrete parameters of ModularityAndLanglandsExtensions §3.8 …", with the counterexample `μ ⊞ μ^∨` for split `SO_{2n}` | M&LE §3.8 requires self-dual constituents of Ĝ's parity; EndoscopicTransferAndUnitaryTraceComparison §11.0e requires conjugate-self-dual constituents with the prescribed sign |

The review's two questions for the author (a primary Shahidi locator for the unitary Siegel
parabolic; Arthur 1989 §6 as a second locator for §2.1) are not corrections and were not acted
on. The settled C06 (the two adders of 9D.10) is reported above.

## Fixes from the final upstream read

Each fix is a sentence a mathematician would flag:
1. §5.1 claimed "Genericity depends only on the Whittaker datum" for every local field with no
   argument, while the nonarchimedean case is SR.2.3's. It now cites SR.2.3 there and gives the
   archimedean argument.
2. The ReductiveGroups and EndoscopicTransferAndUnitaryTraceComparison contracts listed
   Endoscopic §1.6 as consumed although nothing uses it; removed from the contract.
3. §7.2's agreement Check named a set larger than the discrete parameters (C04, above).
4. §1.5 attributed an archimedean definition to a p-adic paper (C02, above).

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.1 | SmoothRepresentationsOfLocalGroups SR.2.3 (*whittaker-functionals*) | yes (main, line 1867) | yes | "Whittaker data (B, ψ) are acted on by T(F) and conjugation, and genericity depends only on the T(F)-orbit of ψ"; quasi-split G over a nonarchimedean F |
| 7.2 (Check) | ModularityAndLanglandsExtensions §3.8 | yes (main, line 1464) | yes | `Ψ₂(G)` for Sp, split SO odd, quasi-split SO even: self-dual constituents, distinct, parity of Ĝ, `∏ω^{b_i} = η_G` |
| 7.2 (Check) | EndoscopicTransferAndUnitaryTraceComparison §11.0e | yes (main, line 4257) | yes | discrete global parameters of quasi-split unitary groups: conjugate-self-dual cuspidal constituents, prescribed sign, distinct pairs |
| Scope | LanglandsParameterStacks §1.15 | yes (main) | yes | `Z¹(W_E, Ĥ)_{ℚ_ℓ} ≅ Par_WD` by `exp(xN)` on tame inertia |
| Scope | SmoothRepresentationsOfLocalGroups SR.2.3 | yes | yes | as above |
| 1.6 | Tau Ceti `TauCeti.NormTorus.diagonalRootsOfUnity`, `TauCeti.zHat`; Mathlib `continuousCohomology` | yes (pins, `#check`) | yes | the diagonal `μ_n(R) ⊂ μ_n(k' ⊗ R)`; `ℤ̂` as a profinite group; `continuousCohomology k G n` |
| 1.1, 1.2, 1.7 | ReductiveGroups §9D.10 | yes (this branch, line 5816) | yes | inner twists over any field, equivalence, `H¹(F, G_ad)`, composition, quasi-split inner form |
| 7.2 | AutomorphicLFunctionsAndLocalFactors §AL.4.1.3 | yes (this branch, line 2116) | yes | (iii): exactly one of `L^S(s, μ, As^±)` has a (simple) pole at `s = 1`, independent of S; names conjugate orthogonal/symplectic |

Every other cross-roadmap citation of the README was also resolved against main (ReductiveGroupsPartII
§§RG2.1.1, RG2.1.2, RG2.1.5, RG2.5.1, RG2.5.2 with their *labels*; ReductiveGroups §§3.1, 3.3, 3.5,
4.1, 4.3, 7.1–7.3, 9B.6, 9D.1; FlagVarieties §§2.2, 3.1, 3.2; ModularCurves §0.5; Endoscopic
§§1.1, 1.2, 1.6, 1.9, 1.11, 11.0d, 11.0e, 11.0g, 11.0h, 11.4; AutomorphicLFunctionsAndLocalFactors
§§AL.R.4, AL.3.3.8, AL.3.6.1, AL.3.6.3, AL.3.7.2, AL.4.1.1, AL.4.1.2; BunGAndNewtonStrata §§0.6,
1.11, 1.12, 1.13, 1.18, 1.44; ArithmeticGaloisDuality §§R02.1.2, R02.1.5, R02.4.2; ClassFieldTheory
Layers 5, 8, 9; ProfiniteCohomology Layer 7; NilpotentOrbits Layer 2; SmoothRepresentationsOfLocalGroups
SR.0.4, SR.5.2; AutomorphicFormsOnReductiveGroups §§2.4–2.7, 3.2, 4.2; LanglandsParameterStacks
§§0.1, 0.2, 1.13, 2.5; ModularityAndLanglandsExtensions §§3.4, 3.13, 3.17, 5.3;
ExceptionalThetaCorrespondencesForG2 §§0.7, 0.8). The named labels and names
(`WeilLGroup`, `LLevi`, `galoisActionOnPoints_finite`, `galoisAction_unitary`, `IrrAdmissible`,
`recGL`, `HasWhittakerModel`) all occur in the supplier READMEs.

## Adversarial mathematics pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions, norm on `W_F` | `ℚ₃`, `ϖ = 3`; `W_ℝ` at `2`, `j`, `j·2` | `‖Art(3)‖ = 3^{v(3)} = 3`, `|3|_3 = 1/3`; `N(2) = 4`, `N(j) = −1`, `|N(j·2)| = 4` | holds | none |
| Conventions, arithmetic global normalization at ∞ | principal idele `2 ∈ ℚˣ` | norms `2` (p = 2), `1` (odd p), `1/2` (∞): product 1; mixed rule gives `2·2 = 4` | holds | none |
| §0.2 `Ad(d(w)) e = ‖w‖ e` | `q = 3`, arithmetic Fr | `d = diag(√3, 1/√3)`, `Ad(d)e = (√3)²e = 3e`; opposite `d` gives `e/3` | holds | locator (C01) |
| §0.3 U(1) Check | `ℂ/ℝ` | `Ĝ = ℂˣ`, `j: z ↦ z⁻¹`, `(1,j)(z,1)(1,j)⁻¹ = (z⁻¹,1) ≠ (z,1)` for `z² ≠ 1` | not a product | none |
| §0.4 independence of K | `K ⊂ K'`, kernel `Gal(K'/K)` | unipotent part maps to 1, lies in a finite kernel, so has finite order, so is 1 | holds | none |
| §0.4 Check | `GL₂`, `([[1,1],[0,1]], Fr)`; `(1, w)` | Jordan part `[[1,1],[0,1]] ≠ 1`; `(1, w̄)` has order `|⟨w̄⟩| < ∞` in `Gal(K/F)` | holds | none |
| §1.1 Check `G_m` | `ψ = id`, `ψ' = f = inv` | `ψ'⁻¹∘f∘ψ = id`; `Ψ₀(ψ') = (−1)·(+1) = −1` | holds | none |
| §1.1 Check `GL₃` | `ψ' = ᵗ(·)⁻¹` | `diag(t₁,t₂,t₃) ↦ diag(t₁⁻¹,t₂⁻¹,t₃⁻¹)`, then `w₀`: `(a,b,c) ↦ (−c,−b,−a)` | holds | none |
| §1.2 Checks | `GL₂`, `SL₂` p-adic; `PGL₂`; `U(1)/ℝ` | `H¹(F,GL₂) = 1` (Hilbert 90), `H¹(F,SL₂) = 1` (Kneser); `|H¹(F,PGL₂)| = 2`, `G = G_ad`; `H¹(ℝ,U(1)) = {z: zz̄⁻¹=1}/{ww̄} = ℝˣ/ℝ_{>0} = ℤ/2` | holds | none |
| §1.3 σ-fixed isomorphism | `b₂ = g b₁ σ(g)⁻¹` | `σ(ψ₂Ad(g)ψ₁⁻¹) = ψ₂Ad(b₂σ(g)b₁⁻¹)ψ₁⁻¹ = ψ₂Ad(g)ψ₁⁻¹` | holds | none |
| §1.3 Check `G_m/ℚ₃` | `b₁ = 1`, `b₂ = 4` | `v(4) = 0`; over `F_n`: `N(gσ(g)⁻¹) = 1 ≠ 4ⁿ` | `F̆` needed | none |
| §1.3 Check `SL₂/𝔽₂((t))` | centre `μ₂` | `x² − 1 = (x−1)²`, one point; `|H¹(F,PGL₂)| = |Br(F)[2]| = 2`, `|B(SL₂)_basic| = |π₁(SL₂)_Γ| = 1` | "torus" needed | none |
| §1.3 Check non-decent b | `GL₂/ℚ_p`, `b = [[1,1],[0,1]]`, n = 1, 2, 3 | `bⁿ = [[1,n],[0,1]]` not central | no triple | none |
| §1.4 Check `G_m/ℝ` | `ν = z^m`, m = 1, 2 | `x(j)σ(x(j)) = |x(j)|² > 0` vs `ν(−1) = −1, +1` | only even m | none |
| §1.4 Checks `U(1)`, `GL₂/ℝ` | `X_*(U(1)) = ℤ`, σ = −1; `J = [[0,1],[−1,0]]` | coinvariants `ℤ/2`, `ν = −ν ⇒ ν = 0`; `J·J̄ = J² = −I = ν(−1)` | holds | none |
| §1.5 attribution | Kaletha isocrystals §2 | "F will denote a p-adic field" | source is p-adic only | text (C02) |
| §1.6 `H²(Γ, u_{E/F,n})` | p-adic, `E/F` quadratic, n = 2, 4 | `coker(ℤ/n →^{×[E:F]} ℤ/n) = ℤ/(n,[E:F])`: `ℤ/2`, `ℤ/2` | holds | none |
| §1.6 Checks | `Z = μ₂`, `[E:F]` even; `F = ℂ` | norm `= ×[E:F] = 0` on `ℤ/2`; `u_{ℂ/ℂ,n} = μ_n/μ_n = 1` | holds | Needs gains the pinned names |
| §1.7 Checks | `SL₂`, `Z = μ₂`, p-adic and `ℝ` | p-adic: `1 → 1 → H¹ → ℤ/2`, 2 elements onto `|H¹(F,PGL₂)| = 2`; `ℝ`: 1 + `|H¹(ℝ,SU(2))| = 2` = 3 elements | holds | none |
| §1.8 Checks | `SU(2)/ℝ`, `Z = 1`; `U(1)/ℝ` | `Ĝ = PGL₂(ℂ)`, `Z = 1`, `|H¹| = 2` ({±1} in T mod W), `H¹_sc` a point; `Z(Ĝ)^Γ = {z: z⁻¹ = z} = {±1}`, `Z(Ĝ̄) = ℂˣ` connected | left kernel nontrivial over `ℝ` | none |
| §1.9 Checks | `GL₂`, `b = [[0,1],[ϖ,0]]`; `PGL₂` | `κ = v(det b) = v(−ϖ) = 1 ∈ ℤ`; `Z(SL₂(ℂ)) = μ₂` | holds | none |
| §2.2 Check unitary group in three variables | `Ĝ = GL₃`, swap of `α₁, α₂` | Galois-stable J: `∅`, `{α₁,α₂}` | 2 standard parabolics | none |
| §2.3 / §2.4 Checks | `D^×` | split torus = centre, no proper rational parabolic; `T̂ × W_F` is a Levi of `B̂ × W_F` | holds | none |
| §3.1 Checks | `GL₁/ℝ`; `GL₂`, `φ(Fr) = [[1,1],[0,1]]` | `W_ℝ^ab ≅ ℝˣ` via N; Jordan unipotent part nontrivial | holds | none |
| §3.2 principal parameter | `GLₙ`, n = 2, 3 | `ρ = Sym^{n−1}(d(w))`: n = 3 gives `(‖w‖, 1, ‖w‖⁻¹)`; `special 3 ⊗ ‖·‖⁻¹` gives `‖·‖^{0−1}, ‖·‖^{1−1}, ‖·‖^{2−1}`, the same set | holds | none |
| §3.2 `q = 3`, n = 2 | `ρ(Fr) = diag(√3, 1/√3)`, `N = E₁₂` | `Ad(ρ(Fr))E₁₂ = 3E₁₂`; geometric σ: `‖σ‖ = 1/3`, `Ad N = N/3` (LanglandsParameterStacks §1.13: `q^{−1}N`) | agree | none |
| §4.1 Klein-four Check | `SL₂`, p odd, `V ⊂ SO₃(ℂ)` | centralizer of the diagonal V in `SO₃` = V; preimage in `SL₂(ℂ)` = `Q₈`: 4 characters + one 2-dimensional | holds | none |
| §4.1 `GL₂`, `Z = μ₂` | `GL₂/μ₂ → PGL₂ × G_m`, `g ↦ (ḡ, det g)` | kernel `{z: z² = 1}`; `Ĝ̄ = SL₂ × ℂˣ → GL₂`, kernel `±(1,1)`; `S⁺_φ = μ₂ × ℂˣ` | `π₀ = μ₂` | none |
| §4.1 `PGL₃`, `SL₃` | principal parameter | `S_φ = Z(SL₃) = μ₃`, `S̄_φ = μ₃/μ₃ = 1`; `PGL₃(ℂ)`: trivial | holds | none |
| §4.2 Checks | `GL₂`, `χ‖·‖^s ⊕ χ‖·‖^{−s}`, s ≠ 0 | image in `PGL₂`: `diag(q^{2sn}, 1)` unbounded | not essentially tempered | none |
| §5.1 Check `SL₂` | `ℚ_p` (p odd), `ℝ`, `ℂ` | `Ad(diag(t,t⁻¹))`: `a ↦ t²a`; `|Fˣ/Fˣ²| = 4, 2, 1`; stabilizer `{t² = 1} = {±1}` | holds | none |
| §5.1 archimedean genericity | `g ∈ G(F)`, `λ` a ϑ-functional | `λ(π(g⁻¹)π(u')v) = λ(π(g⁻¹u'g)π(g⁻¹)v) = ϑ(g⁻¹u'g)·λ(π(g⁻¹)v)` | holds | sentence added |
| §5.3 `GLₙ` type (c) | `S_φ = ∏ GL_{m_i}`, multiplicities `d_i`, `e = gcd(d_i)` | components of `S_φ ∩ SLₙ` detected in `μ_e`; scalar `λ ∈ μ_n` maps to `λ^{n/e}`, onto `μ_e` | `Z(Ĝ)^Γ → S♮_φ` onto | none |
| §6.1 Check `GLₙ` | ψ trivial on `L_F`, irreducible on the second `SL₂`, n = 2 | `φ_ψ = ‖·‖^{1/2} ⊕ ‖·‖^{−1/2}`; trivial rep of `GL₂`: `|·|^{±1/2}∘Art⁻¹ = ‖·‖^{∓1/2}` | same set | locator (C01) |
| §6.2 Check `SO₂` | `χ` with `χ² ≠ 1`, `χ² = 1` | outer automorphism `χ ↦ χ⁻¹`; classes differ iff `χ ≠ χ⁻¹` | holds | none |
| §7.1 Checks | `N = 1`; `μ ⊞ μ^∨ ⊞ 1` | unitary case `χ = (χ^c)⁻¹`: `χ = θ/θ^c` satisfies it for every Hecke character θ of E and is not quadratic in general; for `μ ⊞ μ^∨ ⊞ 1`, `i* ≠ i` for the first two constituents | holds | none |
| §7.2 parity Checks | split `SO_{2n+1}` (`Ĝ = Sp_{2n}`), `SO₃` | `1⊠ν_{2n}`: `(+1)(−1)^{2n−1} = −1` symplectic ✓; `(1⊠ν_{2n−1})⊞1`: two `+1` of multiplicity 1 ✗; `2·(χ⊠ν₁)`: multiplicity 2 ✓, not elliptic | holds | none |
| §7.2 agreement Check | split `SO_{2n}`, `μ ⊞ μ^∨`, μ non-self-dual | multiplicity free, `det = ω_μω_μ⁻¹ = 1`, in `Ψ(G)`; `i* ≠ i`, so not in `Ψ₂(G)` nor discrete in M&LE §3.8 | old wording false | text (C04) |
| §7.2 Asai Check `m = 1` | inert v, `α = χ_w(ϖ_v)`, `ω(ϖ_v) = −1`; split v | `As⁺ = (1−αX)⁻¹ = L_v(χ|_F)`, `As⁻ = (1+αX)⁻¹ = L_v(χ|_Fω)`; split: `χ_wχ_w̄ = χ|_{F_v}` | conjugate orthogonal ⇔ `χ|_F = 1` | none |
| §7.3 Check `|·|_𝔸^{it}` | finite and real places | finite: `|ϖ|^{it}` at arithmetic Fr ⇒ `‖·‖^{−it}`; real: `recGL(|·|^{−it}) = ‖·‖^{−it}` | coherent | none |

## Unresolved

- **ReductiveGroups §9D.10** is also added, with different content, by the open revision #3027.
  Whichever merges second renumbers its addition and its citations. This port cannot settle the
  order.
- **`roadmaps resolve`** still reports `AutomorphicLFunctionsAndLocalFactors §AL.4.1.3` as found
  nowhere, because it checks main before the worker's addition commit. This is a false positive
  (the exact line is quoted under Checks).
- **Ownership against open pull requests** was checked only for the 27 the brief lists with heads,
  together with `roadmaps grep` over all 319 heads. The multi-roadmap revisions #4856 and #5417
  were seen only through `roadmaps grep`, and they define none of the objects owned here.
- No suspicious instruction-like text was found in the package, the reports or the roadmaps read.


Pull request: #6318 (roadmap/langlands-parameters-and-packets-dictionary at 1664d81)
