Triage (claude) of REPORT-VectorBundlesAndIsocrystalsPartII~1 at 8115e76
Verdict: confirmed

## Evidence

**What the roadmap asserts.** `TauCetiRoadmap/VectorBundlesAndIsocrystalsPartII/README.md` §1.3 defines, for a finite-length period representation `W` of `G_K`, `W_(0)` as "the union over `r ≥ 1` of the vectors killed by every product `(g₁ − 1)⋯(g_r − 1)`". No group other than `G_K` is named and no passage to `G_{K_∞}`-invariants is made, so the products run over all of `G_K` acting on all of `W`. The anchor is the second check of §1.3: for `W = C`, `W_(0) = K` and `W_(1) = 0`. The README text of §§1.3–1.6 is unchanged between the commit the reporter read (`b6a30aec110e`) and main (`8115e76`). `Suggested.lean` does not state anything about generalized invariants.

**The first half of the anchor is false under that definition (checked by hand).** Let `k` be the residue field of `K`, `f = [k : 𝔽_p]`, and `φ` the Witt vector Frobenius on `W(k̄) ⊂ C`.

1. There is `w ∈ W(k̄)` with `φ(w) − w = 1`: modulo each power of `p` this is an Artin–Schreier equation over the algebraically closed field `k̄`, solved coordinate by coordinate.
2. Every `g ∈ G_K` preserves `W(k̄)` and commutes with `φ` there. Put `c_g = g(w) − w`. Then `φ(c_g) = g(φ(w)) − φ(w) = g(w + 1) − (w + 1) = c_g`, so `c_g ∈ W(k̄)^{φ=1} = ℤ_p ⊂ K`.
3. Hence `(h − 1)(g − 1)w = (h − 1)c_g = 0` for all `g, h ∈ G_K`: `w` is killed by every product of two differences and lies in `W_(0)` as §1.3 defines it.
4. `w ∉ K`: a `g ∈ G_K` acting on `k̄` as `x ↦ x^{p^f}` acts on `W(k̄)` as `φ^f`, so `g(w) = w + f ≠ w`, while `G_K` fixes `K`.

So the literal `W_(0)` of `C` strictly contains `K`. It even contains `K[w]`, since `(g − 1)` lowers the degree in `w`, and `w` is transcendental over `K` (an algebraic relation of minimal degree is lowered by applying `g − 1` with `c_g ≠ 0`); the literal space is therefore not finite-dimensional over `K`. The same element shows that the differential `d₀(z) = (t′z, (γ − 1)z)` of §1.4 is not defined on the literal `W_(0)`: `γ` is an element of `Gal(K_∞/K)`, and its lifts to `G_K` differ by elements of `G_{K_∞}`, which do not fix `w` (the image of `G_{K_∞}` in `Gal(k̄/k)` has finite index, and step 4 applies to a power of the Frobenius).

**The second half of the anchor (`W_(1) = 0` for `C`) is not affected.** If the first step of such a filtration is zero then every step is zero (by induction, `(g − 1)x` lies in the previous step). The first step of `(t′)^(−1)C` is the space of `G_K`-invariants of `C` twisted by the inverse of the character of `t′`, a character of infinite order, which vanishes by Tate's theorem (taken from the literature, not re-proved here).

**Where the wording comes from.** Both cited sources print the product condition over `G_K`:

- CN25, footnote 3 to Proposition 2.7, p. 10 (CN25 line 474): the elements killed by the products for all `g₁, …, g_r ∈ G_K`, `r` large.
- Fontaine03, §2.5, p. 308 (Fontaine03 lines 988–990): the inductive definition of `W_(i,n)` quantifies over `g ∈ G_K`.

Fontaine03 §2.5, p. 309 (Fontaine03 lines 994–997) then identifies `K_∞ ⊗_K W_(i)` with the characteristic subspace, for the eigenvalue `i`, of `W^f`, the `K_∞`-finite part of the `G_{K_∞}`-invariants of `W`. That identification is what Théorème 2.14 uses, and it is incompatible with the literal definition by the element `w` above. The object the sources intend is the generalized invariants of `Γ_K = Gal(K_∞/K)` on `W^{G_{K_∞}}`. The roadmap restated the printed slip, so the roadmap's statement is wrong as written, not a choice of convention.

**The corrected definition gives the stated value (checked by hand, given two standard theorems).** With `W_(0)` the generalized `Γ_K`-invariants of `W^{G_{K_∞}}`: `C^{G_{K_∞}}` is the completion `K̂_∞` (Ax–Sen–Tate). Let `R : K̂_∞ → K` be Tate's normalized trace, which is `K`-linear, `Γ_K`-equivariant and the identity on `K`, and on whose kernel `γ − 1` is bijective. If `(γ − 1)x = c ∈ K`, then applying `R` gives `c = (γ − 1)R(x) = 0`; so the second step equals the first, the filtration is stationary, and `W_(0) = K̂_∞^{Γ_K} = K`.

**Taken from the reporter.** The linked pull request (TauCeti #70695, read as data; its declarations are newer than the pinned Tau Ceti, which contains neither `genInvariantsFiltration` nor the quotient lemma) describes the same element `θ(w)` with `φ(w) − w = 1` and states that it proves the value `K` after first taking invariants under a normal subgroup containing `ker χ`. I did not elaborate those declarations; the verdict rests on the hand computations above and on the two sources at the locators given.

## Correction

Restate the definition in Layer 1, §1.3 of `TauCetiRoadmap/VectorBundlesAndIsocrystalsPartII/README.md`; the checks then hold as written.

- **§1.3, statement.** `W_(0)` is defined on the `G_{K_∞}`-invariants: for a finite-length period representation `W`, `Γ_K = Gal(K_∞/K)` acts on `W^{G_{K_∞}}`, and `W_(0)` is the union over `r ≥ 1` of the vectors of `W^{G_{K_∞}}` killed by every product `(g₁ − 1)⋯(g_r − 1)` with `g_i ∈ Γ_K`. Equivalently, it is the set of `G_{K_∞}`-fixed vectors of `W` killed by all such products with `g_i ∈ G_K`. `W_(1) = t′((t′)^(−1)W)_(0)` keeps its form, with the same definition applied to the period twist (`t′` is fixed by `G_{K_∞}`, so the twist does not change the `G_{K_∞}`-invariants as a set). The statement should say that this is the reading of CN25 footnote 3 and of Fontaine03 §2.5 that Fontaine03 Théorème 2.14 uses (the characteristic subspace of the `K_∞`-finite vectors, Fontaine03 §2.5, p. 309), and that taking the products over `G_K` on all of `W` gives a larger space.
- **§1.3, API.** The item "the union of simultaneous nilpotence kernels, functorial in equivariant maps" becomes: the generalized invariants of `Γ_K` on `W^{G_{K_∞}}`, functorial in equivariant maps, with the induced action of `γ`. The proof route's "increasing union of simultaneous nilpotence kernels" is formed on `W^{G_{K_∞}}` for `Γ_K`.
- **§1.3, checks.** The checks for `C`, `B₂` and `C(1)` keep their values `(K, 0)`, `(K, Kt′)` and `(0, Kt′)`; they are true for the corrected definition and false for the literal one whenever they assert `(·)_(0) = K` of a module containing `W(k̄)` (the anchor; `W_(0)` of `B₂`; the `C_(0)` used inside `W_(1)` of `C(1)`). Add a check recording the counterexample: for `w ∈ W(k̄)` with `φ(w) − w = 1`, every `(g − 1)w` lies in `ℤ_p`, so `w` is killed by all products of two differences over `G_K`, but `w ∉ K` and `w` is not fixed by `G_{K_∞}`; hence the invariants under `G_{K_∞}` must be taken first.
- **§1.4, first check.** "For `W = C`, `W_(0) = K` and `W_(1) = 0`" repeats the anchor and stands once §1.3 is corrected; no change of wording is needed beyond the dependence on §1.3. The differential `d₀` uses the action of `γ` on `W_(0)`, which exists only for the corrected definition.
- **§1.6, proof route.** The stated ranges where `W_(0)` and `W_(1)` are nonzero refer to the corrected spaces; no change of wording.

`TauCetiRoadmap/VectorBundlesAndIsocrystalsPartII/Suggested.lean` needs no change.
