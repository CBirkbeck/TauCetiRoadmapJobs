# Review of BraidedFusionAndModularData (pull request #6418 at 3d87a8c)

**Verdict:** accepted

**Summary.** An incremental re-review of the 92 lines changed since `3afc548`. The one finding of the previous review is repaired: §4.7 now states the cyclotomic S-matrix input (EGNO Theorem 8.14.7) as a target over the general field, derives it from §3.3 and the pinned Kronecker–Weber theorem, and obtains modularity of the centre over `k` from §2.3, §1.2 and §3.3. All six earlier small corrections and the three format notes are repaired too. No finding remains; one small correction and one format note, neither blocking. Nothing for a human beyond the facts listed at the end.

## C01 — The *Needs:* line of §4.7 still lists sections that are over ℂ or that the route does not use

An implementer reading "*Needs:* §§1.1–1.2, 2.1–2.3, 3.1–3.3, 4.1–4.2" (line 436) is put behind the complex-only §§2.1–2.2 and 3.1–3.2, which cannot serve a statement over a general `k` and whose general-field versions (the square identity, the fusion-character identity, the Gauss-sum relations) are all in §3.3; the text of §4.7 itself now says to avoid the complex-only statement of §2.3. The proof of EGNO Theorem 9.3.11 (EGNO lines 14201–14223) uses modularity of the centre, Corollary 8.14.5, Theorem 8.14.7, Lemma 9.3.10 and Exercise 9.3.12; the proof of Theorem 8.14.7 (EGNO lines 11362–11433) uses the characters, the orthogonality relation and Kronecker–Weber. Neither uses the Gauss sums or projective action (§§3.1–3.2), the finite-order twists (§4.1, as the section says itself) or §4.2.

The line would be right as "§§1.2, 2.3 (first paragraph), 3.3; BasedRingsAndFusionGradings §§4.1–4.2; PivotalSpherical §§6.8, 11.1–11.5; `TauCeti.ClassFieldTheory.kroneckerWeber`", with §1.1 kept only if its trace conventions are meant.

## N01 — EGNO introduces Theorem 8.14.7 for `k = ℂ`

The sentence before the theorem in EGNO places it over `k = ℂ` (printed p. 228); §4.7 cites it for a general algebraically closed field of characteristic zero. The printed proof uses only automorphisms of `k`, a square root of `dim(C)` and Kronecker–Weber, so it holds there; a clause such as "stated there over `ℂ`; the same proof works over `k`" would tell the reader that the general-field statement is this roadmap's target.

## Previous findings

- R01 — repaired: §4.7 (lines 414–422) "for every modular category there is a root of unity ξ∈k such that every S_XY lies in ℚ(ξ) inside k ([EGNO] Theorem 8.14.7). Derive this from §3.3's exhaustive description … `TauCeti.ClassFieldTheory.kroneckerWeber`"; §3.3 and the declaration are on the *Needs:* line and in the contract; the difference from ModularCategoryCongruenceAndGalois Layer 3 is stated. The residue of the *Needs:* line is C01 above.
- C01 — repaired: §§4.4–4.6 cite [GN] Lemmas 6.5–6.6, Proposition 6.7; Theorem 6.8, Corollaries 6.9–6.10, Theorem 4.16, Remark 4.7(6); Lemmas 6.1–6.2, Theorem 6.3, equations (16)–(17); the reference is arXiv:math/0610726v2, §§4, 6.1–6.2.
- C02 — repaired: "**Finite-level refinement.** Let C be a ribbon fusion category over an algebraically closed characteristic-zero field k … twist scalars θ_i∈kˣ"; "For an arbitrary braided fusion category over k".
- C03 — repaired: "Follow the categorical-dimension weighting and three finite sums in the proof of [EGNO] Corollary 8.18.2(i) … that proof does not use a positive eigenvector."
- C04 — repaired: §4.6 *Needs:* and the contract name `TauCeti.monoidalAutCharacterEquiv`.
- C05 — repaired: the description now says "Its additions are §§4.4–4.7 and `cyclotomic_character_values`, consuming BasedRingsAndFusionGradings and the FuchsianOrbifolds Layer 2 comparison."
- C06 — repaired: the description says "this PR should merge before #6762 and #6845; those two branches should then rebase their BraidedFusionAndModularData changes on this one."
- N01 — repaired: the docstring of `ProjectivelyCentralize` reads "scalar double braiding of simple `X` and `Y` … Its use below is restricted to simple representatives."
- N02 — repaired: the root-stack sentence is gone; the prerequisites stand on a line "*Needs for this refinement:*".
- N03 — repaired: the opening says "For an arbitrary fusion category, §4.7 proves the cyclotomic character-value theorem"; the [EGNO] entry lists §9.3 and Theorems 8.14.7 and 9.3.11; §4.7 says "semisimplicity after scalar extension".

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §4.7 cyclotomic S-matrix input over `k` | Vec; semion; Fibonacci; Ising | `S=(1)`; `[[1,1],[1,−1]]`; entries `1, φ, −1` with `φ=−ζ₅²−ζ₅³`; entries `1, ±√2, 0` with `√2=ζ₈+ζ₈⁻¹` | in `ℚ`, `ℚ`, `ℚ(ζ₅)`, `ℚ(ζ₈)` | none |
| §4.7, "twists alone do not supply S-entries" | Ising | `θ_σ` of order 16, `√2∈ℚ(ζ₈)`: obtained from the Galois argument, not from `θ` | sentence true | none |
| §4.7, Kronecker–Weber as pinned | `L=ℚ(√2)` | abelian of conductor 8; declaration gives `L →ₐ[ℚ] CyclotomicField n ℚ`, `n≠0`; `ξ` = image in `k` of a primitive `n`-th root | fits the use | none |
| §4.7, modularity of the centre over `k` | `Z(Vec(C₂))` | §2.3 first paragraph (factorizable, any `k`), §1.2 (`C′≃Vec`), §3.3 (`det S≠0` iff unit only transparent); `S` is `4×4` of `±1`, `det=16` | chain supplied over `k` | none |
| §4.7, route against *Needs:* | proofs of EGNO 8.14.7 and 9.3.11 | inputs: characters, orthogonality, Kronecker–Weber, centre modular, induction, codegree idempotent; none of §§3.1–3.2, 4.1–4.2 | over-listed | C01 |
| §4.1 refinement, rank argument over `k` | semion; Fibonacci; a rational solution `t` of the system | rows `e₀, 4e_σ`: rank 2, `Δ=4`, `θ⁴=1` (`θ_σ=i`); Fibonacci `θ⁸=θ³`; weighting gives `D²d_m·t_m=0` in a number field, `D²d_m≠0`, so `t=0` | rows span `ℚ^I`; needs `dim(C)≠0` as stated | none |
| §4.1 refinement, field | `TauCeti.globalDim_ne_zero` | stated for algebraically closed `k` of characteristic zero | supplies the nonvanishing over `k` | none |
| `ProjectivelyCentralize` docstring | semion, `𝟙⊕σ` against `σ` | double braiding `diag(1,−1)`: not scalar; simple pairs scalar | docstring now restricts to simples | none |

The rows of the previous reviews for untouched statements stand as in the previous review, of `3afc548`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.1 refinement | PivotalSpherical §2.1 | yes, at this head | yes | scalar traces |
| §4.1 refinement | PivotalSpherical §6.8 | yes, at this head | yes | pivotalization, two lifts of each simple, forgetful functor; characteristic not two |
| §4.4 | BasedRingsAndFusionGradings §3.4 | yes, at this head | yes | commutator closure |
| §4.4 | PivotalSpherical §§6.3, 10.1 | yes | yes | pseudo-unitarity; spherical/ribbon comparison |
| §4.5 | BasedRingsAndFusionGradings §§3.1–3.2, 3.4 | yes | yes | gradings, universal grading and central series |
| §4.5 | PivotalSpherical §6.3 | yes | yes | canonical positive structure |
| §4.6 | BasedRingsAndFusionGradings §§1.2, 3.2 | yes | yes | arithmetic of based rings; universal grading |
| §4.6 | PivotalSpherical §6.3 | yes | yes | as above |
| §4.7 | BasedRingsAndFusionGradings §§4.1–4.2 | yes | yes | semisimplicity after scalar extension, irreducible characters, formal codegrees |
| §4.7 | PivotalSpherical §§6.8, 11.1–11.5 | yes | yes | pivotalization; induction, centre, its dimension and ribbon structure |
| §4.7 | ModularCategoryCongruenceAndGalois Layer 3 | yes, on main | named as not a supplier | it consumes §3.3 of this roadmap; no edge is added |

- Source locators read at the text: EGNO Theorem 8.18.1 and Corollary 8.18.2(i) with proof (EGNO lines 11695–11768); Theorem 8.14.7 with proof (EGNO lines 11357–11433); Lemma 9.3.10 and Theorem 9.3.11 with proof (EGNO lines 14186–14223); GN v2 statements 4.7(6), 4.16, 6.1–6.3, (16)–(17), 6.5–6.10 (GN lines 436–749). Of the seeded targets, 4.1, 4.4, 4.5 and 4.7 lie in the changed text.
- Library declarations opened at the pin: `TauCeti.ClassFieldTheory.kroneckerWeber` (`TauCeti/NumberTheory/ClassFieldTheory/ClassFields/KroneckerWeber.lean`), `TauCeti.monoidalAutCharacterEquiv` (`TauCeti/CategoryTheory/Monoidal/Grading/Classification.lean`), `TauCeti.globalDim_ne_zero` (`TauCeti/CategoryTheory/Monoidal/Pivotal/Character.lean`).
- Cross-roadmap citations resolved: 11 rows above; PivotalSpherical and BasedRingsAndFusionGradings are unchanged since `3afc548`.
- Dependency check: `depcheck: 41 roadmaps, 135 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: 18 `sorry` warnings, nothing else. The diff changes one docstring and no statement.
- Record: the diff removes no heading, layer or item. No file changes outside the ten folders of the pull request.
- Overlaps: no cited id is dropped or defined only by an open revision; the description now states the order against the two pull requests that conflict in this README.

Overlap check: read PivotalSpherical, ConcreteFusionCategories, TensorGroupActionsAndEquivariantization, BasedRingsAndFusionGradings, ModularCategoryCongruenceAndGalois; the existence form of S-matrix cyclotomicity (some `ξ`, no level) is owned here in §4.7, the level form by ModularCategoryCongruenceAndGalois Layer 3, and §4.7 says so.

Source independence: changed passages only: 3 passages compared with 2 sources (EGNO, GN), none shared beyond statements and standard names; largest share EGNO, about 29 of 48 locators; the diff adds no layer, so the arrangement was not compared again.

Research link: Layer 4 states the Anderson–Moore–Vafa finite-order theorem (Vafa 1988; EGNO §8.18), the centralizer results of Drinfeld–Gelaki–Nikshych–Ostrik (2010), the nilpotent modular results of Gelaki–Nikshych, and the cyclotomicity of characters of fusion Grothendieck rings (EGNO Theorem 9.3.11), used by FusionArithmeticAndLifting. Rests on the README and on EGNO, DGNO and GN as read.

Scope: mainstream mathematics — headline targets are in Etingof–Gelaki–Nikshych–Ostrik, Tensor Categories, AMS Mathematical Surveys and Monographs 205 (2015), venue read from the book's title pages; Drinfeld–Gelaki–Nikshych–Ostrik and Gelaki–Nikshych read as arXiv texts, their journals not verified; no cited work is by the pull request's author.

## Not verifiable

- Vafa, "Toward classification of conformal theories", Physics Letters B 206 (1988): not read.
- The original articles EGNO's notes credit for Theorems 8.14.7 and 9.3.11 were not read; §4.7 was checked against EGNO only.

## Source issues

- **Misprint** in EGNO at the proof of Theorem 8.14.7, printed p. 229: the source writes a letter `h` twice in the commutation computation for the two automorphisms `g` and `f`; it should be `f` in both places; affects nothing.

## For the human reviewers

- **Scope / sources.** About 29 of the README's 48 source locators are to one textbook (EGNO 2015), read from an author's page; §§4.4–4.6 rest on Gelaki–Nikshych, now cited as arXiv:math/0610726v2 by its theorem numbers; Vafa 1988 is cited and was not read.
- **Authorship.** The README (lines 22–25) states that drafting was AI-assisted; the description says that no Lean or Lake was run locally.
