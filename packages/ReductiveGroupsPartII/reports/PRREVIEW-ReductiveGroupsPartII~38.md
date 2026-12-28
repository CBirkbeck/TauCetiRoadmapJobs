# Review of ReductiveGroupsPartII (pull request #9836 at f95e1f4)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 45 changed lines since `8c4420f`. The change adds one section, RG2.3.11 (*lang-strictly-henselian*, Lang's theorem over strictly henselian rings), as a supplier addition for CrystalsAndSyntomicWindowsPartII. I recomputed its statement, its special case, the steps of its route and its three Checks, and all are true. Its id and its place at the end of Layer RG2.3 follow the rule, and no roadmap, Mathlib or Tau Ceti states it already. Accepted with two small corrections and one format note, none blocking: the section's *Needs:* line names a section the route only compares with and leaves out what the route uses; the list of downstream consumers does not name the section's consumer; the format note is on untouched text. Nothing is left for a human to decide.

## C01 — The *Needs:* line of RG2.3.11 names RG2.3.7, which the route only compares with, and leaves out what the route uses

An implementer scheduled from this line waits for RG2.3.7, whose targets include the pro-algebraic Lang theorem and the jet and Greenberg realizations, and is not pointed to the inputs the proof uses. The line (README, RG2.3.11, line 5182) reads "*Needs:* RG2.3.7."

RG2.3.7 enters the section in two places only:
- the remark that the field case is *lang-theorem* (a), which is a consequence;
- "compare the twisted-orbit argument", which is a comparison.

What the route does use:
- three Tau Ceti declarations, all present at the pin: `TauCeti.AlgebraicGeometry.formallyEtale_iff_existsUnique_lift_quotient`, `TauCeti.AlgebraicGeometry.etale_of_formallyEtale` and `TauCeti.IsStrictlyHenselianLocalRing.existsUnique_algHom_comap_maximalIdeal_of_etale`;
- two facts named only in prose: the lift `x′` along a square-zero thickening (formal smoothness of `G`), and the description of the kernel of `G(B) → G(B/I)` by `ε`-derivations, on which `f` acts through its differential.

One way to repair it would be "*Needs:* RG2.0 *congruence-neighbourhood-basis* (the reduction kernel as `ε`-derivations, a computation that holds for every square-zero ideal); Tau Ceti" followed by the three declarations. If RG2.0 should not become a prerequisite, another way is to write the kernel step into the route in one clause and list only the three declarations. That clause: a point `ε + D` of the kernel is sent to `ε + D∘f^*`, which is `ε` because `f^*` maps the augmentation ideal into its square. Either way RG2.3.7 can stay in the prose as a comparison.

## C02 — The list of downstream consumers does not name the roadmap that uses RG2.3.11

RG2.3.11 is stated beyond the roadmap's standing setting (any strictly henselian local ring, any smooth group scheme) because a consumer needs it. The section `## Downstream consumers` (lines 7272–7303) records which roadmap uses which section; it does so for RG2.3.10 (ShimuraVarietiesPartII §5.4). It says nothing about RG2.3.11, so a reader of this roadmap cannot see why the section is here. CrystalsAndSyntomicWindowsPartII, which this pull request adds, cites §RG2.3.11 at its 2.4(5) and in its supplier contracts.

One sentence at the end of that section would do, which the rule on supplier additions allows. For example: "CrystalsAndSyntomicWindowsPartII 2.4(5) uses RG2.3.11 (*lang-strictly-henselian*) in its case `𝔾_aⁿ`: over a strictly henselian ring with `p = 0`, `x ↦ x − L(x^(p))` is onto `Rⁿ`."

## N01 — Untouched text: README, Check labels in code font that no file declares

Some Check labels are in code font, for example `twistingElement_gl_n` in RG2.5.3 (line 7024), and so read as Lean declarations that neither `Suggested.lean` nor the libraries contain; other Check labels in the README are in italics. This change does not touch that text. The note is carried over from the previous review.

## Previous findings

The previous review on the board (of pull request #9115 at `a2a5ef8`) raised R01, C01 and C02 on three targets that pull request adds to RG2.4.2–RG2.4.4 (*cell-product-support*, *translation-length-absolute-roots*, *iwasawa-iwahori*). None of these targets is in this head, so those remarks do not apply to it. Its N01 is on untouched text, is not repaired, and is carried as N01 above.

## Verified sound

| Statement | Instances tried | Values computed (text / independent) | Result | Change |
|---|---|---|---|---|
| RG2.3.11: `Φ` is étale (the route's unique lift) | `𝔾_a`, `f` the `p`-power, `B = 𝔽̄_p[ε]`, `y = ȳ + bε`, `x − x^p = ȳ` | text `x̃ = y·f(x′)`; computed `x̃ = x + bε`, `Φ(x̃) = x + bε − x^p = y`; another lift fails | holds | none |
| same, closed fibre disconnected | constant `ℤ/2` over strictly henselian `R`, `f = id` | both components map isomorphically onto the identity component: étale; image `{1}` | étale holds, onto fails, as Check 2 says | none |
| RG2.3.11: onto `G(R)` | `𝔾_a` over `𝔽̄_p[[t]]`, `f(x) = t·x^p`, `y = 1` | iteration `x = 1 + t·x^p` gives `1 + t + t^{p+1} + …`, which converges | holds | none |
| same, imperfect separably closed field | `R = 𝔽_p(t)^sep`, `𝔾_a`, `f(x) = t·x^p` | `tX^p − X + y` has derivative `−1`: separable, so it has a root in `R` | holds | none |
| same, mixed characteristic | `R = W(𝔽̄_p)`, `𝔾_m` | `f = x^p` has differential `p ≠ 0`, so it is excluded; `f ≡ 1` gives `Φ = id` | consistent (the hypothesis is sufficient, not claimed necessary) | none |
| same, non-commutative; the field-case sentence | `GL_2` over `𝔽̄_p`, `f` the entrywise `p`-power | `Φ(x^{-1}) = x^{-1}F(x)`, the Lang map of *lang-theorem* (a) | agrees | none |
| Special case: `d(φ∘Fr) = 0` | `Fr^*(a⊗1) = a^q`, `q = p^r`; `r = 0` | `d(a^q) = q·a^{q−1}da = 0` for `r ≥ 1`; for `r = 0`, `Fr = id` has differential `id` | holds; `r ≥ 1` needed | none |
| Special case `𝔾_aⁿ`, `n = 1`, `L = c` | `c = 0`; `c` a unit; `c ∈ 𝔪` | `x = y`; `cX^p − X + y` separable; residue root `ȳ` with derivative `−1` lifts | onto in each case | none |
| Check 1 (`f = id` on `𝔾_a`) | `R = 𝔽̄_2` | `Φ = 0`; image `{0}` misses `1` | true; negative control | none |
| Check 2 (constant `ℤ/2`) | `R` strictly henselian, `f = id` | `Lie = 0`; `Φ ≡ 1`; `G(R) = ℤ/2`, generator missed | true | none |
| Check 3 (`𝔾_m`, `f(x) = x^p`) | `p = 2`; `p = 3`, `u = −1` over `𝔽̄_3` | `Φ(x) = x^{1−p}`: `p = 2` gives `x^{-1}`; for `p = 3`, `x² = −1`, `x = i ∈ 𝔽_9` | true | none |
| Route: orbit maps étale, so one orbit | orbit map `g ↦ g·y·f(g)^{-1}` over `κ̄` | lift `g̃ = z·f(g′)·y^{-1}` reduces to `g` and maps to `z`; open orbits cover the closed points of connected `G_κ̄` | holds | none |
| Comparison with [Milne AG], Prop. 27.54 | text read at printed p. 487 | Milne: closed orbit, then finitely many solutions of `g^{-1}xF(g) = x`; matches the README's description | correct | none |
| *Needs:* line of RG2.3.11 | route against RG2.3.7 | route uses three Tau Ceti declarations, formal smoothness and reduction-kernel derivations; RG2.3.7 only compared or specialised | incomplete | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| RG2.3.11 | no other roadmap (only RG2.3.7 of this roadmap) | yes, on `main` | no: RG2.3.7 is Lang over finite fields and lifting over complete DVRs; the route only compares with it | C01 |

- Source locators: 1 in the changed passage ([Milne AG], Prop. 27.54 and its proof, v2.00 p. 487), read on the author's page: correct. Also read: 12.5, pp. 184–185, for the repair offered in C01. No target of the seeded sample lies in the changed or affected passages, and the README flags no locator as unverified.
- Library declarations opened at the Tau Ceti pin: 4. `formallyEtale_iff_existsUnique_lift_quotient` (`TauCeti/AlgebraicGeometry/Morphisms/FormallySmooth.lean`), `etale_of_formallyEtale` (`…/Morphisms/Etale/FormallyEtale.lean`), `formallyEtale_qPowerFrobeniusCommGrpHom_comp_sub_id` (`…/GroupScheme/Lang/Etale.lean`: `F ≫ ψ − id`, which is `−Φ` for `f = ψ∘F`, over a finite field) and `existsUnique_algHom_comap_maximalIdeal_of_etale` (`TauCeti/RingTheory/Henselian/Strict.lean`). Each says what the route uses. Tau Ceti has Lang's theorem only over finite fields (`…/Lang/Surjective.lean`).
- Duplication: no roadmap on `main` or at an open head states the theorem (searched for Lang's theorem with "henselian", and for the zero-differential hypothesis). Tau Ceti does not either.
- Cross-roadmap citations: the new section cites none. Downstream use: CrystalsAndSyntomicWindowsPartII 2.4(5), 4 clauses: `R` strictly henselian → RG2.3.11 hypothesis; `p = 0` in `R` → special case; `𝔾_a^I` smooth with connected closed fibre → special case `𝔾_aⁿ`; `x ↦ x − L(x^(p))` onto → RG2.3.11 conclusion, case `𝔾_aⁿ`.
- Automatic checks: all passed. Dependency check rerun: `depcheck: 166 roadmaps, 1124 edges, 0 problem(s)`. Section check rerun: `sections: 0 finding(s) against 8c4420fa5c26 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `TauCetiRoadmap/ReductiveGroupsPartII/Suggested.lean`, untouched by the change, gives 11 `sorry` warnings and no error. The change adds no Lean declaration, so no one-tactic probe applies.
- Record: 45 insertions, 0 deletions; no layer, section or item removed, renumbered or retitled; RG2.3.11 is the next free id after RG2.3.10, placed before the layer's Examples. The heads of #3027 and #9115 add no RG2.3.11. No fingerprint changes. `metadata.toml` has `core = true`. The description's sentences on §RG2.3.11 and "nothing else in those folders changes" agree with the head.
- Filed text: none found.

Overlap check: read ReductiveGroupsPartIII, AdelicAlgebraicGroups, ReductiveGroups. ReductiveGroups Layer 9E states Lang–Steinberg surjectivity over `𝔽̄_q` for Steinberg endomorphisms; it meets RG2.3.11 only in the Frobenius case, which RG2.3.7 already owns. AdelicAlgebraicGroups consumes RG2.3's Lang's theorem. Nothing else is shared.

Source independence: changed passages only; 4 added passages (statement, special case, route, Checks) compared with 2 texts (Milne AG v2.00 §27.e, pp. 487–488; the Tau Ceti module docstrings of `Lang/Etale.lean` and `Lang/Surjective.lean`), none shared; the orbit argument differs from Milne's. No layer added, removed or reordered, so contents not compared.

Research link: Layer RG2.3's Lang's theorem and integral models are inputs of Kisin–Pappas (2018) and Kisin–Zhou (2025) on integral models of Shimura varieties (README, RG2.3.7). The addition carries Lang (1956) and Steinberg (1977), read in Milne AG v2.00 p. 488, to strictly henselian bases for CrystalsAndSyntomicWindowsPartII's Cartier sequence. Rests on the README and Milne's notes.

Scope: mainstream mathematics — the added section extends Lang's theorem (Lang, Amer. J. Math. 78, 1956; Steinberg, Contributions to Algebra, Academic Press, 1977; venues from Milne's bibliography, not publishers) to strictly henselian bases; the roadmap rests on Bruhat–Tits, Publ. Math. IHÉS 41 (1972), 60 (1984). No cited work is by the author.

## Not verifiable

- The venues of Lang (1956) and Steinberg (1977) were read in the bibliography of Milne's notes, not at the publishers' pages.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- none
