# Review of AbelianSchemesAndArithmeticModuli (pull request #9836 at 6850ec4)
**Verdict:** accepted

**Summary.** Accepted: this head repairs the one finding of the previous review by including §A2.12 (biextensions by `𝔾_m`), and no finding remains. The new section's definition, its three clauses, its route and its four Checks were recomputed and hold; the extended needs line of §A4.15, the new supplier contract and the eighteen `editorial` fingerprint entries are correct. There are three small corrections and two format notes, none blocking. One point is left for the human reviewers: the text of SGA 7 I, Exposé VII, could not be read.

## C01 — The description says the fingerprint classifications are not recorded, and this head records them

The description's validation paragraph ends "The scoped dependency entries require editorial fingerprint classifications, which are not recorded in this change." At this head `goals/fingerprint-changes/AbelianSchemesAndArithmeticModuli-aab451e0.toml` classifies all eighteen changed units of this folder (Layer A4 and §§A4.1–A4.14) as `editorial`. The sentence would be right as: "The scoped dependency entries are classified `editorial` in `goals/fingerprint-changes/AbelianSchemesAndArithmeticModuli-aab451e0.toml`."

## C02 — Two ids of this folder are added by two open pull requests each

§A2.12 is added here and by #9810, as the same section: the two copies differ only in the citation key of line 1200 (`SGA7VII` here, `SGA 7 I` there), in the needs line (`§§1.15 and 1.16` here, `§1.15` there) and in the second Check (normalised over a base here, over a field there). §A4.15 is added here ("The vector extension of a biextension") and by #9835 on another subject. The description discloses both and orders #9810 first. For §A4.15 the second to merge renumbers its addition and its citations; for §A2.12 the second to merge keeps one copy under the id, and nothing is asked at this head.

## C03 — The last Check of §A2.12 lists all splittings only over a connected base

In the Check of §A2.12 at lines 1245–1246, "the splittings of the row extension at `0` are `y ↦ (y^a, y)`, one for each `a ∈ ℤ`" is the full list when `S` is connected, since `Hom(𝔾_m, 𝔾_m)` is then `ℤ`. Over `S = Spec(k × k)` the exponent may be `a` on one component and `b` on the other, so there are more. What the Check tests (the splitting is not unique when `Hom(Y, 𝔾_m) ≠ 0`) holds over every nonempty base. "for connected `S`" after "`Y = 𝔾_m`" would make the list exact.

## N01 — The class `[B]` in §A2.12 (1) is not said to be the class of the line bundle

At line 1215, `(1 × g)^*[B] = (f × 1)^*[C]` would read unambiguously as an equality in `Pic(X ×_S Y′)`; for abelian `X` and `Y′` this is the same as equality of classes of biextensions, by the uniqueness clause just before it.

## N02 — The reference to SGA 7 I ends with a phrase about bookkeeping

The entry at lines 5612–5614 ends "cited by its locator", which says nothing about the source, and the citation at line 1200 names the whole exposé. A number inside the exposé for the definition of a biextension would serve a reader better, if the author has one to hand.

## Previous findings

- R01 — repaired: "### A2.12 Biextensions by the multiplicative group" stands at line 1193, at the end of Layer A2, and its clause (2) states the Baer sum, the split row at `0` and the pull-back of rows that §A4.15 uses.
- C01 — repaired: "*Needs:* A4.2, A2.12; SchemeAndStackFoundations §§1.15 and 1.16; JetSchemesAndArcSpaces §5.2; Tau Ceti `CategoryTheory.ShortComplex.baerSum`, `CategoryTheory.ShortComplex.ShortExact.extClass_baerSum`", with matching lines in the layer's Dependencies and a supplier contract.
- C02 — not repaired, and nothing is asked at this head: #9835 still adds another §A4.15; written again as C02 above.
- N01 — repaired: clause (b) now reads "over a pair of homomorphisms `(f : X → X′, g : Y′ → Y)`".

## Verified sound

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| A2.12 | SchemeAndStackFoundations §1.15 | yes, main, "Torsors, torsor classes and the multiplicative group" | yes | Torsors under a flat, locally finitely presented group; `𝔾_m` qualifies. |
| A2.12 | SchemeAndStackFoundations §1.16 | yes, main, "Contracted products and twisting" | yes | Contracted product and push-forward of torsors, for Baer sums of rows. |
| A4.15 | SchemeAndStackFoundations §1.15 | yes, main | yes | As above; gluing of locally trivial vector torsors. |
| A4.15 | SchemeAndStackFoundations §1.16 | yes, main | yes | Contracted product of `pr_1^*P` and `pr_2^*P` in clause (c). |
| A4.15 | JetSchemesAndArcSpaces §5.2 | yes, main, "Kernels of truncation" | yes | Stated for every group scheme; at `m = 0` the kernel of `J_1 G → G` is `Hom(e^*Ω_G ⊗ O_T, uO_T)`; smoothness is used there only for exactness. |

Own sections cited by A2.12 (A0.3, A1.1, A1.2, A2.2, A2.3) and by A4.15 (A4.2, A2.12) exist at this head and state what is used: A0.3 (1) gives `O_T ≅ (π_T)_*O_(A_T)` universally; A1.1 that products of abelian schemes are abelian schemes; A1.2 (3) that a homomorphism zero on one geometric fibre per component is zero; A2.2 the doubly rigidified Poincaré bundle with rigidifications agreeing at the origin; A2.3 the normalised Mumford bundle as `(id × φ_L)^*P` and `φ_L` a homomorphism.

| statement | instances tried | values computed on the construction side | values required by the statement | result; change |
|---|---|---|---|---|
| A2.12 definition: row extension | Trivial `L`, identity laws | Frames of `O` on `x × Y` = `𝔾_m × Y`, product law | Commutative extension `1 → 𝔾_m → E_x → Y → 0` | Holds. |
| A2.12 (1): one unit for both laws | First law unit `e₁`, second `e₂ = c·e₁` on the line `L_(0,0)` | The two decompositions of `L_(0,0)` into four factors give `a·c²` and `a·c` | Compatibility forces `c² = c`, so `c = 1` | One frame at the origin normalises both laws, as stated. |
| A2.12 (1): existence and uniqueness | Additivity bundle trivial on `X ×_S X ×_S Y`; two trivialisations `σ`, `uσ` | `u ∈ Γ(S, O)^×` by A0.3 (1); at the origin `σ(e) = e ⊗ e` and `uσ(e) = u·e ⊗ e` | Exactly one normalised trivialisation: `u = 1` | Holds; "trivial on the axes" follows from additivity at `x = x′ = 0` (harmless). |
| A2.12 (1): commutativity, associativity | `σ_(x,x′)` against the swap of `σ_(x′,x)` | Both send `e` to `e ⊗ e` at the origin; quotient is a unit from `S` equal to `1` | Equal | Holds. |
| A2.12 (1): morphisms | `φ`, `φ′` two isomorphisms respecting units | `φ′ = vφ`, `v` a unit of `X ×_S Y` with `v(0,0) = 1`, so `v = 1` | At most one | Holds. |
| A2.12 (1): existence of a morphism | `(1 × g)^*B`, `(f × 1)^*C` on `X ×_S Y′` with isomorphic line bundles | Any `φ` sends `e_B` to `u·e_C`; `φ/u` respects units | A morphism exists iff the classes agree | Holds; N01 on the notation. |
| A2.12 (1): Poincaré bundle | Second variable; first variable | Second: group law of `A^∨` is tensor product of rigidified bundles. First: `φ_(P)` over `A^∨` is a homomorphism (A2.3), zero over the origin of `A^∨`, so zero (A1.2 (3)) | Both additivity bundles trivial | Holds from A2.2, A2.3, A1.2. |
| A2.12 (2): rows under a morphism | Row of `(f × 1)^*C` at `x`; row of `(1 × g)^*B` at `x` | `C_(f x)` over `Y′`; `g^*(B_x)` over `Y′` | Identified | Holds; direction of `g` agrees with A4.15 (b). |
| A2.12 (2): splitting at `0` | Two splittings `s`, `t` of the row at `0` | `t/s : Y → 𝔾_m` a homomorphism | Unique iff `Hom(Y, 𝔾_m) = 0` | Holds. |
| A2.12 (3): lifting | `y : T → Y`, row at `x` | Lifts of `y` = frames of `(x, y)^*L` | Exists iff `L_(x, y)` trivial on `T` | Holds. |
| Check 2 (normalised Mumford bundle) | `L = O(e)` on an elliptic scheme; restriction to `E × e` | `L ⊗ L^(−1) ⊗ π^*e^*L^(−1) ⊗ π^*e^*L = O`; without the last factor `π^*(e^*L)^(−1)` | Trivial on the axes; `e^*O(e)` is the inverse Hodge bundle, nontrivial in general | Holds; agrees with the bundle of A2.3. |
| Check 3 (`X = Y = ℤ`) | `φ(m, n) = u^(mn)`; `u = 1, −1` | `φ(m + m′, n) = φ(m, n)φ(m′, n)`; `φ(0, 0) = 1`; `φ(1, 1) = u` | Automorphism, `1` at the origin, not the identity for `u ≠ 1` | Holds; over `𝔽₂` only `u = 1`, as the Check says. |
| Check 4 (`Y = 𝔾_m`) | `a = 0, 1, −1`; `S = Spec(k × k)` | `y ↦ (y^a, y)` is a splitting for each `a`; on two components also `(a, b)` with `a ≠ b` | "one for each `a ∈ ℤ`" | Non-uniqueness holds; list complete only for connected `S`: C03. |
| A4.15 (b), reworded | `g = [n]` on `𝔾_a`, `n = 0, 1, 2` | Splittings pull back by `δ ↦ δ ∘ dg = nδ` | Transpose of `dg` | Unchanged by the rewording. |
| "From JetSchemesAndArcSpaces" | `G = μ_p`, `α_p` over `𝔽_p`; `𝔾_m` | Kernel of `G(T[u]/u²) → G(T)`: `{1 + bu}` with no condition in characteristic `p`; `1 + uT` for `𝔾_m` | Lie functor for nonsmooth groups at level zero | Holds. |

Rows for untouched statements stand as in the previous review, of `7c16df9`.

- Sources: the seeded sample falls in untouched text and none of it in the changed passages; 0 locators into readable sources were added; the one added citation (SGA 7 I, Exposé VII) is uncertified and was not opened.
- Library: opened `CategoryTheory.ShortComplex.baerSum` and `CategoryTheory.ShortComplex.ShortExact.extClass_baerSum` in `TauCeti/Algebra/Homology/Ext/BaerSum.lean` at the pin; no declaration on biextensions exists in the pinned Mathlib or Tau Ceti.
- Citations: 5 cross-roadmap citations of the changed sections resolved on main (table above); 7 own-section citations resolved at this head.
- Automatic checks: every automatic check passed at this head, the targeted build and the supplier-gap check included; the dependency check and the section check were run again (output below).
- Elaboration: `lake env lean` on `TauCetiRoadmap/AbelianSchemesAndArithmeticModuli/Suggested.lean` gives 21 warnings, all `sorry`; the file is unchanged by the pull request.
- Record: 127 insertions and 0 deletions against the merge base; no layer or item removed or retitled; §A2.12 stands after §A2.10 at the end of Layer A2 (the id §A2.11 is the one #9810 adds; it is not reused). Fingerprints: 18 units of this folder (Layer A4, §§A4.1–A4.14) recorded `editorial`; the only change behind them is four lines of the layer's Dependencies scoped to §A4.15, so the kind is right.
- Pull-request text: read against this head; one sentence is out of date (C01); the additions, the new supplier and the two shared ids are stated. Nothing changes outside the pull request's own folders and its record file.
- Filed text: none found.

Dependency-check output:

```text
depcheck: 168 roadmaps, 1152 edges, 0 problem(s)
```

Section-check output:

```text
sections: 0 finding(s) against 8c4420fa5c26 (CYCLE, UNRESOLVED and HELD block)
```

Overlap check: read NeronModelsAndSemistableAbelianVarieties, JacobianChallengePartII and FiniteFlatGroupsAndIntegralPadicHodgeTheory as in the previous review; nothing shared. Biextensions by `𝔾_m` are owned here: AbelianDualityAndLifting §3.6 (#9810) and CrystalsAndSyntomicWindowsPartII cite §A2.12, and no other roadmap on main or open defines them. The two shared ids are C02.

Source independence: changed passages only; 0 passages could be compared with a source, since the one source the change cites, SGA7VII (1 of 1 locators), is uncertified and its text was not read; §A2.12 was compared with the copy in #9810, by the same author, and differs in three places. The route of §A2.12 is a derivation from A0.3, A2.2 and A2.3. No layer is added, removed or reordered.

Research link: README A4.2 relates vector extensions to Mazur–Messing (1974), through Maculan and Illusie, and to degree-one de Rham cohomology. CrystalsAndSyntomicWindowsPartII §3.5 uses A4.15 to construct notes and pulses on its stated route toward function-field Birch–Swinnerton-Dyer comparisons. This connection is recorded from the two READMEs.

Scope: mainstream mathematics — the added §A2.12 is the repair the previous review asked for; biextensions by `𝔾_m` are those of Grothendieck, SGA 7 I, Exposé VII (Springer LNM 288, 1972; venue as the bibliography gives it, text not opened). §A4.15 and the roadmap stand as in the previous review; a maintainer ruled the pull request in scope.

## Not verifiable

- SGA7VII, Exposé VII: settled as uncertified; its text was not read, so the citation in §A2.12 and the wording against it were not checked.
- Mazur–Messing, Springer LNM 370 (1974): not read; carried from the previous review.

## Source issues

- none

## For the human reviewers

- Not tested: the only source the changed passages cite, SGA 7 I Exposé VII (`SGA7VII`, cited in §A2.12, `README.md` line 1200), is uncertified; its wording and arrangement were not compared with the new section.
