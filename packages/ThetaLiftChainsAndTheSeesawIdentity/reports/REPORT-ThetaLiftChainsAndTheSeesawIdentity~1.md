Triage (claude) of REPORT-ThetaLiftChainsAndTheSeesawIdentity~1 at 17c6c1f
Verdict: confirmed

## Evidence

**What the roadmap asserts.** `TauCetiRoadmap/ShortGRH/ThetaLiftChainsAndTheSeesawIdentity/README.md` at `17c6c1f`
still carries the anchor (§2.11, and again in the notation table row `N, π_N, P_N, ψ_N`). The only `ψ` the README
defines is "the standard additive character of `𝔸_{E,f}`" (Conventions, **Weil data** and **Weil representation and
theta lifts**: `ψ(y) = exp(2πi·Tr_{E/ℚ}(b))` for `b ∈ E` with `y − b ∈ Ô`). The README never names the self-dual
character `ψ₀ = ψ(ȷαᾱ·)` by a symbol; it writes it out as `ψ(ȷαᾱzu)` where it is meant. So `ψ_N(c) := ψ(−c/N)` reads
as the standard character at `−c/N`, with no scale idele. §2.13 then asserts that the gluing of §2.12, read in the
Schrödinger model, is the glued datum of §2.11 "with no constant", i.e. with exactly this `ψ_N`.

**What I checked myself.**

1. *The phase of §2.13 is the self-dual character.* By WeilRepresentationsOnBanachSpacesOfData §3.1 the adelic
   Heisenberg datum is `β(x, y) = ψ(½ȷ·y*εx)` and finite vectors enter through `finVec(z) = (0, αz)`, so in the finite
   coordinates used by `ϱ_f` the datum is `ψ_f(½ȷαᾱ·y*x) = ψ₀(½·y*x)`. Since `ψ₀(z̄) = ψ₀(−z)`, the commutator of
   `ϱ_f(x)` and `ϱ_f(y)` is `ψ₀(y*x)`. In §2.12 the gluing is `Σ_y ϱ_f(P_y)v ⊗ ϱ_f(R_y)v′` with `P_y` of last column
   `−y/N` at `P_N` and `R_y` of last row `−ȳ/N` at the conjugate places; in a Schrödinger model at `P` the operator of
   a vector supported at the conjugate places multiplies by the commutator character, here `T ↦ ψ₀(−c·T/N)` at `P`.
   So the character produced by the gluing is `c ↦ ψ₀(−c/N)`. This agrees with the supplier's own description of the
   Schrödinger model, WeilRepresentationsOnBanachSpacesOfData §6.2 (d): the character modulo `𝔪` is
   `ψ_𝔪(x mod 𝔪) = ψ₀(t⁻¹x)`, built from `ψ₀`, not from `ψ`. (I also checked that the README's
   `ϱ_f(x) = ψ(−¼·tr((αx)*(αx)))·ϱ(αx)` equals the supplier's `semi(z)·ϱ(finVec z)`, because `ψ_f` is `1` on adeles with
   `x̄ = −x`; so the Conventions are consistent with the supplier and only the `ψ_N` line is off.)

2. *The two characters differ.* Put `t = ȷαᾱ`. `N` splits completely, so `𝔇_E` is trivial at `w ∈ P` and the Weil
   data condition gives `ord_w(t) = 0`; let `u_w ∈ (ℤ/N)^×` be the residue of `t_w`. Then
   `ψ₀(−c/N) = ψ(−u·c/N)`, which equals `ψ(−c/N)` for all `c` only if `u_w = 1` at every `w ∈ P`. Nothing forces this:
   replacing `α` by `α·η` for a unit idele `η` gives Weil data again (only valuations are constrained) and multiplies
   `u_w` by the residue of `η_w·conj(η_w̄)`, an arbitrary unit at a split place. Moreover `t̄ = −t`, so
   `u_w̄ = −u_w`: §2.13 is stated for every choice of `P` (one place of each conjugate pair), and for `N` odd the
   standard character cannot be the right one both for a choice containing `w` and for one containing `w̄`. Hence
   §2.13 with the §2.11 definition as written is false for general Weil data; it is true with `ψ₀`.

3. *Pinned Tau Ceti* (`TauCeti/NumberTheory/NumberField/CMField/UnitaryGroup/Weil/Data.lean`):
   `WeilData.selfDualAddChar = (finiteAdeleAddChar E).mulShift W.scaleIdele`, `coe_scaleIdele : t = j·α·star α`;
   and `FiniteVacuum.lean`, `finiteDatum_apply : W.finiteDatum n x y = W.selfDualAddChar (2⁻¹ * (star y ⬝ᵥ x))`.
   This is item 1 in the library.

4. *The formal source the roadmap cites.* In `New/UpperBound/Objects/LiftLawsModuloN.lean` of grh-lean at `72fead1`
   (read online), `psiN y := stdLattice.selfDualAddChar E (-residueOverN y)`; its docstring calls `selfDualAddChar`
   "the additive character `ψ`", which is where the README's bare `ψ` comes from. `upOperator`, `charDatum` and the
   mirror datum there all use this `psiN`.

5. *The replacing declaration* (read in the merged commit `3268a97` of TauCetiProject/TauCeti, newer than the pin):
   `TauCeti.WeilData.residueAddChar S N : AddChar (S → ZMod N) ℂ` with
   `toFun c := W.selfDualAddChar (-residueOverN S N c)`, i.e. `c ↦ ψ₀(−c/N)`; additivity is proved from `ψ₀ = 1` on
   integral adeles. It is the corrected definition, matching items 1 and 4.

**Scope.** §2.11 (a)–(c) is a formal statement about an abstract lift law and is not made false by the choice of
character; the error is in the definition, and it bites in §2.13 and in every later use of `Up`, the mirror datum
and `char_y` with the actual theta lifts. Integrality and size statements are unaffected (both characters take
values in `N`-th roots of unity). No other README under `TauCetiRoadmap/ShortGRH/` writes `ψ_N` out.

**Taken from the reporter.** Only the pointers (which files to read in Tau Ceti and grh-lean); each was read
directly as above. The reporter's account matches what I found.

## Correction

In `TauCetiRoadmap/ShortGRH/ThetaLiftChainsAndTheSeesawIdentity/README.md`:

- **Layer 2, §2.11** (the setup paragraph): define `ψ_N(c) := ψ₀(−c/N)` for `c ∈ (ℤ/N)^P`, where
  `ψ₀(z) = ψ(ȷαᾱ·z)` is the self-dual character of the Weil data (WeilRepresentationsOnBanachSpacesOfData §3.1) and
  `c/N` is the adele `c_w/N` at `w ∈ P`, `0` elsewhere; it is well defined and additive on residues because `ψ₀` is
  trivial on `Ô`. Equivalently `ψ_N(c) = ψ(−ȷαᾱ·c/N)` with `ψ` the standard character. The rest of §2.11 (direct,
  mirror and glued data, `Up`, statements (a)–(c)) is unchanged in wording and now refers to this character.
- **Notation table**, row `N, π_N, P_N, ψ_N`: `ψ_N(c) = ψ₀(−c/N)`, `ψ₀` the self-dual character.
- **Conventions, Weil data**: name the self-dual character there (`ψ₀(z) := ψ(ȷαᾱz)`), so §2.11 can cite it.
- **§2.13**: no change of wording; its `ψ_N` is the corrected one, and only then does the identity hold with no
  constant.

`Suggested.lean` does not state `ψ_N`; no change there. The Tau Ceti declaration for the corrected definition is
`TauCeti.WeilData.residueAddChar`.
