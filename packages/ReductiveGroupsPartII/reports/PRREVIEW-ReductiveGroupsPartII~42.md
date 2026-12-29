# Review of ReductiveGroupsPartII (pull request #10020 at 644afc4)
**Verdict:** accepted

**Summary.** An incremental re-review of the 73 lines of RG2.5.4 changed since `5238cd4`. The definition of semisimple elements of `^LG(E)` now given in words, its new target, the two rewritten proof routes and the reworded Check were recomputed and none is false; the three small corrections and the format note of the previous review on this pull request's text are repaired, so the folder is accepted. There are one small correction (the route for `E = ℂ` passes through `GL_n(ℂ)` by two inputs its *Needs:* line omits) and two format notes, none blocking. Nothing is left for a human to decide.

## C01 — The route for `E = ℂ` calls `Ĝ(ℂ)` "a topological subgroup of some `GL_n(ℂ)`", and two of the three inputs for that are not on the *Needs:* line

An implementer of the fifth target (README lines 7231–7238) applies `ContinuousMonoidHom.isOpen_ker_of_compactSpace_of_totallyDisconnectedSpace`, whose target is the unit group `Aˣ` of a normed ring (`TauCeti/Analysis/Normed/Algebra/NoSmallSubgroups.lean`: `[NormedRing A] [NormSMulClass ℤ A] (f : G →ₜ* Aˣ)`). To get there from the point topology on `Ĝ(ℂ)` one needs a closed immersion `Ĝ_ℂ → GL_n`, the fact that a closed immersion gives a topological embedding on points, and the identification of the point topology on `GL_n(ℂ)` with the units topology of `M_n(ℂ)`. The *Needs:* line (lines 7242–7246) lists only the second, RG2.0 *affine-point-topology-embedding*. The first is the embedding theorem that ReductiveGroups Layer 1 consumes ("every affine group scheme of finite type over `k` is a closed subgroup of some `GLₙ`"), and the third is RG2.0 *general-linear-points-homeomorphism* (line 433). Adding those two citations to the *Needs:* line would let the target be scheduled on what it stands on; the statement itself is unaffected.

## N01 — Wording: "There, `(1, w)` is semisimple only when…" is said of positive characteristic, where semisimplicity is defined for perfect `E` only

Lines 7191–7194. "There, for `E` perfect," would match the paragraph above it.

## N02 — Untouched text: README, RG2.5.3, a Check label in code font

`twistingElement_gl_n` (line 6979) is in code font and declared nowhere; italics, as the RG2.5.4 labels now use, would mark it as a label. For a separate pull request.

## Previous findings

The previous report had no finding (no R item). Its small corrections and format notes:

- C01 — repaired: lines 7172–7178 define semisimple by the image `(g, μ̂_G(w))` in `Ĝ_E ⋊ μ̂_G(W)` and its Jordan decomposition; no `TauCeti.Langlands.LGroup` name remains in the README.
- C02 — repaired: "In this section `K` is any field, with no valuation assumed" (line 7159).
- C03 — repaired: the *Needs:* line now has RG2.0 *affine-point-topology-embedding* and the pinned open-kernel theorem; the rewritten route adds a step through `GL_n(ℂ)`, see C01.
- N01 — repaired: the six Check labels are in italics (lines 7251–7277).
- N02 — not repaired, and not this pull request's text: written again as N02.

## Verified sound

| Statement | Instances tried | Values computed (text / independent) | Result | Change |
|---|---|---|---|---|
| Definition: `(g, w)` semisimple iff `(g, μ̂_G(w))` is, in `Ĝ_E ⋊ μ̂_G(W)`, `E` perfect | `G_m ⋊ C₂` over `𝔽̄₂` and over `ℂ`; trivial `W` | `(1,c)² = 1`: `(x−1)² = 0` in characteristic 2, unipotent; over `ℂ` diagonalisable. Trivial `W`: semisimple in `Ĝ(E)`. ReductiveGroups §4.1 covers affine groups, perfect value field | Determines the object | none |
| Characteristic-zero form: `N = g·w(g)⋯w^{n−1}(g)` semisimple, "one, hence every" `n` | `n = 2`: `(g,w)² = (g·w(g), w²)`; `n` and `kn` | Image of `x^n` is `(N, 1)`; `x` semisimple iff `x^n` is (`n ≠ 0`); `N_{kn} = N_n^k` when `w^n` acts trivially, same answer | Equivalent | none |
| Target: conjugation invariance; commuting products; `x^n` iff `x` for `n ≠ 0` in `E` | `x = x_s x_u`; `E` of characteristic `p`, `n = p` | `x^n = x_s^n x_u^n` is the decomposition of `x^n`; `x_u^n = 1` iff `x_u = 1` when `p ∤ n`; `n = p`: `(1,c)^2 = 1` semisimple, `(1,c)` not | Holds; hypothesis needed | none |
| Target: `(1, w)` semisimple iff order of `μ̂_G(w)` nonzero in `E` | order `m = p^a m'` | Unipotent part of `(1, σ)` has order `p^a`; trivial iff `a = 0` | Holds | none |
| Route: admissible ρ preserves semisimple elements | `x = (h,w)`, `w^n` trivial on both duals | `ρ(x)^n = (f(N),1)·(a(w^n), w^n)`; `(a,w^n)(f(N),1) = (a f(N), w^n)`, and compatibility at `w^n` gives `a f(N) a⁻¹ = f(N)`; then first target twice | Holds | none |
| Route: `E = ℂ`, Galois form admissible | `U` open normal, trivial action | `a(γu) = a(γ)μ̂(γ)(a(u))`, so `a` constant on cosets of the open kernel of `a|U`: finite image; `(a(w),μ̂(w))(a(w'),μ̂(w')) = (a(ww'), μ̂(ww'))`; finite order implies semisimple by the first target | Holds | C01 |
| Check *lHom_semisimple_char_two* | `K = ℝ`, `E = 𝔽̄₂` | `(1,c)` of order 2 in `(G_m ⋊ C₂)(𝔽̄₂)`, unipotent, not semisimple | True | none |
| `K` any field | imperfect `K`; `K = ℝ`, `ℚ` in the Checks | `Field.absoluteGaloisGroup K` is `Gal(K^sep/K)`; nothing in the section uses a valuation | Consistent with Checks | none |

The rows for the untouched statements stand as in the previous review, of `5238cd4`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| RG2.5.4 | ReductiveGroups §4.1 | yes, on main (`### 4.1 Jordan decomposition`) | yes: Jordan decomposition of points of an affine group over a field with perfect value field, compatible with homomorphisms and with commuting products | Now also the definition of semisimple. |
| RG2.5.4 | ReductiveGroups §9B.1 | yes, on main (`##### 9B.1 Integral open cells`) | yes: the open cell, compatible with base change | Unchanged use. |

- Source locators: none added or changed by the diff; no target of the seeded sample falls in the changed passages.
- Library declarations opened at the pin: `ContinuousMonoidHom.isOpen_ker_of_compactSpace_of_totallyDisconnectedSpace` (`TauCeti/Analysis/Normed/Algebra/NoSmallSubgroups.lean`), `AlgHom.mapValue` (used in `TauCeti/Topology/Algebra/PointTopology/WeilRestriction.lean`).
- Cross-roadmap citations: 2 supplier citations resolved on main (table); own labels *l-group*, *galois-action-on-dual-group*, *affine-point-topology*, *-functoriality*, *-embedding*, *points-topological-group* all present; RG2.5.2 constructs the group scheme `Ĝ ⋊ Γ_ℤ` for finite `Γ` that the new definition uses.
- Automatic checks: all passed. Rerun here: `depcheck: 169 roadmaps, 1176 edges, 0 problem(s)`; `sections: 0 finding(s) against fe246a671668 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/ReductiveGroupsPartII/Suggested.lean` exits 0 with 11 `sorry` warnings and nothing else; the diff changes no Lean declaration.
- Record: no heading, layer, item or declaration removed or renumbered; `metadata.toml` has `core = true`; no unit of the folder changes fingerprint; nothing changes outside the two roadmap folders and the pull request's own fingerprint record.
- Pull-request text: the description's account of RG2.5.4 (semisimple elements defined by the image in `Ĝ_E ⋊ μ̂_G(W)`, six targets, six Checks) agrees with this head.
- Filed text: none found.

Overlap check: read ReductiveGroupsPartIII, AdelicAlgebraicGroups, ReductiveGroups; nothing shared.

Source independence: changed passages only; 4 passages compared with 1 source (Arthur 2003 §4; Borel not readable), none shared. No layer is added, removed or reordered, so the arrangement was not compared.

Research link: RG2.5.4 states the L-homomorphisms of Langlands's principle of functoriality as Arthur (2003, §4) and Borel (1979, §15.1) give them, and ModularityAndLanglandsExtensions §5.2 states functoriality over a number field with them; the roadmap's buildings and parahoric layers rest on Bruhat–Tits (1972, 1984). Rests on the README and Arthur's text.

Scope: mainstream mathematics — the added section defines L-homomorphisms, stated in Arthur, Bull. Amer. Math. Soc. 40 (2003), read from the article's own first page, and Borel, Proc. Sympos. Pure Math. 33.2 (AMS, 1979), venue from the README only. Neither is by the pull request's author.

## Not verifiable

- Borel, *Automorphic L-functions*, §15.1, p. 54: not readable from a legal place in the previous review; the diff does not touch the citation and it was not attempted again.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- none
