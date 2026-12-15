# Review of AbelianSchemesAndArithmeticModuli (pull request #6292 at 559db08)

**Verdict:** accepted

**Summary.** An incremental re-review of the 6 lines changed since `87e22a8`, and of the pull request's title and description against this head. The change drops "locally noetherian" from the base in A7.2, A7.8 and the build guide, as the previous small correction asked; Lan's Proposition 3.1.5.1 is stated over an arbitrary base scheme, the sections these two targets need carry no Noetherian hypothesis, and no consumer relied on it. The description now names GroupSchemesOverABase as a new supplier and agrees with the head. The folder is accepted, with three format notes carried from the previous report, none blocking; nothing is left for a human to decide.

## N01 — The locator for `ω_G` in A4.CR.7.2 covers local freeness and the dual, not "the same for every `n ≥ N`" (line 2122)

Carried; the sentence is unchanged. Illusie §4.2, pp. 14–15, gives local freeness and the dual for a level `n ≥ N`. A clause would close it: `G[p^n] ⊆ G[p^{n+1}]` induces a surjection `ω_{G[p^{n+1}]} → ω_{G[p^n]}` of locally free modules of the same rank, hence an isomorphism.

## N02 — Untouched text: A6.40's needs line omits what its route and second Check use

Carried. The route uses A1.8 for the spreading step and the second Check forms a quotient by A3.3; adding "A1.8, A3.3 (Check only)" to "A3.2, A3.4, A6.25" would fix it.

## N03 — Untouched text: in A6.40, "it is integral" (line 3938) can be read as referring to the cokernel

Carried. Writing "`S` is integral" would fix it.

## Previous findings

- The previous report (of `87e22a8`) had no finding; its verdict was accepted.
- Its C01 (locally Noetherian base in A7.2 and A7.8) — repaired: lines 4218 and 4483 read "let `S` be a scheme", and the build guide (line 83) "isotrivial tori, then 1-motives"; no Noetherian hypothesis remains in Layer A7. The repair introduced no new problem (table below).
- Its C02 (the description did not name GroupSchemesOverABase as a new supplier) — repaired: the description's Layer A7 paragraph now says that A7.1–A7.3 make it a new supplier (§§2.1, 2.3, with §2.5 restated) and that its §5.5 needs A0.1 with no section needing one that needs it.
- Its N01, N02, N03 — not repaired, in untouched text; written again above.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| A7.2 classification over any base scheme | `A = 0`, `T = 𝔾_m` over a non-Noetherian `S`; `c = 0`; `T = 𝔾_m`, `c(1) = P` of order `n`; the source's hypotheses | `Hom(ℤ, 0) = 0`, the one extension is `T`; `c = 0` gives `A × T`; pushout along `z ↦ z^m` has `c(1) = mP`, split iff `n ∣ m`; Lan 3.1.5.1: "abelian scheme over a base scheme `S`", `H` split of finite type, no Noetherian condition | holds; the route is descent of the quasi-coherent algebra `⊕_χ c(χ)` along a finite étale cover, valid over every base | none |
| A7.8 symmetric data over any base scheme | `A = 0`, `X = Y = ℤ`, `τ(1,1) = q`; inputs A2.2, A2.3, A7.2, A7.3 | `u(1) = q`, the Kummer 1-motive; A2.2 constructs `A^∨` and `P` with "no normality, reducedness, Noetherian" hypothesis (line 884); A7.1(2) and A7.3 are over any scheme | holds; (b) is over `Spec ℂ` and (c) over `S` locally of finite type over `ℂ`, untouched | none |
| Build guide, line 83 | against A7.1, A7.2, A7.3 | "semi-abelian schemes over any base, the classification of extensions of abelian schemes by isotrivial tori, then 1-motives" matches the three statements | true | none |
| Description, Layer A7 paragraph and table row | against the head | "the classification of extensions of abelian schemes by isotrivial tori (A7.2)" names no base restriction; the 14 sections of the row are the 14 added headings A0.4, A1.6a, A6.41–A6.43, A7.1–A7.9 | true | none |

The rows for the untouched statements stand as in the previous review, of `87e22a8`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| A7.2 | GroupSchemesOverABase §§2.1, 2.3 | yes (main) | yes: tori and the character sheaf, over any base; isotriviality is its §2.5 (line 349), restated in A7.2 | no Noetherian hypothesis in the cited definitions |
| A7.2 | AlgebraicVectorBundles §4.2 | yes | yes: relative spectrum of a quasi-coherent algebra | unchanged citation |
| A7.2 | SchemeAndStackFoundations §§1.1, 1.15, 1.16 | yes | yes: descent of quasi-coherent modules, torsors, pushforward of torsors, over any base | unchanged citation |

- Source locators checked against the text: 1 (Lan, Proposition 3.1.5.1 with the standing hypotheses of §3.1.5 before it: `Lan` thesis text lines 9844–9874, an abelian scheme over a base scheme `S`, no Noetherian hypothesis).
- Cross-roadmap citations resolved: the 3 rows above; the consumers of A7.2 and A7.8 (ShimuraCompactifications §§6.3, 9.1, 9.2; PELModuliPartII §§10.1, 10.2) were opened and none states or uses a locally Noetherian base taken from these two sections. GroupSchemesOverABase line 22 uses "locally noetherian" only for its own remark on normal bases.
- The one file changed outside the folder since `87e22a8`, `TauCetiRoadmap/ArakelovGeometryAndAbelianHeights/README.md` (Layer 2 Dependencies now name §A7.1), is in a folder the pull request owns and is true: its §2.0 needs A7.1.
- Title and description: read against the head from the pull request itself (40,963 characters, head `559db08`), every passage that mentions this folder, Layer A7 or GroupSchemesOverABase; none is contradicted by the head and the 6-line change leaves nothing unstated (the description never gave a base for A7.2 or A7.8).
- Dependency check: `depcheck: 34 roadmaps, 132 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Automatic checks: all passed; the bare `import Mathlib` is a note about form. Elaboration of `Suggested.lean`: exit 0, 21 warnings, all `declaration uses sorry`; the diff changes no Lean line.
- Change against the base: 0 headings removed, 17 added; the 7 layers of the base kept, Layer A7 added; 0 Lean declarations added, removed or restated.

Overlap check: read JacobianChallengePartII, NeronModelsAndSemistableAbelianVarieties, PELModuli; nothing shared. As in the previous review: semi-abelian schemes and torus extensions have one owner, here (ShimuraCompactifications §§6.1, 6.3 and ArakelovGeometryAndAbelianHeights §2.0 take them from A7.1 and A7.2); the two other open pull requests changing this folder (the pin bump and the core-roadmaps marking) merge cleanly with this one; no cited id is dropped by an open pull request.

Source independence: changed passages only; 2 passages compared with 1 source (Lan), none shared; largest share in Layer A7 Deligne, 9 of 12 locators; the diff adds, removes or reorders no layer, so the arrangement stands as compared in the previous review (independent).

Research link: Layer A7 states Deligne's 1-motives and their Hodge realization (Deligne 1974, §10) and the abelian variety of a positive polarized 1-motive, which PELModuliPartII §10.2 uses for the boundary charts of unitary Shimura varieties after Bruinier–Howard–Kudla–Rapoport–Yang, and ShimuraCompactifications for Mumford's construction after Faltings–Chai 1990. Rests on the README's downstream consumers and those sections.

## Not verifiable

- Lan's printed page 183 for Proposition 3.1.5.1: the text read is the author's thesis version, whose pagination differs; the proposition number and its hypotheses were read there.
- Faltings–Chai I, Definition 2.3 and Remark 2.4, p. 8; Messing, Lecture Notes in Math. 264, Chapter V, Theorem 1.6; Berthelot–Breen–Messing, Lecture Notes in Math. 930, 3.3.6 and 3.3.10: paywalled volumes, as in the previous reviews.
- The seeded-sample targets lie in text the change does not touch (Layers A4 and A6) and were not re-read in this incremental re-review.

## Source issues

- none

## For the human reviewers

- none
