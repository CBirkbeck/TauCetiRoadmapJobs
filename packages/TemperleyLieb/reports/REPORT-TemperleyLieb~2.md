Triage (claude) of REPORT-TemperleyLieb~2 at 777bd5b
Verdict: confirmed

## Evidence

What the roadmap asserts. `TauCetiRoadmap/TemperleyLieb/README.md` §8.3 (Layer 8, "Twisting by a
monoidal involution (reusable infrastructure)") takes an arbitrary `R`-linear monoidal category `C`
with `MonoidalLinear R C`, `2` invertible in `R`, and an arbitrary monoidal natural automorphism `z`
of `𝟭 C` with `z² = 1`, puts `p_X = (1 − z_X)/2`, and for `C` symmetric and `i ∈ R` with `i² = −1`
says of `β^i_(X,Y) = β_(X,Y) ∘ (1 + (i − 1) • (p_X ⊗ p_Y))` on `C^z` that it "is a braiding ... and
is not symmetric". The sentence is in the general construction paragraph, before the specialisation
to `TL(R, δ)`, and carries no further hypothesis on `C`, `z` or `R`. The anchor is unchanged on main
at `777bd5b` (README lines 1495–1496). `TauCetiRoadmap/TemperleyLieb/Suggested.lean` pins nothing
about the twisted braiding, so the README sentence is the only statement.

What I checked myself.

- The double braiding, by hand. `p_X` is idempotent (`p_X² = (1 − 2 z_X + z_X²)/4 = p_X`), so
  `q = p_X ⊗ p_Y` is idempotent. Naturality of `β` gives `(p_Y ⊗ p_X) ∘ β_(X,Y) = β_(X,Y) ∘ q`, hence
  `β^i_(Y,X) ∘ β^i_(X,Y) = β_(Y,X) ∘ β_(X,Y) ∘ (1 + (i − 1) q)²`, and
  `(1 + (i − 1) q)² = 1 + (2(i − 1) + (i − 1)²) q = 1 + (2i − 2 − 2i) q = 1 − 2 q`. With `β`
  symmetric the double braiding is `1 − 2 • (p_X ⊗ p_Y)`. Since `2` is invertible, `β^i` is symmetric
  exactly when `p_X ⊗ p_Y = 0` for all `X`, `Y`.
- A counterexample to the sentence as written. Any symmetric `C` with `z = 1` satisfies every
  hypothesis of §8.3: then `p_X = 0` for all `X`, the twisted associator is `α`, `C^z = C` and
  `β^i = β`, which is symmetric. (For example finite-dimensional vector spaces over `ℂ` with
  `z = 1`.) The trivial ring `R` gives a second family: every hom-module is zero.
- The Check of §8.3 has the same gap: "`β^i` on `V ⊗ V` is `i β`, with square `−1 ≠ 1`" holds only
  if `𝟙 ≠ −𝟙` on `V ⊗ V`, that is (`2` invertible) only if `V ⊗ V` is not a zero object.
- §8.5 repeats the claim for the two concrete braidings ("neither braiding is symmetric", README
  line 1553), with `R` only assumed to have `2` invertible and to contain `i`. I computed the
  Kauffman side: at `A = i`, `δ = −A² − A⁻² = 2` and
  `(A + A⁻¹ e)² = A² + 2 e + A⁻² δ e = −1 + 2e − 2e = −1` on `of 1 ⊗ of 1`; `End(of 2)` is free on
  `{1, e}` and `V ⊗ V` is free of rank 4, so on both sides `−1 ≠ 1` exactly when `2 ≠ 0` in `R`,
  that is (`2` invertible) when `R` is nontrivial. For the trivial ring both braidings are
  symmetric, so §8.5 needs `R` nontrivial.
- The declarations the report names, read at the head `6aec45f` of TauCeti pull request #65696
  (state: open at the time of triage, not in the pinned Tau Ceti), in
  `TauCeti/CategoryTheory/Monoidal/Braided/InvolutionTwist.lean`:
  `TauCeti.AssociatorTwist.ofInvolutionBraidedCategory_braiding_comp_braiding` states, for
  `C` symmetric, `z ≫ z = 𝟙 _` and `s ^ 2 = -1`, that the composite of the twisted braidings at
  `(X, Y)` and `(Y, X)` is `NatTrans.oddScale z (-1 : R) X Y` (multiplication by `−1` on odd tensor
  odd, i.e. `𝟙 − 2 • (p X ⊗ p Y)`), and `..._braiding_comp_braiding_of_odd` states that it is
  `-𝟙 (X ⊗ Y)` when `z.app X = -𝟙 X` and `z.app Y = -𝟙 Y`. Both agree with the hand computation
  above; neither asserts non-symmetry without a hypothesis.

What I take from the reporter: only the pointer to the two declarations and to the `z = 1`
counterexample, both verified above. The reporter's linked roadmap pull request #8021 (open) was
read as data; its wording of the §8.3 sentence matches the correction below, and it is not relied
on.

## Correction

Layer 8, `TauCetiRoadmap/TemperleyLieb/README.md`; no item is deleted, and `Suggested.lean` is
unaffected.

- §8.3, construction paragraph. Keep the construction of `β^i` and the statement that it is a
  braiding of `C^z`. Replace "and is not symmetric" by the statement of its double braiding:
  `β^i_(Y,X) ∘ β^i_(X,Y) = 1 − 2 • (p_X ⊗ p_Y)`, which is `−1` on `X ⊗ Y` when `X` and `Y` are odd
  (`z_X = −1`, `z_Y = −1`). Consequently `β^i` is symmetric if and only if `p_X ⊗ p_Y = 0` for all
  `X`, `Y` (for instance when `z = 1`), and it is not symmetric as soon as there are odd objects
  `X`, `Y` with `X ⊗ Y` not a zero object.
- §8.3, last Check. State it as: `β^i` on `V ⊗ V` with `V` odd is `i β`, with square `−1`, which
  differs from `1` unless `V ⊗ V` is a zero object (`2` is invertible).
- §8.5, the sentence "so `Γ⁺` is braided; neither braiding is symmetric". Add the hypothesis that
  `R` is nontrivial: then the Kauffman braiding of `TL(R, 2)` at `A = i` squares to `−1 ≠ 1` on
  `of 1 ⊗ of 1` and `β^i` squares to `−1 ≠ 1` on `V ⊗ V`.
