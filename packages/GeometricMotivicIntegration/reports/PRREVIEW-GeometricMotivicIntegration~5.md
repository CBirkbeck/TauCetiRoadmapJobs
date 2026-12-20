# Review of GeometricMotivicIntegration (pull request #7175 at 3619c81)
**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review is repaired, and so are its three small corrections and its format note; the repairs introduce no new problem. The new text of §§1.3, 1.4, 1.6, 1.7 and 5.4 agrees with Denef–Loeser 1999, 2001 and 2002 at every locator it adds, and the new negative control of §1.7 computes as stated. There are no small corrections and no format notes. Nothing is left for a human to decide.

## Previous findings

- R01 — repaired: §1.7 now reads "a simple α with values in ℕ", as Denef–Loeser 1999, Theorem 5.1 has it, and carries the instance α(x, n) = −n as a negative-control Check.
- C01 — repaired: §1.7 opens "Let X be a reduced variety of pure dimension d over k; in the rationality of P(T) and J(T) below, X is any variety"; §5.4 has "X a reduced variety of pure dimension d"; §1.6 likewise.
- C02 — repaired: §1.3 defines "𝕃^(−α) is then called integrable on A; it is integrable when α is bounded below", with Denef–Loeser 2002, 1.13, A.7 (ii) and the definition after A.6; §1.4 uses it.
- C03 — repaired: the limit formula for cylinders is now derived "from Lemmas 4.1 and 4.4 of Denef–Loeser 1999 as in the proof of its Theorem 7.1 (Denef–Loeser 2001, §4.3 …)"; Theorem 7.1 is kept for μ(L(X)) ≠ 0.
- N01 — repaired: "(Denef–Loeser 2002, Theorem 1.5)" in §1.7 and "(Denef–Loeser 2002, Theorem A.8)" in §1.4.

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| §1.3 integrability | α ≥ −N on A with μ(A) ∈ F^c; α = −m on Cont^m(x), 𝔸¹ | terms μ(α⁻¹(m))𝕃^(−m) ∈ F^(c+m) → 0, finitely many m < 0; second: (1 − 𝕃⁻¹)·1 for every m, divergent | DL 2002, 1.13 (4), A.7 (ii), after A.6 | — |
| §1.3 limit formula for cylinders | Cont^m(x₁); cusp π_0⁻¹(0) | (1 − 𝕃⁻¹)𝕃^(−m) both sides; π_n A minus stable part has dim ≤ (n+1)d − e − 1 | DL 1999 Lemmas 4.1, 4.4; DL 2001 §4.3 for constructible A | — |
| §1.4 integrability of the pulled-back integrand | Bl₀𝔸², α = 0; general α | 𝕃⁻²(𝕃² − 1 + 1) = 1; term (m, e) has norm ≤ ‖μ(α⁻¹(m))𝕃^(−m)‖ by A.7 (ii) and lies in F^(c+m+e) | DL 2002, Theorem A.10 | — |
| §1.6 products | X = X′ = Spec k[x]/(x²) excluded; 𝔸¹ × 𝔸¹ | product of reduced is reduced in characteristic 0, pure of dimension d + d′; 𝕃⁻¹·𝕃⁻¹ = 𝕃⁻² | holds | — |
| §1.7 rationality of integrals | α = 0 on L(𝔸¹); α = −n | Σ Tⁿ = (1 − T)⁻¹, a = 0, b = 1; Σ 𝕃ⁿTⁿ, 𝕃ⁿ ∉ F^(−n+1) as deg E = 2n > 2n − 2 | DL 1999, Theorem 5.1 (α into ℕ, X pure of dimension d) | — (earlier R01 repaired) |
| §1.7 J(T) and non-reduced X | X = Spec k[x]/(x²) in W = 𝔸¹ | Cont^(≥n+1)(x²) = {ord x ≥ ⌈(n+1)/2⌉}, stable at level n, π_n-image 𝔸^(⌊(n+1)/2⌋) = L_n(X); π_n L(X) = point = π_n L(X_red) | DL 1999, Theorems 5.1′, 5.4 (proof in smooth W); DL 2001, Theorem 2.3.1 | — |
| §5.4 Cluckers–Loeser comparison | X a point together with a line; {ord x ≥ 1} | now excluded (not pure); 𝕃⁻¹ both sides | consistent with §1.3 | — |

The rows for the untouched statements stand as in the previous review, of `707f889`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §1.3 | JetSchemesAndArcSpaces §7.1 | yes | yes | codimension of cylinders |
| §1.4 | JetSchemesAndArcSpaces §7.3 | yes | yes | Denef–Loeser fibre lemma |
| §1.4 | ResolutionOfSingularitiesCharacteristicZero §7.5 | yes | yes | resolution of Y |
| §1.6 | JetSchemesAndArcSpaces §§4.2, 4.4 | yes | yes | jets and arcs of a product |
| §1.7 | LogicAndDefinabilityInNumberTheory §§1.1, 1.3, 3.4 | yes | yes | Denef–Pas language, relative elimination, Presburger functions |
| §1.7 | ResolutionOfSingularitiesCharacteristicZero §§5.1–5.2 | yes | yes | principalization, embedded resolution |
| §5.4 | LogicAndDefinabilityInNumberTheory §§3.5, 3.7, 3.8, 3.11 | yes | yes | constructible functions, pushforward, change of variables, realization |
| §5.4 | ResolutionOfSingularitiesCharacteristicZero §5.1 | yes | yes | — |

- Source locators checked against the text: 14 in three sources. Denef–Loeser 2002: Theorem 1.5 (line 158), Definition–Proposition 1.13 with its property (4) (lines 254–276), A.2 (the limit through Lemmas 4.1 and 4.4), Definition A.5, Theorem A.6 and the definition after it (lines 798–821), Proposition A.7 (ii), Theorem A.8, Theorem A.10. Denef–Loeser 1999: Lemma 4.4, Theorems 5.1, 5.1′, 5.4 and its proof (lines 683–853). Denef–Loeser 2001: §4.3 (lines 616–633), Theorem 2.3.1.
- Seeded sample: of its targets, §§1.3, 1.4 and 1.7 fall in the changed passages and were checked as above; the others are untouched and stand as in the previous review.
- Cross-roadmap citations resolved: the eight rows above, on main; DonaldsonThomasTheoryDictionary §10.2 exists at its open head.
- Dependency check: `depcheck: 52 roadmaps, 187 edges, 0 problem(s)`. Nothing changes outside the folder. `metadata.toml` gains `core = true`, which is right for an algebraic-geometry roadmap.
- Section check: three UNRESOLVED lines, all for DonaldsonThomasTheoryDictionary §10.2 (set aside below); no CYCLE, HELD, NO-NEEDS or UNSECTIONED line.
- Elaboration: `lake env lean` on `Suggested.lean` gives the four `sorry` warnings only; the file is unchanged since the previous review, so its signature and one-tactic checks stand.
- The pull request's title and description: no sentence is contradicted by this head; the change since the previous review alters nothing they describe.

Overlap check: read JetSchemesAndArcSpaces, TopologicalMirrorSymmetryForHitchinSystems, LogicAndDefinabilityInNumberTheory, DonaldsonThomasTheoryDictionary, MinimalModelProgramDictionary and AlgebraicFoliations as in the previous review; the change adds no object, so ownership is as recorded there (monodromic rings, Z_f and S_f: DonaldsonThomasTheoryDictionary §10.2; jets, cylinders and the fibre lemma: JetSchemesAndArcSpaces; the Cluckers–Loeser integral: LogicAndDefinabilityInNumberTheory; orbifold stringy E-polynomials: TopologicalMirrorSymmetryForHitchinSystems §0.6; Greenberg's theorem: here).

Source independence: changed passages only; 7 passages compared with 3 sources, none shared; largest share Denef–Loeser 2001, 24 of 109 locators as counted in the previous review; no layer added, removed or reordered, so the contents were not compared again.

Research link: Layers 1–4 are Kontsevich's motivic integration as developed by Denef–Loeser (1998, 1999, 2001, 2002) and used by Batyrev (1998, 1999) for stringy invariants and the McKay correspondence; Layer 4 states the monodromy conjecture (Denef–Loeser 2001, 3.4.1); Layer 5 is Cluckers–Loeser (2008), Theorem 16.3.1. From the sources read.

Scope: mainstream mathematics — Denef–Loeser, Invent. Math. 135 (1999) and J. Algebraic Geom. 7 (1998); Batyrev, J. Eur. Math. Soc. 1 (1999); Greenberg, Publ. Math. IHÉS 31 (1966). Venues read in the bibliography of Denef–Loeser 2002 and on Numdam; the author's name matches no cited work.

## Not verifiable

- Kontsevich's 1995 Orsay lecture: unpublished; the README cites the theorem through Veys and Batyrev.
- Bittner, §3: cited through MotivesAndAlgebraicCycles §4.20 only; not fetched.
- The venues of Denef–Loeser 2001, Denef–Loeser 2002 and Cluckers–Loeser: not printed in the arXiv texts read; they are as the README gives them.

Automatic checks set aside as false positives: the section check reports the three citations of DonaldsonThomasTheoryDictionary §10.2 (in §§0.3, 4.1 and 4.4) as naming no roadmap, because it reads main only; that roadmap is a new folder in another author's open pull request, earlier in the merge order, the description names the dependency, and §10.2 exists at its head.

## Source issues

- **Gap** in Denef–Loeser 2001 at §3.2, p. 9: the source says f̄_n is a locally trivial fibration because f̄_n(a·φ) = aⁿf̄_n(φ); it should say trivial after the base change b ↦ bⁿ, since for f = x², n = 2 it is not Zariski-locally trivial; affects nothing.

## For the human reviewers

- none
