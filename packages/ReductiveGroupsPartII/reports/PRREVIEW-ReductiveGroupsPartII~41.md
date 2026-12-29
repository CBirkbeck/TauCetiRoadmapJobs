# Review of ReductiveGroupsPartII (pull request #10020 at 5238cd4)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 127 changed lines since `fe246a6`. The new section RG2.5.4 (L-homomorphisms), the extended Scope line and the two reference entries were checked statement by statement; every definition, target, proof route and Check was recomputed and none is false, so the folder is accepted. There are three small corrections (the Tau Ceti declarations the section names are not in the pinned Tau Ceti, the base field `K` is left to a convention the Checks contradict, and one proof route uses two inputs its *Needs:* line omits) and two format notes, none blocking. One fact about the library pin is left for the human reviewers.

## C01 — The seven `TauCeti.Langlands.LGroup` declarations RG2.5.4 names are not in the pinned Tau Ceti, and admissibility is defined only by pointing at one of them

A reader who opens the pinned library to learn what "semisimple" means for an element of `Ĝ(E) ⋊ W` finds nothing: the definition of *admissible* (README line 7185) is "in the sense of Tau Ceti's `TauCeti.Langlands.LGroup.IsSemisimple`", and the README gives no statement of that sense in words.

At the Tau Ceti commit the manifest pins (`f98bd9c`) there is no directory `TauCeti/RepresentationTheory/Langlands`, and none of `LGroup`, `LGroup.isTopologicalGroup`, `LGroup.IsSemisimple`, `LGroup.isSemisimple_inr_iff`, `LGroup.IsSemisimple.mul_of_commute`, `LGroup.isSemisimple_pow_iff`, `LGroup.isSemisimple_of_finite_image_left`, `LGroup.map` occurs anywhere in it. All eight are on Tau Ceti's main branch, in `TauCeti/RepresentationTheory/Langlands/LGroup/Basic.lean` and `Semisimple.lean`, and there they say what RG2.5.4 uses of them (table below), so nothing stated is wrong.

The smallest change is one clause at line 7185 that says the sense: an element of `Ĝ(E) ⋊ W` is semisimple when its image in the `E`-points of the algebraic group `Ĝ ⋊ μ̂_G(W)` is semisimple (in characteristic zero: when `g · w(g) ⋯ w^{n−1}(g)` is semisimple for `w^n` acting trivially). The names can stay; they resolve once the pin moves.

## C02 — RG2.5.4 does not say which fields `K` it allows, and its Checks use fields the Conventions exclude

RG2.5.4 opens "Let `H` and `G` be connected reductive over `K`" (line 7159). The Conventions fix `K` as a field complete or henselian for a discrete valuation, yet the Checks take `K = ℚ` (line 7255) and `K = ℝ` (line 7258), the last target speaks of "the Weil groups of local and global fields" (line 7228), and ModularityAndLanglandsExtensions §5.2 applies the section to a number field. RG2.5.3 settles the same point with "In this section `G` is connected reductive over a field `K`". Nothing in RG2.5.4 uses the valuation, so every statement holds for an arbitrary field; one clause at line 7159 ("over a field `K`, not assumed valued") would say so.

## C03 — The route for `E = ℂ` uses two inputs that the *Needs:* line does not list

The fourth target (lines 7222–7227) rests on "a compact totally disconnected subgroup of a complex Lie group is finite", applied to `Ĝ(ℂ)` with the point topology. That needs (a) the point topology on `Ĝ(ℂ)` to be the subspace topology of a matrix group, which is RG2.0 *affine-point-topology-embedding*, and (b) the no-small-subgroups statement itself. The pinned Tau Ceti has (b) in the form the route uses: `ContinuousMonoidHom.isOpen_ker_of_compactSpace_of_totallyDisconnectedSpace` in `TauCeti/Analysis/Normed/Algebra/NoSmallSubgroups.lean` (a continuous homomorphism from a profinite group to the units of a normed ring has open kernel). Adding both to the *Needs:* line (lines 7231–7240) lets an implementer of that target see what it stands on.

## N01 — Six new Check labels are in code font but are declared nowhere

`lHom_GL1_characters`, `lHom_unipotent_not_admissible`, `lHom_semisimple_char_two`, `lHom_frobenius_not_determined`, `lHom_conj_not_algebraic` and `lHom_projection` (lines 7244–7270) read as Lean names; neither `Suggested.lean` nor the library has them. Italics, as RG2.5.2 uses for *finiteLGroup_F2*, would mark them as labels.

## N02 — Untouched text: README, RG2.5.3, a Check label in code font

`twistingElement_gl_n` (line 6979) is in code font and declared nowhere; the same remark as N01, for a separate pull request.

## Verified sound

| Statement | Instances tried | Values computed (text / independent) | Result | Change |
|---|---|---|---|---|
| `^LG(E)` is a topological group | `W → Γ_K` continuous, `μ̂_G` finite image | Kernel of the action is the preimage of an open subgroup, so open; each `w` acts by an algebraic, hence continuous, automorphism | Holds | none |
| Point homomorphism `ρ(h,w) = (f(h)a(w), w)` is a homomorphism | General `(h,w)(h',w')` in a semidirect product; `S₃`-type nonabelian action | LHS `f(h) f(μ̂_H(w)h') a(ww')`; RHS `f(h) a(w) μ̂_G(w)(f(h')) μ̂_G(w)(a(w'))`; equal iff the stated compatibility and cocycle law | Holds; both laws needed | none |
| Conjugation formula for equivalence | `(g,1)(f(h)a(w),w)(g,1)⁻¹` | `(g f(h) g⁻¹ · g a(w) μ̂_G(w)(g)⁻¹, w)`, the pair `(Int(g)∘f, g a(w) μ̂_G(w)(g)⁻¹)` | Matches | none |
| Composite `(f'∘f, f'(a(w)) a'(w))` | `ρ'(ρ(h,w))` | `(f'(f(h)a(w)) a'(w), w) = (f'f(h) · f'(a(w)) a'(w), w)` | Matches | none |
| Admissibility; identity admissible in characteristic 0, fails in characteristic 2 | `(1,w)`; `E = 𝔽̄₂`, `c` acting by inversion on `G_m` | `(1,c)² = 1`, order 2 = 0 in `E`: unipotent in `G_m ⋊ C₂`. Characteristic 0: order nonzero, semisimple | Matches `isSemisimple_inr_iff` | C01 |
| Infinite `E`: `(f,a)` determined by `ρ`; converse | `E = 𝔽_q`, `GL₁`: `t ↦ t` and `t ↦ t^q` | On `𝔽_qˣ` both identity; on `𝔽_{q²}ˣ`, `t^{q−1} = 1` has only `q−1 < q²−1` solutions. Infinite `E`: points dense in open cell `G_a^r × G_m^s` | Holds; finite field excluded correctly | none |
| Admissible ρ preserves semisimple elements | `x = (h,w)`, `n` with `w^n` trivial on both duals | `ρ(x)^n = (f(N) a(w^n), w^n)`; compatibility at `w^n` gives `Int(a(w^n))∘f = f`, so the factors commute; `n ≠ 0` in `E` | Holds | none |
| `E = ℂ`: Galois-form L-homomorphisms admissible; false for `ℚ̄_ℓ` | `a` on open `U` acting trivially; `ν = log_ℓ∘χ_cyc` on `Γ_ℚ` | `a|U` homomorphism with open kernel, `a(γu) = a(γ)μ̂(γ)(a(u))`: finitely many values. `ℓ`-adic: `[[1,ν],[0,1]]` unipotent, `ν(γ) ≠ 0` when `χ_cyc(γ) = 1+ℓ` | Holds; non-example valid | C03 |
| Inflation injective for dense image | `a, a'` continuous, equal on a dense subgroup | Agree everywhere since `Ĝ(E)` embeds in a power of Hausdorff `E` | Holds | none |
| Check: `GL₁` characters | `H = 1`, `G = GL₁`, trivial action | Cocycles are characters `W → Eˣ`; `(χ(w), w)` semisimple since `χ(w) ∈ G_m`; `LGroup.map` gives `a = 1` only | True | N01 |
| Check: unipotent non-example | `E = ℂ`: `W = Γ_K` and a Weil group | Profinite image in `(ℂ,+)` is a compact subgroup, so `0`; `log‖·‖` nonzero on `W_K` | True | none |
| Checks: conjugation, projection | `z ↦ z̄` on `ℂˣ`; `(z,w) ↦ (z,1)` | Algebraic endomorphisms of `G_m` are `z ↦ z^n`; second map has `pr∘ρ ≠ pr` for `w ≠ 1` | True | none |
| Scope line: L-homomorphisms "in every form and over every topological coefficient field" | Line 7423 against RG2.5.4 | Section takes any `W → Γ_K` and any Hausdorff topological field; admissibility only in characteristic 0 | Consistent | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| RG2.5.4 | ReductiveGroups §4.1 | yes, on main (`### 4.1 Jordan decomposition`) | yes: Jordan decomposition is compatible with homomorphisms of affine groups over a field, perfect value field | Used for "`f(N)` is semisimple". |
| RG2.5.4 | ReductiveGroups §9B.1 | yes, on main (`##### 9B.1 Integral open cells`) | yes: open immersion `U⁻×T×U⁺ → G`, compatible with every base change | Used for Zariski density of `Ĥ(E)`. |

- Source locators: 1 of 2 read. Arthur 2003, §4, p. 44 (`Arthur2003` lines 296–312, printed page 44): an algebraic homomorphism of L-groups commuting with the projections to the Galois group, as cited. Borel §15.1, p. 54 not readable. No target of the seeded sample falls in the changed passages.
- Library declarations opened at the pin: `Field.absoluteGaloisGroup` (`Mathlib/FieldTheory/AbsoluteGaloisGroup.lean`), `AlgHom.mapValue` (used in `TauCeti/Topology/Algebra/PointTopology/Prod.lean`), `ContinuousMonoidHom.isOpen_ker_of_compactSpace_of_totallyDisconnectedSpace` (`TauCeti/Analysis/Normed/Algebra/NoSmallSubgroups.lean`). The eight `TauCeti.Langlands.LGroup` names: absent at the pin, read on Tau Ceti main (C01); `IsSemisimple` is the image in `G ⋊ σ(W)` being a semisimple point; `mul_of_commute` needs a perfect field, `isSemisimple_pow_iff` needs `n ≠ 0` in the field, `isSemisimple_of_finite_image_left` needs characteristic zero; all hold where RG2.5.4 applies them.
- Cross-roadmap citations: 2 supplier citations resolved on main (table); own-roadmap citations RG2.5.1, RG2.5.2, RG2.0 *affine-point-topology*, *affine-point-topology-functoriality*, *points-topological-group* all present with the content used.
- Automatic checks: all passed. Rerun here: `depcheck: 169 roadmaps, 1176 edges, 0 problem(s)`; `sections: 0 finding(s) against fe246a671668 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/ReductiveGroupsPartII/Suggested.lean` exits 0 with 11 `sorry` warnings and nothing else. No Lean declaration is added, removed or changed, so no signature comparison or one-tactic probe was due.
- Record: 126 inserted lines and 1 changed line; no heading, layer, item or declaration removed or renumbered; RG2.5.2 untouched; `metadata.toml` has `core = true`; no unit of the folder changes fingerprint; nothing changes outside the two roadmap folders and the pull request's own fingerprint record.
- Pull-request text: the description's account of RG2.5.4 (definition, five targets, six Checks, Scope line, references) agrees with the head; "the existing Tau Ceti `TauCeti.Langlands.LGroup.IsSemisimple`" is true of Tau Ceti main, not of the pin (C01).
- Filed text: none found.
- Previous review: the earlier report on this folder is of another pull request (#9836). It had no finding; its one format note, on untouched text, is N02 here.

Overlap check: read ReductiveGroupsPartIII, AdelicAlgebraicGroups, ReductiveGroups; nothing shared. L-homomorphisms between L-groups have no other owner on main or at the open heads: SmoothRepresentationsOfLocalGroups, LanglandsParametersAndPacketsDictionary and GlobalShtukasAndFunctionFieldLanglandsPartII use the word for parameters `W → ^LG` and cite RG2.5 for the L-group; the only consumer of RG2.5.4 is ModularityAndLanglandsExtensions §5.2, in this pull request.

Source independence: changed passages only; 6 passages compared with 1 source (Arthur 2003 §4; Borel not readable), none shared: the pair `(f, a)`, the general `W` and `E`, and the proof routes are not in Arthur's text. No layer is added, removed or reordered, so the arrangement was not compared.

Research link: RG2.5.4 states the L-homomorphisms of Langlands's principle of functoriality as Arthur (2003, §4) and Borel (1979, §15.1) give them, and ModularityAndLanglandsExtensions §5.2 states functoriality over a number field with them; the roadmap's buildings and parahoric layers rest on Bruhat–Tits (1972, 1984). Rests on the README and Arthur's text.

Scope: mainstream mathematics — the added section defines L-homomorphisms, stated in Arthur, Bull. Amer. Math. Soc. 40 (2003), read from the article's own first page, and Borel, Proc. Sympos. Pure Math. 33.2 (AMS, 1979), venue from the README only. Neither is by the pull request's author.

## Not verifiable

- Borel, *Automorphic L-functions*, §15.1, p. 54: the publisher's page refuses automated reading (HTTP 403) and no other legal copy was found, so the locator and its wording were not checked.
- The `TauCeti.Langlands.LGroup` declarations could not be checked at the pin, where they do not exist; they were read on Tau Ceti's main branch.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- The pinned Tau Ceti (`f98bd9c`) lacks the `TauCeti.Langlands.LGroup` declarations RG2.5.4 names; Tau Ceti main has them (`TauCeti/RepresentationTheory/Langlands/LGroup/`). Whether to move the pin before or after this merges is yours to decide.
