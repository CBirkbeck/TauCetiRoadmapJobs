# Review of JacobianChallenge (pull request #8015 at 5657388)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 52 changed lines since `d6212b7`. The change adds one section, E.8, as a supplier addition: every abelian variety over an infinite field embeds in the Jacobian of a curve. I checked its statement, route, Checks, citations and placement. The theorem and its route are correct, and both Checks hold. One finding blocks: the map that E.8 proves to be a closed immersion is the Picard pullback that E.6 constructs, but E.8 neither cites nor needs E.6. There are six small corrections and one format note, none blocking, and nothing is left for the human reviewers to decide.

## R01 (P2) — E.8's restriction map from `Pic⁰(A^∨)` to `Jac(Γ)` is constructed in E.6, which E.8 does not cite or list in its needs

E.8's conclusion is a property of the homomorphism "restriction of line bundles `A ≅ Pic⁰(A^∨) → Pic⁰(Γ) = Jac(Γ)` (E.4 for the first map, D.8 for the Jacobian)" (line 1075). Its *Needs:* line is "D.8, E.1, E.2, E.3, E.4, E.5; SchemeAndStackFoundations §§2.6, 2.20 and 4.13" (line 1114). Neither names a provider for the second map, so an implementer scheduled from that line would have to build this morphism of abelian varieties without being pointed to where it is built.

None of the cited sections supplies it:
- E.4 dualises homomorphisms of abelian varieties, and the inclusion `Γ → A^∨` is not one.
- E.3 and D.8 give only the two representing objects.
- The fact the map needs, that a bundle algebraically equivalent to zero on `A^∨` restricts to degree zero on `Γ`, is stated in E.6.

E.6 (line 1023) constructs exactly this map: for every abelian variety `A/k` and pointed morphism `f : (X, x₀) → (A, 0)` from a standing curve, it builds `f^* : A^∨ → J` from that fact. Apply it with `A^∨` for `A`, `Γ` for `X`, the point `0` for `x₀` and the inclusion for `f`. This gives `(A^∨)^∨ → Jac(Γ)`, and E.4's biduality supplies the first arrow. There is no cycle, since E.6 needs only D.5, D.8 and E.3–E.5.

Smallest change: write "(E.4 for the first map, E.6 for the restriction, D.8 for the Jacobian)" at line 1075, and add E.6 to the *Needs:* line at line 1114.

## C01 — The curve E.8 builds is not "the curve of the classical proof" in Milne

Line 1090 says that Γ "is the curve of the classical proof that `A^∨` is a quotient of the Jacobian of `Γ`" (Milne, *Jacobian Varieties*, Theorem 10.1). In that proof, as Milne gives it in *Abelian Varieties*, III, Theorem 10.1 and its proof, pp. 116–117, the curve is the intersection with general hyperplanes of a fixed embedding. Nothing forces those hyperplanes through `0`, and no Serre-vanishing multiple is taken. E.8's Γ is cut out by members of a large multiple `|H|` that are required to pass through `0`. Milne's surjectivity argument still applies to this Γ, so nothing becomes false. Would "a curve of the kind used in the classical proof" be accurate?

## C02 — The source E.8 cites for the closed immersion is not in the References

E.8 cites "OpenAI, *The Tate conjecture for divisors in positive characteristic*, 2026, Proposition 13.2" (line 1113). `## References` has no entry for it, so a reader of this README cannot tell which edition is meant or that it is an unrefereed preprint. Would you add an entry there, in the form the consumer roadmap gives it: the December 19, 2026 edition, an OpenAI Math Release preprint, not peer reviewed?

## C03 — Layer E's Dependencies and the SchemeAndStackFoundations contract omit the sections E.8 now uses

E.8 needs SchemeAndStackFoundations §§2.6, 2.20 and 4.13. Two lists that record suppliers omit them:
- Layer E's `### Dependencies` (lines 1127–1131) names Layers A–D, Mathlib and Tau Ceti, but not SchemeAndStackFoundations.
- `### From TauCetiRoadmap.SchemeAndStackFoundations` (line 1556) lists §§0.9, 0.11, 1.1, 2.2, 2.11, 4.9, 4.12 and 4.14 only.

The tools read the *Needs:* line, so the schedule is right, but a reader of either list misses these three sections. One sentence at the end of each list would fix this: "§§2.6, 2.20 and 4.13 (Serre vanishing, Serre duality, Bertini), for E.8."

## C04 — The change to Layer E's fingerprint is not classified

The pull request has no record under `goals/fingerprint-changes/`. Layer E (`JacobianChallenge.E`) changes its fingerprint because E.8 is appended, and the content repository's check reads that change as unclassified. The layer now requires more, so the kind is `strengthened`. Run `tauceti-roadmap fingerprints --pr 8015 --kinds FILE` to record it.

## C05 — SchemeAndStackFoundations §2.26 is added by four open pull requests

This pull request also adds SchemeAndStackFoundations §2.26 (universe invariance of sheaf cohomology), for the other roadmap; E.8 does not cite it. Three other open pull requests that revise SchemeAndStackFoundations add a §2.26 as well. The second to merge renumbers its addition and its citations.

## C06 — Untouched text: README, C.3 (line 518) and the SchemeAndStackFoundations contract (line 1558) present a proposed name as an existing declaration

Both passages say that the theorem on formal functions is "exported as `Scheme.Modules.Cohomology.formalFunctionsIso` in `TauCeti/AlgebraicGeometry/Cohomology/FormalFunctions.lean`". The pinned Tau Ceti has neither the file nor the name, and SchemeAndStackFoundations calls both "a proposed file and name" (its README, line 10239). Saying that the name is proposed would make the two roadmaps agree. This is for a separate pull request.

## N01 — E.8 writes `O`, `O(jH)`, `O_Γ` where the rest of the README writes `𝒪`

## Questions for the author

- The closed-immersion step of E.8 cites only OAI26TCD, an unrefereed preprint. Its proof of Proposition 13.2 points to Gabber, *On space filling curves and Albanese varieties*, GAFA 11 (2001) ("see also"). Does Gabber, or another refereed text, state that restriction `Pic⁰(A^∨) → Pic⁰(Γ)` is a closed immersion for such a curve? If so, would you cite it beside OAI26TCD? I could not read Gabber's paper: the publisher's page requires a sign-in.

## Verified sound

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| E.8, `g = 1` | any elliptic `A` | no equations, `Γ = A^∨`; the restriction is the identity of `Pic⁰(A^∨)`, so the map is biduality `A ≅ A^∨∨` | holds; first Check true | none |
| E.8, `g = 2`, `A = E₁ × E₂` | `M ∈ ker`, `Γ ∈ |H|` through 0 | `H⁰(M(−H)) = 0`, `H¹(M(−H)) ≅ H¹(𝒪(H))^∨ = 0` ⇒ `h⁰(M) = h⁰(𝒪_Γ) = 1` ⇒ `M ≅ 𝒪`; `dim Jac Γ ≥ 6 > 2` | injective, not onto | none |
| E.8, negative control | `Γ = E₁ × {0} ⊂ E₁ × E₂`, through 0, not ample | restriction `E₁^∨ × E₂^∨ → E₁^∨` kills `E₂^∨` | not injective; ampleness is used | none |
| E.8 route, `φ_L` onto | char `p`, supersingular `E`, `L = 𝒪(p[0])` | `K(L) = E[p]`, length `p²`, one geometric point; reduced identity component `B = 0` | finite kernel, onto | none |
| E.8 Koszul step | `g = 3`, `0 → M(−2H) → M(−H)² → N → 0` | `Hᵃ(N)` lies between `Hᵃ(M(−H))²` and `H^(a+1)(M(−2H))`; both 0 for `a ≤ 1` (`< 3`) | `H⁰(N) = H¹(N) = 0` | none |
| E.8, field hypothesis | `k = 𝔽_q`; consumer field `K` a global function field | `k` finite is excluded by hypothesis; `K` is infinite | hypothesis covers the consumer | none |
| E.8 second Check | abelian surface, very ample `|Γ|` | no embedding in `ℙ³` (`h¹(𝒪) = 2 ≠ 0`); `h⁰ = Γ²/2 ≥ 5`, `Γ² ≥ 10`, `p_a = 1 + Γ²/2 ≥ 6`; Horrocks–Mumford attains `10, 6` | holds | none |
| R01: restriction map | inclusion `(Γ,0) → (A^∨,0)` | E.4 needs a homomorphism of abelian varieties (fails); E.6 gives `f^* : (A^∨)^∨ → Jac Γ` | provider is E.6 | R01 |
| D.8 field base change (sample) | Kleiman Ex. 4.4, Ex. 6.21, Answer 6.21; Milne AV III Rem. 1.4(b) | pp. 27, 60, 72 and 86 as printed; statements as used | verified | none |
| D.8 properness, `dim Jac = g` (sample "Jacobian") | Milne AV III Prop. 2.1; Kleiman Thm 5.11; pointless real conic | `T₀J = H¹(C,𝒪)` p. 91; `T₀Pic = H¹(𝒪_X)` p. 42; `Jac = Spec ℝ`, `0 = g` | verified | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| E.8 | SchemeAndStackFoundations §2.6 | yes, line 4913 (`ample_serre_vanishing`) | yes: `X` proper over a Noetherian ring, `L` ample, `H^q(F ⊗ Lⁿ) = 0` for `n ≫ 0`; with `F = 𝒪` and `H = mH₀`, `m` large | on main |
| E.8 | SchemeAndStackFoundations §2.20 | yes, line 6064 (`cm_serre_duality`, `relativeDualizingModule_smooth`) | yes: proper Cohen–Macaulay over `k`, locally free `F`; `ω ≅ ∧^g Ω`, trivial on `A^∨` | on main |
| E.8 | SchemeAndStackFoundations §4.13 | yes, line 8063 (`bertini_smoothness`) | yes: smooth over infinite `k`, generating system whose morphism is an immersion | applied on `A^∨ ∖ {0}`, iterated |

- Downstream use: DivisorClassesOnSurfacesOverFiniteFields §5.2, closed immersion `A → Jac(Γ)` over a global function field `K`; 4 clauses: `K` infinite → E.8 hypothesis; Γ smooth projective geometrically connected through 0 → E.8; `Jac(Γ)` → D.8; restriction homomorphism → E.6 (not cited by E.8: R01); closed immersion → E.8.
- Previous review (r10, of an earlier pull request at 617bbe1): accepted with no open finding, so nothing to repair; the folder's only change since then is E.8.
- Source locators checked against the text: 8 (OAI26TCD Proposition 13.2 and proof, p. 62; Milne AV III Theorem 10.1, pp. 116–117; Kleiman Ex. 4.4, Ex. 6.21, Answer 6.21, Thm 5.11; Milne AV III Rem. 1.4(b), Prop. 2.1).
- Cross-roadmap citations resolved: 3 (above), plus the consumer's citation of E.8 (DivisorClassesOnSurfacesOverFiniteFields lines 1004 and 1018), which matches the statement; locators E.8 uses are those the consumer's References give (MILJV, OAI26TCD).
- Library: no Bertini, Pic⁰ restriction or dual abelian variety in the pinned Tau Ceti `AlgebraicGeometry/AbelianVariety/`; `formalFunctionsIso` absent from the pinned Tau Ceti (C06); `Suggested.lean` unchanged, and its docstring already names the dual carrier as not statable.
- Dependency check (`--movable`): `depcheck: 83 roadmaps, 324 edges, 0 problem(s)`; section check: `sections: 0 finding(s) against d6212b789d01`.
- Gate, my run: every counter 0 except `outside-folder=3`, all three files of the new DivisorClassesOnSurfacesOverFiniteFields folder, which this pull request owns. The worker's run: every check passed.
- `lake env lean` on `TauCetiRoadmap/JacobianChallenge/Suggested.lean`: exit 0, 14 warnings, all "declaration uses `sorry`"; `metadata.toml`: `math.AG`, `core = true`.
- Filed text: none found.

Overlap check: read JacobianChallengePartII, SchemeAndStackFoundations and AlgebraicCurves (main), and NeronModelsAndSemistableAbelianVarieties §3.10 (main, found by object). NeronModels owns only the isogeny form `JacobianIsogenyFactor` (`Jac(C) → A × B`), a different statement that E.8 implies with Poincaré reducibility. No roadmap on main or at an open head states the closed immersion. Nothing has two owners.

Source independence: changed passages only; 6 passages compared with 2 sources (OAI26TCD Proposition 13.2 proof, lines 3100–3116; milne-av III proof of Theorem 10.1, lines 4764–4780). The longest shared run is 7 words, "one geometric point and zero tangent space", a forced phrase. E.8 gives a different argument for finiteness of `K(L)` and an explicit Koszul count. E.8's 2 locators are one each, Milne JV and OAI26TCD. The arrangement was not compared, because no layer was added, removed or reordered.

Research link: the roadmap constructs the Jacobian with its Albanese property (Milne, *Jacobian Varieties*, 1986; Kleiman, *The Picard scheme*, 2005). E.8 is the embedding step that OAI26TCD (2026, Proposition 13.2) uses to reduce finiteness of Ш over function fields to Jacobians. This line rests on the README Summary and on OAI26TCD p. 62.

Scope: mainstream mathematics — E.8 refines Milne, *Jacobian Varieties*, Theorem 10.1 (Cornell–Silverman, *Arithmetic Geometry*, Springer 1986, as the README cites it; same theorem read in Milne AV III). The closed-immersion step cites an unrefereed preprint (OAI26TCD), counted with that refereed literature; its pointer, Gabber, GAFA 11 (2001), not read.

## Not verifiable

- Milne, *Jacobian Varieties*, Theorem 10.1, pp. 198–200: settled as uncertified. I read the same theorem and proof in Milne, *Abelian Varieties*, III §10, but did not check the book pages; NeronModelsAndSemistableAbelianVarieties §3.10 cites pp. 33–35 for it.
- Gabber, GAFA 11 (2001), 1192–1200: the Springer page redirects to a sign-in; not read.
- Seeded "Cohomology and base change" (C.2: Stacks 0B91, 0BDN, 0B9T; Hartshorne III.12.8–12.11): not in the cached Stacks chapter, or uncertified; untouched by the change and verified in earlier reviews.
- SchemeAndStackFoundations §4.13's Stacks locator, Section 33.47 (in Varieties, not the cached chapter): not checked; it is untouched text of another roadmap.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- none
