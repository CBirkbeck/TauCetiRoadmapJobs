# Review of LanglandsParametersAndPacketsDictionary (pull request #7670 at e3411f0)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 25 changed lines since `8c9484b`. The new §3.4 and the two added supplier-list lines were checked statement by statement: every identity of §3.4 and all three Checks were recomputed and hold, the two Buzzard–Gee locators were read at the source, and each supplier section and library declaration on its `*Needs:*` line was opened. No finding; two small corrections and three format notes, none blocking. One point is left to the human reviewers: another open pull request adds the same object to this roadmap under a different id.

## C01 — Pull request #7668 adds the same class to this roadmap as §3.1b, and the two heads conflict with no stated order

A reader of the two pull requests finds the conjugacy class of `α = λ(i) μ(i) r(j)` of Buzzard–Gee, Lemma 2.3.2, planned twice in Layer 3 of this README: here as §3.4, and in #7668 as §3.1b ("The complex-conjugation class of a real L-algebraic parameter"), preceded there by a §3.1a that defines L-algebraic parameters by the same criterion (a morphism of algebraic groups evaluated at `(z, z̄)`). Both place the element in `Ĝ(ℂ) ⋊ Gal(ℂ/ℝ)`, and both change the entry for ReductiveGroups §4.2 in the supplier contracts, so the heads do not merge. Whichever lands second has to be rebased and must then cite the other's section instead of stating the class again; GaloisParametersForLAlgebraicRepresentations cites §3.4 in its §§4.1, 4.2 and its contracts, so if #7668 lands first those citations move to §3.1b. The description would say which order is intended.

## C02 — §3.4 cites Buzzard–Gee, which the References do not list

§3.4 (lines 773 and 778) gives Definition 2.3.1 and Lemma 2.3.2 of Buzzard–Gee by a link only, and `## References` has no entry for the paper, so a reader cannot tell which version the numbering belongs to. An entry in the list's form would do: K. Buzzard, T. Gee, *The conjectural connections between automorphic representations and Galois representations*, in *Automorphic Forms and Galois Representations*, vol. 1, Cambridge University Press (2014), 135–187; arXiv 1009.0785v3. In v3 both statements begin on printed page 12, and the lemma's proof is on page 13.

## N01 — Layer 3's Dependencies and the Tau Ceti contracts do not name what §3.4 adds

The `### Dependencies` of Layer 3 (line 795) lists neither ReductiveGroupsPartII §§RG2.0a.3 and RG2.5.1 nor ReductiveGroups §§3.3, 4.2, 4.3 and 7.1, and `### From Tau Ceti` lacks the three `TauCeti.DeligneTorus` declarations of the `*Needs:*` line. A sentence at the end of each would keep the lists complete.

## N02 — The relations of `W_ℝ` that §3.4 uses have names at the pin

§3.4 uses `j² = −1` and `j z j⁻¹ = z̄` and cites only `TauCeti.ClassFieldTheory.WeilGroupReal.j`; the pinned library proves them as `TauCeti.ClassFieldTheory.WeilGroupReal.j_sq` and `TauCeti.ClassFieldTheory.WeilGroupReal.j_mul_includeComplex_mul_inv_j`, which the `*Needs:*` line could name.

## N03 — "L-algebraic" now has two carriers with no pointer between them

AutomorphicFormsOnReductiveGroups §5.1 defines `IsLAlgebraic` for a real or complex Harish-Chandra module through its infinitesimal character, citing the same Definition 2.3.1; §3.4 defines the word for a parameter. One sentence in §3.4 saying that the two agree on the parameter of a representation, and where that comparison is stated, would spare a reader the search.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §3.4 uniqueness of `A` (density of `(z, z̄)`) | Laurent polynomial `f(u,v)`, `p = (uv)^N f`; `u = x+iy`, `v = x−iy` | `p(x+iy, x−iy)` vanishes on `{x ≠ 0} × ℝ`, an infinite grid, so is 0; substitution has determinant `−2i ≠ 0`, so `p = 0` | holds | none |
| §3.4 `J A(x,y) J⁻¹ = A(y,x)` | on `(z, z̄)`; `U(1)` with `A = (x/y)ⁿ`, `c` inverting | `r(j z j⁻¹) = r(z̄) = A(z̄, z)`; `U(1)`: `A(x,y)⁻¹ = (y/x)ⁿ = A(y,x)` | holds | none |
| §3.4 `J² = A(−1,−1)` | general; `GL₂` Check | `r(j²) = r(−1)`, and `−1 ↦ (−1, −1)`; `[[0,−1],[1,0]]² = −I = diag(−1,−1)` | holds | none |
| §3.4 `α = A(i,i) J`, `α² = 1`, over `c` | general; trivial group; `U(1)` | `α² = A(i,i)·A(i,i)·A(−1,−1) = A(1,1) = 1`; trivial G: `α = c`; `U(1)`: `α = (a, c)`, `a·c(a) = 1` | holds | none |
| §3.4 `i ↦ −i` conjugates by `A(−1,1)` | general; `GL₂` | `A(−1,1) A(i,i) · A(1,−1) J = A(−i,−i) J`; `diag(−1,1)·iw·diag(−1,1) = −iw` | holds; agrees with the source's proof (conjugation by `λ_σ(−1)`) | none |
| §3.4 torus form `λ(z) μ(z̄)` equivalent to existence of `A` | `A` with image in `T̂` after conjugation; converse `A = λ·μ` | image of `𝔾_m²` is a quotient torus (X* a subgroup of `ℤ²`, torsion-free), lies in a maximal torus, conjugate to `T̂` over `ℂ` | holds | none |
| Check 1 (`GL₁`, trivial and sign∘N) | `N(z) = z z̄ > 0`, `N(j) = −1` | trivial: `A = 1`, `J = 1`, `α = 1`; sign: `A = 1`, `J = −1`, `α = −1` | true | none |
| Check 2 (`GL₁`, `‖·‖`) | `‖z‖ = z z̄`, `‖j‖ = 1` | `A(x,y) = xy`, `J = 1`, `α = i·i = −1`; wrong model `A(i,−i) = 1` | true, and separates the wrong model | none |
| Check 3 (`GL₂`) | `w = [[0,−1],[1,0]]` | `w·diag(a,b)·w⁻¹ = diag(b,a)`; `w² = −I = r(−1)`; `(iw)² = −w² = I` | true | none |
| Locator: Buzzard–Gee Definition 2.3.1 | `buzzard-gee` line 578, printed p. 12 | source: `λ_σ ∈ X^*(T)`; algebraic-morphism reading in the paragraph before it (lines 573–577) | supports §3.4 | none |
| Locator: Buzzard–Gee Lemma 2.3.2 | `buzzard-gee` lines 591–603, printed pp. 12–13 | source: `λ_σ(i) λ_τ(i) r(j)`, order dividing 2, class independent of order, representative, sign of `i` | supports §3.4 | none |
| Added list line 1459 | ReductiveGroupsPartII §RG2.0a.3 | states `S`, `S_ℂ ≅ 𝔾_m × 𝔾_m` with `z ↦ (z, z̄)`, `d : 𝔾_m → S` | true | none |
| Added list line 1472 | ReductiveGroups §4.2 | states multiplicative type and "quotients of diagonalizable groups are diagonalizable" | true | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.4 | ReductiveGroupsPartII §RG2.0a.3 | yes, on main | yes | the splitting with `S(ℝ) → S(ℂ)`, `z ↦ (z, z̄)` |
| §3.4 | ReductiveGroupsPartII §RG2.5.1 | yes, on main | yes | pinned dual torus; Galois action by algebraic automorphisms |
| §3.4 | ReductiveGroupsPartII §RG2.5.2 | yes, on main | yes | Galois and finite forms of the L-group |
| §3.4 | ReductiveGroups §3.3 | yes, on main | yes | quotients by normal closed subgroups |
| §3.4 | ReductiveGroups §4.2 | yes, on main | yes | quotients of diagonalizable groups are diagonalizable |
| §3.4 | ReductiveGroups §4.3 | yes, on main | yes | multiplicative type with torsion-free `X*` is a torus; cocharacters |
| §3.4 | ReductiveGroups §7.1 | yes, on main | yes | maximal tori conjugate over an algebraically closed field |

- Source locators checked against the text: 2 of 2 in the change (Buzzard–Gee Definition 2.3.1, Lemma 2.3.2); of the seeded sample only §3.4 falls in the change.
- Library declarations opened at the pin: `TauCeti.DeligneTorus.complexSplitting_real`, `complexSplitting_diagonal`, `complexSplitting_mu` (`TauCeti/Algebra/AlgebraicGroup/DeligneTorus/Splitting.lean`); `TauCeti.ClassFieldTheory.WeilGroupReal.j`, `j_sq`, `j_mul_includeComplex_mul_inv_j` (`TauCeti/NumberTheory/ClassFieldTheory/WeilGroup/Archimedean/Basic.lean`). No `IsLAlgebraic` or equivalent in the pinned Mathlib or Tau Ceti.
- Cross-roadmap citations resolved: 7 of 7 (table above); merge-base README compared with the head: no layer or item removed, renumbered or reduced; ids 3.1–3.3 untouched; §3.4 stands after §3.3 and before the layer's Examples.
- Automatic checks: all passed. Dependency check: `depcheck: 66 roadmaps, 243 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 8c9484b1fba1 (CYCLE, UNRESOLVED and HELD block)`. `lake env lean` on `Suggested.lean`: no error and no warning; the file declares nothing and the change adds no declaration (the docstring's reason, no dual group at the pins, covers §3.4 too).
- Downstream use: real matching of GaloisParametersForLAlgebraicRepresentations §4.2, 3 clauses: L-algebraic real parameter → §3.4; the class of `α_φ` → §3.4; real parameter and its class → §3.1.
- Pull request text against the head: "adds §3.4", "depends only on the parameter", "No Lean files change" all agree with the head; no change outside the two roadmap folders.
- Overlap check: read LocalLanglandsCorrespondenceForG2, GanGrossPrasadUnitaryGroups, EndoscopicTransferAndUnitaryTraceComparison, TwistedAutomorphicDescents; nothing shared. Also read AutomorphicFormsOnReductiveGroups §5.1 (owner of L-algebraicity of representations; §3.4 owns it for parameters, N03) and #7668 (C01).
- Filed text: none found.

Source independence: 5 passages compared with 1 source (changed passages only), none shared; largest share among the changed passages buzzard-gee, 2 of 2 locators; contents not compared (no layer added, removed or reordered).

Research link: §3.4 is the involution of Buzzard–Gee (2014), Lemma 2.3.2, which enters their Conjecture 3.2.1 on Galois representations attached to L-algebraic automorphic representations as the image of complex conjugation; rests on the source as read (§§2.3, 3.2) and the README's §3.4.

Scope: mainstream mathematics — the added section is Definition 2.3.1 and Lemma 2.3.2 of Buzzard–Gee, *Automorphic Forms and Galois Representations* vol. 1, Cambridge University Press 2014, pp. 135–187, verified on the publisher's page; the pull request's author is a coauthor, and the statement is in that refereed volume.

## Filed text

Filed text: none found.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- Pull requests #7668 (§§3.1a, 3.1b, 3.3a) and #7670 (§3.4) both add the class of Buzzard–Gee Lemma 2.3.2 to this README and conflict; which lands first, and under which id the consumer cites it, is to be decided.
