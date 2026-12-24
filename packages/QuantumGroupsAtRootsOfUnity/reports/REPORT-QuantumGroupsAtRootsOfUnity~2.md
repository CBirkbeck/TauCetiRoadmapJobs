Triage (claude) of REPORT-QuantumGroupsAtRootsOfUnity~2 at b3fb53d
Verdict: confirmed

## Evidence

**What the roadmap asserts.** `TauCetiRoadmap/QuantumGroupsAtRootsOfUnity/README.md` §0.3 defines
`C_ℓ := {λ ∈ X⁺ : λ + ρ ∈ fundamentalAlcove P_ℓ}` and lists Tau Ceti
`RootPairing.fundamentalAlcove` under *Needs*. The roadmap's standing datum is the root datum of
an arbitrary split connected reductive group (opening paragraph; Layer 0: "for the root datum
`G`. Everything decomposes over the simple factors `I_c`; the central directions `X^W` are
inert"), and §0.1 says `P_ℓ` is "the orthogonal sum of its restrictions to the simple factors".
So `P_ℓ` is in general reducible, and it has no roots when `G` is a torus. The README is
unchanged between the commit the reporter read (`655598261dc1`) and main (only `PROGRESS.md` and
`STATUS.md` of the folder differ).

**The pinned declaration (read by me).** In the pinned Tau Ceti,
`TauCeti/LinearAlgebra/RootSystem/Alcove.lean`:

- `RootPairing.fundamentalAlcove P b = {x | (∀ i ∈ b.support, 0 < P.root' i x) ∧ P.root' b.highestRoot x < 1}`,
  under `[Finite ι] [Nonempty ι]`. Its docstring says it is a cell of the affine arrangement
  "when `P` is reduced and irreducible, so that `θ` is the highest root rather than merely a root
  of maximal height".
- `RootPairing.Base.highestRoot` (`TauCeti/LinearAlgebra/RootSystem/HighestRoot/Basic.lean`) is
  `(Finite.exists_max b.height).choose`: one root of maximal height, chosen.
- The characterization by all positive roots (`mem_fundamentalAlcove_iff_forall_isPos`) and the
  second declaration §0.3 names,
  `RootPairing.existsUnique_mem_affineWeylGroup_preimage_fundamentalAlcove_eq`
  (`TauCeti/LinearAlgebra/RootSystem/Weyl/Affine/Alcove.lean`), are stated under
  `[P.IsReduced] [P.IsIrreducible]`.

So for a reducible `P_ℓ` the definition imposes the upper bound on a single root, lying in one
simple factor, and for a torus it does not typecheck (`Nonempty ι` fails).

**Counterexample (worked by me).** `G = SL₂ × SL₂`, `λ = aω₁ + bω₂`, `ℓ ≥ 2`. The roots of `P_ℓ`
are `x ↦ ±⟨x, αᵢ^∨⟩/ℓ`, `i = 1, 2`; both positive roots have height 1, so `highestRoot` is one of
them, say the first. Then `λ + ρ ∈ fundamentalAlcove P_ℓ` reads `a + 1 > 0`, `b + 1 > 0`,
`(a + 1)/ℓ < 1`: the set is `{(a, b) : 0 ≤ a ≤ ℓ − 2, b ≥ 0}`, infinite. This contradicts, in the
same section:

- the first bullet ("for every simple factor `I_c`, …"), which gives
  `{0 ≤ a ≤ ℓ − 2, 0 ≤ b ≤ ℓ − 2}`;
- "If `G` is semisimple, `C_ℓ` is finite";
- "Every regular `W_ℓ`-dot orbit in `X` meets `C_ℓ` exactly once": `(0, 0)` and
  `(0, 2ℓ − 2) = s_(α₂,1)·(0, 0)` are both in the set and in one orbit.

The same happens whenever the simple factors have different Coxeter-type heights (only a factor
of maximal height is bounded) and for any reductive group with at least two simple factors.

**The intended set.** I checked that "`⟨λ + ρ, β^∨⟩ < ℓ_β` for every positive root `β`" is the
set of the first bullet: on a factor `I_c` with `m_c ∣ ℓ` the roots `⟨·, β^∨⟩/ℓ_β` are dominated
by the one with `β = θ_c` (level `ℓ/m_c`), and with `m_c ∤ ℓ` every `ℓ_β = ℓ` and they are
dominated by `β = θ_(s,c)`. For an irreducible `P_ℓ` this is `fundamentalAlcove P_ℓ` shifted by
`ρ` (pinned `mem_fundamentalAlcove_iff_forall_isPos`). It also makes sense with no roots
(`C_ℓ = X` for a torus). So the bullets of §0.3, the Checks, and the rest of the roadmap are
right for the intended set; only the defining line and its *Needs* are wrong.

**Same defect, not in the anchor.** §7.3 defines
`C̄_ℓ := {λ ∈ X⁺ : λ + ρ ∈ closedFundamentalAlcove P_ℓ}` and glosses it as "the dominant `λ` with
`⟨λ+ρ, β^∨⟩ ≤ ℓ_β` for every positive root `β`". The pinned `closedFundamentalAlcove` is defined
with the same single `b.highestRoot`, so the formula and the gloss disagree for reducible `P_ℓ`
in the same way; the gloss is the correct set.

**`Suggested.lean` is not affected.** `TauCetiRoadmap/QuantumGroupsAtRootsOfUnity/Suggested.lean`
works under `[P.IsRootSystem] [P.IsIrreducible]` and defines `alcove` by the explicit one-factor
inequalities; its statements (`alcove_finite` etc.) are consistent there.

**Taken from the reporter (as data).** The merged Tau Ceti commit `634196f` adds
`TauCeti/QuantumGroups/RootOfUnity/LevelAlcove.lean` with `RootPairing.Base.rootLevelAlcove`
(newer than the pin); I read its diff: membership is dominant integrality on the simple coroots
plus a bound per root, and the file states `C_ℓ + M^W = C_ℓ`
(`rootLevelAlcove_add_corootKer`), finiteness modulo the coroot kernel
(`finite_image_mkQ_rootLevelAlcove`) and agreement with the fundamental alcove of the level
pairing (`mem_rootLevelAlcove_iff_add_weylVector_mem_fundamentalAlcove`). I did not elaborate it.
The reporter's mention of an open roadmap pull request (#7972) was not relied on.

## Correction

Layer 0, §0.3 of `TauCetiRoadmap/QuantumGroupsAtRootsOfUnity/README.md`:

- Replace the defining line by: `C_ℓ` is the set of `λ ∈ X⁺` with `⟨λ + ρ, β^∨⟩ < ℓ_β` for every
  positive root `β`. Equivalently, `λ + ρ` lies in the product over the simple factors `I_c` of
  the fundamental alcoves of the irreducible restrictions of `P_ℓ` (no condition in the central
  directions; `C_ℓ = X` when there are no roots).
- Keep the bullets; add one stating that for irreducible `P_ℓ` (one simple factor) this is
  `{λ ∈ X⁺ : λ + ρ ∈ fundamentalAlcove P_ℓ}`, by Tau Ceti
  `RootPairing.mem_fundamentalAlcove_iff_forall_isPos`.
- The last bullet (regular `W_ℓ`-dot orbits meet `C_ℓ` exactly once) is to be derived factor by
  factor: *Needs* should say that `RootPairing.fundamentalAlcove` and
  `RootPairing.existsUnique_mem_affineWeylGroup_preimage_fundamentalAlcove_eq` are applied to
  each irreducible restriction of `P_ℓ`, with `W_ℓ` the product of the factors' groups (§0.2).
  Once the pin contains it, `RootPairing.Base.rootLevelAlcove` may be named as the Tau Ceti
  definition.

Layer 7, §7.3 of the same file: restate `C̄_ℓ` as the set of `λ ∈ X⁺` with
`⟨λ + ρ, β^∨⟩ ≤ ℓ_β` for every positive root `β` (the existing gloss, made the definition),
equal to `{λ ∈ X⁺ : λ + ρ ∈ closedFundamentalAlcove P_ℓ}` only for irreducible `P_ℓ`.

The Summary/dependency list near the end of the README that names
`RootPairing.fundamentalAlcove` and `RootPairing.closedFundamentalAlcove` needs no change beyond
the per-factor use. `Suggested.lean` needs no change.
