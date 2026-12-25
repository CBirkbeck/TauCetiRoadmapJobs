# Review of JacobianChallenge (pull request #8015 at b25a4d0)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 59 changed lines since `d6212b7`. The change adds one section, E.8 (every abelian variety over an infinite field is a closed abelian subvariety of the Jacobian of a curve), with one line each in Layer E's Dependencies, the SchemeAndStackFoundations contract and the References. I checked its statement, route, Checks, the three supplier citations, the two source locators, the added list lines and the repairs of the previous review: the finding of that review is repaired, and the statement and its route are correct. There is no finding; one small correction, on untouched text and for a separate pull request, does not block. Nothing is left for the human reviewers to decide.

## C01 — Untouched text: README, C.3 (line 518), C.7 (line 698) and the SchemeAndStackFoundations contract (line 1561) present a proposed name as an existing declaration

These passages say the theorem on formal functions is exported as `Scheme.Modules.Cohomology.formalFunctionsIso` in `TauCeti/AlgebraicGeometry/Cohomology/FormalFunctions.lean`. The pinned Tau Ceti has neither the file nor the name, and SchemeAndStackFoundations itself calls both "a proposed file and name" (its README, line 10239). Saying that the name is proposed would make the two roadmaps agree. This is for a separate pull request; this one need not touch it.

## Earlier findings

- R01 — repaired: line 1073 now reads "(E.4 for the first map, E.6 for the restriction, D.8 for the Jacobian)" and the *Needs:* line (1114) lists E.6.
- C01 — repaired: "of the kind used in the classical proof that `A^∨` is a quotient of the Jacobian of a curve" (lines 1090–1091).
- C02 — repaired: the References carry the December 19, 2026 edition, "not peer reviewed" (lines 1598–1600).
- C03 — repaired: lines 1132–1133 (Dependencies) and 1567–1568 (contract) name §§2.6, 2.20 and 4.13.
- C04 — not repaired: deferred (D01)
- C05 — not repaired: deferred (D02)
- C06 — not repaired; untouched text, repeated above as C01.
- N01 — repaired: E.8 writes `𝒪` throughout.

## Deferred findings

- D01 — stands
- D02 — stands

## Verified sound

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| E.8, `g = 1` | elliptic `A` | no equations, `Γ = A^∨`; restriction is the identity of `Pic⁰(A^∨)`; map = biduality | holds; first Check true | none |
| E.8, `g = 2` | `A = E₁ × E₂`, `M ∈ ker` | `H⁰(M(−H)) = 0`, `H¹(M(−H)) ≅ H¹(𝒪(H))^∨ = 0` ⇒ `h⁰(M) = h⁰(𝒪_Γ) = 1` ⇒ `M ≅ 𝒪`; `dim Jac Γ ≥ 6 > 2` | injective, not onto | none |
| E.8, negative control | `Γ = E₁ × {0}`, through 0, not ample | restriction `E₁^∨ × E₂^∨ → E₁^∨` kills `E₂^∨` | not injective; ampleness is used | none |
| E.8 Bertini step (new text) | plane cubic `E`, `H₀` of degree 3, sections vanishing at 0 | projection from 0 is 2 : 1 onto `ℙ¹`, not an immersion; paired with the `𝒪(H₁)`-embedding it is injective and unramified | the `H = H₀ + H₁` splitting is needed and suffices | none |
| E.8 Bertini step, base locus | `H₀` very ample | hyperplanes through 0 meet only in 0, so the `s₀` define a morphism on `A^∨ ∖ {0}`; products `s₀s₁` vanish at 0 | subsystem generates away from 0 | none |
| E.8 Koszul step | `g = 3`: `0 → M(−2H) → M(−H)² → N → 0` | `Hᵃ(N)` between `Hᵃ(M(−H))²` and `H^(a+1)(M(−2H))`; degrees `≤ 2 < 3` for `a ≤ 1` | `H⁰(N) = H¹(N) = 0` | none |
| E.8 route, `φ_L` onto | char `p`, supersingular `E`, `L = 𝒪(p[0])` | `K(L) = E[p]`: length `p²`, one geometric point, reduced identity component 0 | finite kernel; dimensions `g = g` give onto | none |
| E.8 restriction map (earlier R01) | inclusion `(Γ, 0) → (A^∨, 0)` in E.6 | E.6 gives `f^* : (A^∨)^∨ → Jac Γ` for pointed maps from the standing curve; E.4 gives `A ≅ (A^∨)^∨` | provider now cited | repaired |
| E.8 second Check | abelian surface, very ample `|Γ|` | not in `ℙ³` (`h¹(𝒪) = 2`); `h⁰ = Γ²/2 ≥ 5`; `Γ² ≥ 10`; `2g_Γ − 2 = Γ²`, `g_Γ ≥ 6` | holds | none |
| Seeded sample (C.2, D.8) | text at merge base against head | 0 lines of C.2 or D.8 changed; E.8 uses D.8 only for `Jac(Γ)` as a `g_Γ`-dimensional abelian variety | outside the change | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| E.8 | SchemeAndStackFoundations §2.6 | yes (`ample_serre_vanishing`) | yes: `X` proper over a Noetherian ring, `L` ample, `H^q(F ⊗ Lⁿ) = 0` for `q > 0`, `n ≫ 0`; used with `F = 𝒪` | on main |
| E.8 | SchemeAndStackFoundations §2.20 | yes (`cm_serre_duality`) | yes: proper Cohen–Macaulay of pure dimension `d` over `k`, `F` locally free: `Hⁱ(F) ≅ H^(d−i)(F^∨ ⊗ ω)^∨`; `ω` trivial on `A^∨` | on main |
| E.8 | SchemeAndStackFoundations §4.13 | yes (`bertini_smoothness`) | yes: smooth over infinite `k`, generating system whose morphism is an immersion; applied on `A^∨ ∖ {0}`, successively | on main |

- Downstream use: DivisorClassesOnSurfacesOverFiniteFields §5.2, closed immersion `A → Jac(Γ)` over a global function field `K`, 5 clauses: `K` infinite → E.8 hypothesis; `Γ` smooth projective geometrically connected through 0 → E.8; `Jac(Γ)` → D.8; restriction homomorphism → E.6 with E.4; closed immersion → E.8.
- Source locators checked against the text: 2 (OAI26TCD Proposition 13.2 and its proof, printed p. 62, OAI26TCD lines 3098–3116; edition "December 19, 2026" from the file's origin); both locators of E.8 are ones the consumer's References give (its lines 2288 and 2315).
- Added list lines read: 3 (lines 1132–1133, 1567–1568, 1598–1600); each true, each names only sections or the source E.8 uses.
- Library: no Bertini theorem, dual abelian variety or `Pic⁰` restriction in the pinned Tau Ceti (search by object); `formalFunctionsIso` absent at the pin (C01).
- Dependency check (`--movable`): `depcheck: 138 roadmaps, 677 edges, 0 problem(s)`; section check: `sections: 0 finding(s) against d6212b789d01`; sign check of the README's citations: 0 problems.
- `lake env lean` on `TauCetiRoadmap/JacobianChallenge/Suggested.lean`: exit 0, 14 warnings, all "declaration uses `sorry`"; the file is unchanged by the pull request; `metadata.toml`: `math.AG`, `core = true`.
- Pull request text: its sentences about this folder (E.8, the three list lines, "nothing else there changes") agree with the head: 59 insertions, 0 deletions, one heading added. Record at the merge base: 6 layers, none removed or retitled; no old line changed.
- Filed text: none found.

Overlap check: read JacobianChallengePartII, SchemeAndStackFoundations and AlgebraicCurves (main), and NeronModelsAndSemistableAbelianVarieties §3.10 (main, found by object); the last states only the isogeny form, a different statement. No roadmap on main or at an open head states the closed immersion; nothing shared.

Source independence: changed passages only; 6 passages compared with 2 sources (OAI26TCD, proof of Proposition 13.2; milne-av III, proof of Theorem 10.1); longest shared run 7 words, a forced phrase; the Bertini passage and the finiteness of the kernel of `φ_L` are argued differently from the preprint. E.8's 2 locators are one each, Milne JV and OAI26TCD. Arrangement not compared: no layer added, removed or reordered.

Research link: the roadmap constructs the Jacobian with its Albanese property (Milne, *Jacobian Varieties*, 1986; Kleiman, *The Picard scheme*, 2005). E.8 is the embedding step that OAI26TCD (2026, Proposition 13.2) uses to reduce finiteness of Ш over function fields to Jacobians. Rests on the README Summary and OAI26TCD p. 62.

Scope: mainstream mathematics — E.8 refines Milne, *Jacobian Varieties*, Theorem 10.1 (Cornell–Silverman, *Arithmetic Geometry*, Springer 1986, as the README cites it; same theorem read in Milne AV III). The closed-immersion step cites an unrefereed preprint (OAI26TCD), counted with that refereed literature; its pointer, Gabber, GAFA 11 (2001), not read.

## Not verifiable

- Milne, *Jacobian Varieties*, Theorem 10.1, pp. 198–200: settled as uncertified; the theorem and proof were read in Milne, *Abelian Varieties*, III §10, the book pages not checked.
- Seeded "Cohomology and base change", "Field base change", "Properness and geometric integrality", "Jacobian" (C.2, D.8): untouched by the change and not cited for anything the change alters; not read again in this review.
- SchemeAndStackFoundations §4.13's Stacks locator (Section 33.47, in a chapter not in the cached text): not checked; it is untouched text of another roadmap.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- none
