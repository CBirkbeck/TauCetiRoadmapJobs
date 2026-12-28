# Review of ReductiveGroupsPartII (pull request #9836 at 7c16df9)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 45 changed lines since `8c4420f`. The change adds one section, RG2.3.11 (*lang-strictly-henselian*, Lang's theorem over strictly henselian rings), as a supplier addition for CrystalsAndSyntomicWindowsPartII; the folder's text is the one the previous review read. I recomputed the statement, its special case, each step of the route and the three Checks, opened the four Tau Ceti declarations the route names and the one source locator, and all hold. The id and the place at the end of Layer RG2.3 follow the rule, and no roadmap, Mathlib or Tau Ceti states the theorem already. Accepted with two small corrections and one format note, none blocking: the *Needs:* line names a section the route only compares with and omits what the route uses; the list of downstream consumers does not name the section's consumer; the format note is on untouched text. Nothing is left for a human to decide.

## C01 — The *Needs:* line of RG2.3.11 names RG2.3.7, which the route only compares with, and omits what the route uses

An implementer scheduled from this line waits for RG2.3.7, which holds the pro-algebraic Lang theorem and the lifting targets, and is not pointed to the inputs of the proof. The line (README, RG2.3.11, line 5182) reads "*Needs:* RG2.3.7."

RG2.3.7 enters the section twice: in the remark that the case of `𝔽̄_q` with the `q`-Frobenius is *lang-theorem* (a), which is a consequence of the new statement, and in "compare the twisted-orbit argument", which is a comparison. The route itself uses three Tau Ceti declarations, all present at the pin (`TauCeti.AlgebraicGeometry.formallyEtale_iff_existsUnique_lift_quotient`, `TauCeti.AlgebraicGeometry.etale_of_formallyEtale`, `TauCeti.IsStrictlyHenselianLocalRing.existsUnique_algHom_comap_maximalIdeal_of_etale`), and two facts it names in prose only: that a point lifts along a square-zero thickening (formal smoothness of `G`), and that the kernel of `G(B) → G(B/I)` is `Lie(G) ⊗ I`, on which `f` acts through its differential.

The smallest repair would be a *Needs:* line that lists the three declarations, with the kernel step written into the route in one clause (a point `ε + D` of the kernel, `D` an `ε`-derivation into `I`, is sent by `f` to `ε + D∘f^*`, which is `ε` because `f^*` maps the augmentation ideal into its square). RG2.0 *congruence-neighbourhood-basis* describes the same kernel for affine models over `O`, and could be cited for it instead. RG2.3.7 can stay in the prose as the comparison it is.

## C02 — The list of downstream consumers does not name the roadmap that uses RG2.3.11

RG2.3.11 is stated outside the roadmap's standing setting (any strictly henselian local ring, any smooth group scheme), and a reader of this roadmap cannot see which roadmap needs it. `## Downstream consumers` (README, lines 7272–7303) records such uses, for instance ShimuraVarietiesPartII §5.4 for RG2.3.10, and says nothing of RG2.3.11. CrystalsAndSyntomicWindowsPartII, which this pull request adds, cites §RG2.3.11 in its 2.4(5) and in its supplier contracts.

One sentence at the end of that section would do, for example: "CrystalsAndSyntomicWindowsPartII 2.4(5) uses RG2.3.11 (*lang-strictly-henselian*) in its case `𝔾_aⁿ`."

## N01 — Untouched text: README, Check labels in code font that no file declares

Some Check labels are in code font, for example `twistingElement_gl_n` in RG2.5.3 (line 7024), and so read as Lean declarations, which neither `Suggested.lean` nor the libraries contain; other Check labels are in italics. The change does not touch this text.

## Previous findings

The previous review (of this pull request at `f95e1f4`) had no finding. The folder's text is unchanged since that head, so its remarks stand as they were:

- C01 (the *Needs:* line, "*Needs:* RG2.3.7."): not repaired; C01 above.
- C02 (the consumer is not listed under `## Downstream consumers`): not repaired; C02 above.
- N01 (untouched text, `twistingElement_gl_n` in code font): not repaired; N01 above.

## Verified sound

| Statement | Instances tried | Values computed (text / independent) | Result | Change |
|---|---|---|---|---|
| RG2.3.11: `Φ` formally étale (unique lift) | general: `x̃ = y·f(x′)`; `𝔾_a`, `f = x^p`, `B = 𝔽̄_p[ε]`, `y = ȳ + bε` | reduction of `y·f(x′)` is `ȳ·f(x) = Φ(x)f(x) = x`; `Φ(x̃) = y·f(x′)·f(x′)⁻¹ = y`; example `x̃ = x + bε` | holds | none |
| Kernel of reduction killed by `f` | `G` smooth, `I² = 0` | kernel `= Hom(e^*Ω, I) = Lie(G) ⊗ I`; `f` acts by `df ⊗ 1 = 0`; `f(x̃k) = f(x̃)f(k) = f(x̃)` | holds | C01 (cite it) |
| Twisted action and one orbit | `(gh)·y = gh·y·f(h)⁻¹f(g)⁻¹ = g·(h·y)`; lift `g̃ = z·f(g′)·y⁻¹` | action law holds; `g̃·y·f(g̃)⁻¹ = z`; open orbits partition the closed points of connected `G_κ̄` | one orbit; `Φ` onto `G(κ̄)` | none |
| Connected closed fibre suffices | `G_κ` connected with a rational point | connected plus rational point gives geometrically connected, so `G_κ̄` connected | holds | none |
| Onto `G(R)` | `𝔾_a` over `𝔽̄_p[[t]]`, `f = t·x^p`, `y = 1`; `R = 𝔽_p(t)^sep` | `x = 1 + t·x^p` solves to `1 + t + …`; `tX^p − X + y` has derivative `−1`, separable, root in `R` | holds | none |
| Mixed characteristic | `R = W(𝔽̄_p)`, `𝔾_m`, `f = x^p` | differential `p ≠ 0`: excluded; `f` trivial gives `Φ = id` | consistent | none |
| Field-case sentence | `R = 𝔽̄_q`, `f = F` | `Φ(x⁻¹) = x⁻¹F(x)`, the map of *lang-theorem* (a) | agrees | none |
| Special case: `d(φ∘Fr) = 0`, `Φ = 1 − φ∘Fr` | `r ≥ 1`; `r = 0` | `d(a^q) = q·a^(q−1)da = 0`; `r = 0`: `Fr = id`, differential `id` | holds; `r ≥ 1` needed | none |
| Special case `𝔾_aⁿ`, `n = 1`, `L = c` | `c = 0`; `c` a unit; `c ∈ 𝔪` | `x = y`; `cX^p − X + y` separable (derivative `−1`); residue root lifts | onto each time | none |
| Check 1 (`f = id` on `𝔾_a`) | `R = 𝔽̄_2` | `Φ(x) = x − x = 0`; misses `1` | true | none |
| Check 2 (constant `ℤ/2`) | `f = id` | `Lie = 0`; `Φ(x) = x·x⁻¹ = 1`; misses the generator; `Φ` still étale | true | none |
| Check 3 (`𝔾_m`, `f = x^p`) | `p = 2`; `p = 3`, `u = −1` | `Φ(x) = x^(1−p)`; `p = 2`: `x⁻¹`; `p = 3`: `X² + 1` has derivative `2X`, a unit at the root; root in `𝔽_9` | true | none |
| Comparison with [Milne AG], Prop. 27.54 | proof read at printed p. 487 | Milne: a closed orbit, then finitely many solutions of `g⁻¹xF(g) = x`; README says the same | correct | none |
| *Needs:* line of RG2.3.11 | route against RG2.3.7 | route uses three Tau Ceti declarations, formal smoothness, the reduction kernel; RG2.3.7 only compared or specialised | incomplete | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| RG2.3.11 | no other roadmap (only RG2.3.7 of this roadmap) | yes, on `main` | RG2.3.7 states Lang over `𝔽_q`; the route compares with it and does not use it | C01 |

- Source locators: 1 in the changed passage ([Milne AG], Prop. 27.54 and its proof, v2.00 p. 487), read on the author's page, page number from the running head: correct, and RG2.3.7 already gives this locator. No target of the seeded sample lies in the changed or affected passages; the README flags no locator as unverified.
- Library declarations opened at the Tau Ceti pin: 4. `formallyEtale_iff_existsUnique_lift_quotient` (`TauCeti/AlgebraicGeometry/Morphisms/FormallySmooth.lean`), `etale_of_formallyEtale` (`TauCeti/AlgebraicGeometry/Morphisms/Etale/FormallyEtale.lean`), `formallyEtale_qPowerFrobeniusCommGrpHom_comp_sub_id` (`TauCeti/AlgebraicGeometry/GroupScheme/Lang/Etale.lean`; `F ≫ ψ − id` over a finite field, commutative `G`, as the README says), `existsUnique_algHom_comap_maximalIdeal_of_etale` (`TauCeti/RingTheory/Henselian/Strict.lean`). The namespaces are as written. Tau Ceti's Lang theorem (`GroupScheme/Lang/Surjective.lean`) is over finite fields and for commutative groups only.
- Duplication: searched the roadmaps on `main` and the open heads for Lang's theorem with "henselian" and for the map `x·f(x)⁻¹`; none states it. NeronModelsAndSemistableAbelianVarieties names "Lang's theorem and henselian" lifting as an input in prose, with no statement. The heads of #3027, #6810 and #9115 add no RG2.3.11.
- Downstream use: CrystalsAndSyntomicWindowsPartII 2.4(5), 4 clauses: `R` strictly henselian → RG2.3.11 hypothesis; `p = 0` → special case; vector group smooth with connected closed fibre → case `𝔾_aⁿ`; `x − L(x^(p)) = y` solvable → conclusion of that case.
- Automatic checks: all passed. Rerun: `depcheck: 168 roadmaps, 1157 edges, 0 problem(s)`; `sections: 0 finding(s) against 8c4420fa5c26 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `TauCetiRoadmap/ReductiveGroupsPartII/Suggested.lean`, untouched by the change, 11 `sorry` warnings, no error. The change adds no Lean declaration, so no one-tactic probe applies.
- Record: 45 insertions, 0 deletions; nothing removed, renumbered or retitled; RG2.3.11 is the next free id after RG2.3.10, before the layer's Examples; no record line on it; no fingerprint of an existing unit changes; `metadata.toml` has `core = true`; no change outside the pull request's own folders. The description's sentences on §RG2.3.11 and "nothing else in those folders changes" agree with the head.
- Filed text: none found.

Overlap check: read ReductiveGroupsPartIII, AdelicAlgebraicGroups, ReductiveGroups. ReductiveGroups §7a.2 owns Lang's theorem for the `q`-Frobenius over finite fields (RG2.3.7 is its consumer); RG2.3.11 meets it only in the field case it names as a special case. AdelicAlgebraicGroups consumes RG2.3.7. Nothing else shared.

Source independence: changed passages only; 4 added passages (statement, special case, route, Checks) compared with 2 texts (Milne AG v2.00 §27.e, pp. 487–488; the Tau Ceti docstrings of `Lang/Etale.lean`), none shared; the open-orbit argument differs from Milne's closed-orbit one. No layer added, removed or reordered, so contents not compared.

Research link: Layer RG2.3's Lang's theorem and integral models are inputs of Kisin–Pappas (2018) and Kisin–Zhou (2025) on integral models of Shimura varieties (README, RG2.3.7). The addition carries Lang (1956) and Steinberg (1977), as cited in Milne AG v2.00 p. 488, to strictly henselian bases for CrystalsAndSyntomicWindowsPartII's Cartier sequence. Rests on the README and Milne's notes.

Scope: mainstream mathematics — the added section extends Lang's theorem (Lang, Amer. J. Math. 78, 1956; Steinberg, Contributions to Algebra, Academic Press, 1977; venues from Milne's bibliography, not publishers) to strictly henselian bases; the roadmap rests on Bruhat–Tits, Publ. Math. IHÉS 41 (1972), 60 (1984). No cited work is by the author.

## Not verifiable

- The venues of Lang (1956) and Steinberg (1977) were read in the notes and bibliography of Milne's text, not at the publishers' pages.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- none
