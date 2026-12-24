<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43627#issuecomment-8033528192 -->
Review (claude) of c562dcd

Verdict: needs_changes

**Source independence:** 16 passages compared with 11 sources (the definitions of §§2.2, 2.3, 3.1, 3.3, 4.2, 8.2, 8.3, 9.2, 9.5, 9.7, the cited facts of §§2.3, 9.3, 9.6, the gluing data of §8.4, the moduli of §6.2, the Check of §9.5), none shared beyond what the mathematics forces (the longest run is seven words, in the list of conditions on the cyclic group actions of §8.4 against CGN25, Section 2.1); largest share CHNP15, 47 of 177 locators; contents compared with CHNP15 (its Sections 2 and 3): independent, Section 2 feeds Layers 1, 5 and 6 and Section 3 Layers 4 and 8, with Layers 2, 3 and 7 between them in an order the `*Needs:*` lines force.

**Research link:** the sections are the vocabulary of Crowley–Goette–Nordström 2025 (ν̄-invariant, disconnected G₂ moduli), Conlon–Hein 2024 (AC Calabi–Yau classification), Liu 2024, Debarre–Huybrechts–Macrì–Voisin 2024, Maulik–Shen–Yin–Zhang 2025 and Charles 2016; rests on the README's Downstream consumers and on the opened texts.

**Scope:** mainstream mathematics — Invent. Math. 239 (2025) and 241 (2025), Duke Math. J. 173 (2024) and 164 (2015), J. Amer. Math. Soc. 37 (2024), Ann. of Math. 184 (2016), Acta Math. 232 (2024); venues read from the DOIs the manifest and the filed text record, publisher pages not opened.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The sheaf-moduli paragraph of §9.6 asserts the Fujiki relation with the K3^[n] constant for every complex lifting datum, but only the data whose complex fibre is of K3^[n]-type give that constant

   A reader who uses §9.6 for the moduli spaces `M_H(v)` is told that every lifting datum yields a form with `(2n)! q(α)ⁿ = (n!) 2ⁿ α²ⁿ`, and an implementer cannot prove that. The paragraph "The instance of sheaf moduli" says: "For a complex lifting datum of `M_H(v)`, the transported form satisfies the same relation, the Fujiki constant of K3^[n]-type being `(2n)!/(n! 2ⁿ)` (§9.4)" (line 1274). A complex lifting datum, as the section defines it, asks only that the analytification of `𝔛 ⊗_(R,ι) ℂ` be IHS, and the target of the section gives the Fujiki relation "with the Fujiki constant c of the complex fibre". Nothing makes that fibre of K3^[n]-type: Cha16 proves the deformation equivalence of Theorem 2.4 (i) and relation (2.1) for one particular kind of lift, the relative moduli space over a lift of the K3 surface with H and `c₁(v)` (Cha16 lines 248–260, through its Proposition 1.5), whose generic fibre is deformation equivalent to a Hilbert scheme by the theorems it quotes; it says nothing about other lifts of the variety `M_H(v)`.

   What the cohomology does give, for an arbitrary datum, is less. Write q_f and c_f for the transported form and the constant of the fibre, q_C for the form of Cha16 and `c_K = (2n)!/(n! 2ⁿ)`. Both relations hold on the same `H²_ét(M_H(v)_k̄, ℤ_ℓ(1))` with the same trace, so `c_f q_fⁿ = c_K q_Cⁿ` as polynomial functions; q_f is nondegenerate of rank at least 3, hence irreducible, so `q_C = u q_f` with u an ℓ-adic unit (both forms are primitive) and `c_f = uⁿ c_K`. The sentence needs `uⁿ = 1`, and no stated input gives it. For n = 1 it holds, since an IHS surface is a K3 surface and the form is the cup product (first Check); for n ≥ 2 it would follow from the fibre being of K3^[n]-type, which is the missing hypothesis. The section itself says "no independence of the data is asserted here", and the filed text (board issue 41467, "Beauville–Bogomolov–Fujiki form") asks to keep "any independence assertion explicit"; this sentence is one, unstated.

   Smallest change: "For a complex lifting datum of `M_H(v)` whose complex fibre is of K3^[n]-type (§9.3), as for the relative moduli space over a lift of X with H and `c₁(v)` in the proof of Cha16, Theorem 2.4, the transported form satisfies the same relation"; add §9.3 to the `*Needs:*` line and the Dependencies paragraph of §9.6 and to plan target 9.6 (no cycle: §9.3 needs §9.1 and suppliers only). Would the author prefer it, the sentence can instead keep every datum and say "the Fujiki relation with the constant of its complex fibre, which is `(2n)!/(n! 2ⁿ)` when that fibre is of K3^[n]-type". Tested: for a datum with fibre of K3^[n]-type the target of §9.6 gives `∫ α²ⁿ = c q(α)ⁿ` with `c = (2n)!/(n! 2ⁿ)`, which is (2.1); for n = 2, c = 3.

**Summary.** The two findings, the small correction and the format note of the third round are all repaired, and I recomputed each repaired statement and reopened the sources and supplier sections it rests on. Changes are still needed for one finding, settled by a clause: the paragraph of §9.6 on moduli of sheaves gives the transported form the Fujiki constant of K3^[n]-type for every complex lifting datum of `M_H(v)`, although a lifting datum only asks its complex fibre to be irreducible holomorphic symplectic, so the constant the section can prove is that of the fibre, whatever its type (R01). There are three small corrections and one format note, none blocking.

## Earlier findings, one by one

- **F01 of the third round (P2), repaired.** §8.4 now reads "Give `V±` the external circle `S¹_(ζ∓)`, of the length of the internal circle of the other side" and glues by "`F(θ, t, u, x) = (u, 2T + 2 − t, θ, r(x))`" on the collars `T < t < T + 2`; the Conventions entry on cylinders, headline 3 of the Summary, the first Check of §8.4 and the bullet on ϑ = π/2 follow. Recomputed: θ₊ has period ζ₋ and goes to u₋ of period ζ₋, u₊ of period ζ₊ goes to θ₋ of period ζ₊; `2T + 2 − (T + 1) = T + 1`, so boundary goes to boundary; `ρ(t − T + 1) = 1` for t ≥ T, so both sides are the product structure on the whole collar. The constant agrees with CGN25, Section 2.2: truncation at ℓ + 2 and `t₊ + t₋ = 2ℓ + 4` with ℓ = T − 1 (CGN25 lines 421–426).
- **F02 of the third round (P2), repaired.** §9.3 now reads "S is IHS: it is compact Kähler as a closed complex submanifold of projective space (ComplexKahlerGeometry §7.3), simply connected (K3Surfaces §2.1), and its holomorphic 2-forms, the sections of `K_S ≅ O_S`, form the line `H⁰(S, O_S) = ℂ`", and both sections are on the `*Needs:*` line, in the Dependencies paragraph, the scope list, the contracts and plan target 9.3. On main, ComplexKahlerGeometry §7.3 asks to "Prove nonempty closed complex submanifolds of projective space are compact Kähler", and K3Surfaces §2.1 ends its splitting argument with "This proves simple connectivity of the K3 surface".
- **C01, repaired.** The third Check of §9.5 now verifies the hypothesis of DHMV24, Theorem 1.7 for K3^[2]-type; recomputed below.
- **N01, repaired.** The Dependencies paragraph of Layer 9 lists every entry of the `*Needs:*` line of §9.3; I compared the other eight layers' paragraphs with their `*Needs:*` lines and found no omission.

The pattern of F01 (data the section admits on which its construction or conclusion fails) was looked for again in every section; it occurs once more, in §9.6 (R01). The pattern of F02 (an input no cited section provides) occurs once more, mildly, in §8.1 (C01).

## C01 — The route of §8.1 for the cylindrical end uses a tubular neighbourhood of S, and its `*Needs:*` line names nothing that gives one

§8.1 asks to prove that `Z ∖ S` has an end `ℝ_(>0) × S¹ × S` "from a tubular neighbourhood of S whose normal bundle is trivial" (line 915); the `*Needs:*` line lists analytification, Chern classes of line bundles, holomorphic bundles, K3Surfaces §2.1 and `IsManifold`. The provider exists: GeometricTopology §1.5 records the tubular neighbourhood theorem as Tau Ceti's `TauCeti.SmoothEmbedding.exists_diffeomorph_normalBundle_subset` (present at the pin, in `TauCeti/Geometry/Manifold/TubularNeighborhood/Existence.lean`), and GeometricTopology is already a supplier of §8.4. Add that declaration, or GeometricTopology §1.5, to the `*Needs:*` line, the Dependencies paragraph and plan target 8.1. (The alternative route, Ehresmann's theorem for the proper map f near ∞, would cite SmoothBundlesConnections §B1.5.)

## C02 — The Check of §8.1 calls the blow-up along the base curve of "a pencil of quartic surfaces" a building block without saying which pencils

For a pencil whose base curve is singular the blow-up is singular, and a pencil with no smooth member has no K3 fibre, so the reader must guess that a general pencil is meant: base curve C smooth and the member over ∞ smooth (line 927; the second Check of §8.2 uses the same block). One word, "a general pencil of quartic surfaces (C and S smooth)", settles it; the values I recomputed (`−K_Z = 4H − E` primitive, `H³(Z) = H¹(C)`, `N = ℤ H|_S ≅ ⟨4⟩`) are for that case.

## C03 — The cited fact of §8.2 gives primitivity of N under "full holonomy SU(3) or semi-Fano building blocks", and the locator supports only the signature in the first case

CGN25, in the discussion after Definition 2.2 (CGN25 lines 455–457), says that with full holonomy SU(3) the lattice N lies in `H^(1,1)`, is non-degenerate and has signature `(1, rk N − 1)`; it does not say N is primitive. Primitivity is clause (iii) of CHNP15, Definition 3.5, a hypothesis on building blocks, as the README's own parenthesis says. With "or" (line 947) the sentence reads as if full holonomy alone gave primitivity; the filed sentence lists the two hypotheses together. Would the author write "with full holonomy SU(3), N is non-degenerate of signature `(1, rk N − 1)` (CGN25, after Definition 2.2); for a building block it is primitive by hypothesis (CHNP15, Definition 3.5 (iii))"?

## N01 — A few lines broke the wrap width in the last repairs

In §5.3 (the sentence citing CGN25's Introduction, lines 700–702), §8.4 (line 1011), §9.7 (line 1297) and the scope and contract lists (lines 1400 and 1530) a line runs well past the others or breaks inside a parenthesis; rewrapping would do.

## Questions for the author

- Still open from the third round: for a non-projective K3 surface S the filed Check "S^[n] is of K3^[n]-type for every K3 surface S" concerns the Douady space (Huy99, 2.2), while §9.3 states it for projective S. Is a cited fact intended for that case? I found no locator for it and require nothing.

## Adversarial table

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Conventions, cylinders | standard triple; `(e¹, e², e³) = (dθ, du, −dt)` | `e¹²³ = dθ∧dt∧du`; `e¹(e⁴⁵+e⁶⁷) = dθ∧ω_I`; `e²(e⁴⁶−e⁵⁷) = du∧ω_J`; `−e³(e⁴⁷+e⁵⁶) = dt∧ω_K`; determinant of `[[1,0,0],[0,0,1],[0,−1,0]]` is 1 | true | none |
| §1.3 splitting | `z₁ = x₂+ix₃`, … | `Re Ω₀ = dx²⁴⁶ − dx²⁵⁷ − dx³⁴⁷ − dx³⁵⁶`; `−dx¹∧Im Ω₀ = −e¹²⁴⁷ − e¹²⁵⁶ − e¹³⁴⁶ + e¹³⁵⁷`, the last four terms of ψ₀ | true | none |
| §2.1 normalisation | n = 1, 2, 3 | `(−1)^(n(n−1)/2) iⁿ = i^(n²)`; `(n!/2ⁿ)^(1/2) = 2^(−1/2), 2^(−1/2), (3/4)^(1/2)`; scaling `cⁿ Ω(u/c) = Ω(u)` | true | none |
| §2.2 cone | S² of radius 2 (m = 3); circle of length 2πβ (m = 2) | `Ric = (1/4) g_L` against `(m − 2) g_L = g_L`; m = 2 asks `Ric = 0`, true; `−(1/2) d(r²)∘J₀ (v) = g₀(J₀ r∂_r, v)`; `(1/4) dd^c r² = (i/2) ∂∂̄ r²` with `d^c = i(∂̄ − ∂)` | true | none |
| §2.3 Calabi–Yau cones | ℂ⁴/±, ℂ³/±; conifold | `det(−Id₄) = 1`, `det(−Id₃) = −1`; residue form of degree 2 in z, `r ∝ abs(z)^(2/3)`, degree 3 = n in r; `L_(r∂_r) Ω₀ = 0 + n Ω₀` | true | none |
| §3.1 one end | two-ended `ℝ × L` with `f = abs(t)` | `Φ*g = ψ′² dr² + f(ψ)² g_L`, equal to g₀ for r ≥ R + 2, unbounded on `(R, R + 2)`; radial segment of length ≤ `(1 + C₀R^(−λ))^(1/2)(R′ − R)` | definition excludes it | none |
| §3.1 Euclidean ends | `h = abs(x)^(−λ−2) sin abs(x)` | `∂^α h = O(abs(x)^(−λ−2))` for all α: the bound `abs(x)^(−λ−abs(α))` holds for abs(α) ≤ 2 (PositiveMass §0.1) and fails for `j > λ − λ′ + 2` | AC ⇒ AE, not conversely | none |
| §3.3 | Eguchi–Hanson; phase `e^(iθ)` | `det(−Id₂) = 1`, Ω₀ descends; `Φ*(e^(iθ)Ω) − Ω₀ → (e^(iθ) − 1)Ω₀`, length `abs(e^(iθ) − 1)` | true | none |
| §4.2 model | the cylinder | `ω_∞³ = 3 dt∧du∧ω_I² = 6 dt∧du∧vol`; `Ω_∞∧Ω̄_∞ = −2i dt∧du∧4 vol`, `(i/8)(−8i) = 1`; `ω_∞(∂_t, ∂_u) = g(J∂_t, ∂_u) = 1` | true | none |
| §6.2 quotients | Diff₀ ⊂ spin diffeomorphisms ⊂ Diff; T⁷ | isotopy lifts a spin structure; `Hol(T⁷) = {1}`, in the "contained" variant only | true | none |
| §7.2 last Check | `f = 1 + ½ sin x⁰` | `d(f dx⁰³) = 0`; `ω₃² = 2f vol`, `ω_I∧ω₃ = ω_J∧ω₃ = 0`; `Q⁻¹ = f^(1/3) diag(1, 1, 1/f)`; `d(f^(1/3) ω_I) = (1/6) f^(−2/3) cos x⁰ dx⁰²³` | true | none |
| §1.4 against the supplier | ω = 2θ | HyperkahlerAndQuaternionKahlerGeometryDictionary §0.2: volume `det(Q)^(1/3) μ`; with μ_ω = 4 vol, Q = Id, `g_ω = 2g`; normalising matrix `det(Q)^(1/6) Q^(−1/2)` has determinant 1 | agrees | none |
| §8.1 Checks | blow-up of ℙ³ along a smooth base curve | `−K_Z = 4H − E`, primitive in `ℤH ⊕ ℤE`; fails for a singular base curve (Z singular) | true for a general pencil | C02 |
| §8.1 route | tubular neighbourhood of S | needs `TauCeti.SmoothEmbedding.exists_diffeomorph_normalBundle_subset`; not on the `*Needs:*` line | input unnamed | C01 |
| §8.2 | the same block; `2ℤ ⊂ ℤ` | `E|_S = C ∼ 4H|_S`, `N ≅ ⟨4⟩`, signature (1, 0); CGN25 after Definition 2.2: signature, no primitivity | true; cited fact over-reads | C03 |
| §8.3 | ϑ = π/2; flat ℝ⁴; sign change of ω^J, ω^K | `A_ϑ = [[cos, sin, 0],[sin, −cos, 0],[0, 0, −1]]`, det `(−1)(−1) = 1`, `A_ϑ² = Id`; `(x⁰, x², x¹, −x³)` pulls `(ω_I, ω_J, ω_K)` back to `(ω_J, ω_I, −ω_K)`; conjugating (1.7) gives `e^(−iϑ)` | true | none |
| §8.4 F (headline 3) | ζ₊ = 1, ζ₋ = 2 | θ₊ ∈ ℝ/2ℤ → u₋ ∈ ℝ/2ℤ, u₊ ∈ ℝ/ℤ → θ₋ ∈ ℝ/ℤ; `F*(dθ∧dt∧du) = du∧(−dt)∧dθ = dθ∧dt∧du`; remaining terms `du∧r*ω^I₋ + dθ∧r*ω^J₋ − dt∧r*ω^K₋` | defined and true | none |
| §8.4 extra-twisted | `t(z) = e^(iϑ) z̄`, z = v + iu | `v₋ = cos ϑ v₊ + sin ϑ u₊`, `u₋ = sin ϑ v₊ − cos ϑ u₊`, CGN25 (11); `−(i/2) dz∧dz̄ = −dv∧du`; matching ⇔ `r*(ω^I₋ + iω^J₋) = e^(iϑ)(ω^I₊ − iω^J₊)` and `r*ω^K₋ = −ω^K₊` | true | none |
| §9.2 | `α = λσ + β + λ̄σ̄`; 2σ; K3 | `nλλ̄ + (1 − n)λλ̄ = λλ̄`; factors `4^(n−1)`, `4^(2n−1)`; `½(e + e′)² = 1`, Fujiki constant 2 for the other normalisation | true | none |
| §9.3 | quartic; abelian surface | quartic: closed in ℙ³, π₁ = 1 (K3Surfaces §2.1), `h⁰(K_S) = h⁰(O_S) = 1`; abelian surface: `h¹(O) = 2`, not K3, so §2.1 does not apply | true | none |
| §9.5 (headline 4) | K3; K3^[2] | `a₁ = 1/2`, `a₀ = 2`; `(t/2 + 3)(t/2 + 2)/2 = (t + 6)(t + 4)/8`, value 3 at 0, leading `1/8 = 3/4!`; DHMV24 (5) with c = 3: `3∫l²m² = 3(0 + 2·1) = 6`, `∫l⁴ = 0` | true | none |
| §9.6 target | n = 1 | q is the cup product; trace of §F.6 | true | none |
| §9.6 sheaf moduli | arbitrary datum, n ≥ 2 | `c_f q_fⁿ = c_K q_Cⁿ` gives `q_C = u q_f`, `c_f = uⁿ c_K`; `uⁿ = 1` not derivable; holds when the fibre is of K3^[n]-type | hypothesis missing | R01 |
| §9.7 | elliptic K3; `S₁ × S₂ → S₁` | n = 1: 2-forms vanish on curves; product: `dim B = 2 = n`, σ restricts to σ₂ ≠ 0; Mat00 Theorem 1 gives every component of every fibre Lagrangian, so all smooth fibres | true | none |
| headline 1 (§§1.1–1.2) | φ₀, e₁; `(π, 0, 0)` | `(ι_(e₁)φ₀)² ∧ φ₀ = 6 e¹²³⁴⁵⁶⁷`; `49 − 35 = 14`; `z₁ ↦ −z₁` sends e²⁴⁶ to −e²⁴⁶ | true | none |
| headline 2 (§§7.1–7.2) | standard triple | φ_θ is the pullback of φ₀ by `(−t¹, −t², t³, x)`, determinant 1 | true | none |

## Verified sound

- Dependency check on the design's README, no UPWARD or CYCLE line:

  ```
  candidate: RicciFlatManifoldsAndSpecialHolonomyDictionary is not in the merge order yet; checked as if placed after HyperkahlerAndQuaternionKahlerGeometryDictionary (the intake inserts it when its design is accepted)
  depcheck: 117 roadmaps, 529 edges, 0 problem(s)
  ```

- Section check: the citations of HyperkahlerAndQuaternionKahlerGeometryDictionary, LengthSpacesAndPointedLimitsDictionary and MinimalModelProgramDictionary were read at the heads of the open pull requests that add them, and the result is `sections: 0 finding(s)` (no CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED line).
- Sources, the seeded sample (15 sections; the author flags no locator as unverified). Opened now at the locator, each supporting the statement except as C03 says: §2.2 (CH24, Definitions 1.1–1.2; CH13, Definition 1.11 for §3.1); §2.3 (CH24, the paragraph before Definition 1.3, Definition 1.3 and the sentences after it); §3.3 (CH24, Definition 1.4, Remark 1.5 (1)–(2), Proposition 1.6); §4.2 (CHNP15, Definitions 3.1 and 3.3 and the remark after; CGN25, eq. (7)); §6.2 (CGN25, Introduction, questions (i)–(iii) and the next paragraph); §8.1 (CHNP15, Definition 3.5 as the earlier rounds read it; Nor23, Theorem 1.1); §8.2 (CGN25, Definitions 2.2–2.3 and the text between); §8.3 (Nor23, eqs. (1.6)–(1.7), Definition 1.8; CGN25, eq. (10); CHNP15, Definition 3.9); §8.4 (CHNP15, eqs. (3.10)–(3.11); CGN25, Section 2.2, eqs. (8)–(16); Nor23, eq. (1.3), Theorem 1.9, Construction 1.10); §9.2 (Huy99, 1.9; DHMV24, Section 2.1); §9.3 (MSYZ25, Section 1 and footnote 1; Cha16, Theorem 2.4 (i)–(ii); Huy99, 2.1–2.2 headings); §9.5 (DHMV24, Section 2.2 with (6), (a), (b), Theorem 1.7, eqs. (3)–(5); Huy99, 1.11, eq. (2)); §9.6 (Cha16, Definition 2.3, Theorem 2.4 (i), (iii), eq. (2.1), and its proof); §9.7 (Mat99, Definition 2, Theorem 2, the Example; Mat01, Theorem 1 and the remark after; Mat00, Theorem 1, Corollaries 1–2). §7.2 (Liu24) rests on the third round's reading, whose row carries the computed values; I recomputed its Checks.
- Supplier sections opened now: on main K3Surfaces §§1.1 and 2.1 (headings of §§3.1, 5.2, 6.1), ComplexKahlerGeometry §7.3 and its layer list, PositiveMass §0.1 (decay for abs(α) ≤ 2, the order a parameter), GeometricTopology §1.5, IntegralLattices (lattices there may be degenerate, so "N is an even lattice" claims no non-degeneracy), the layer headings RiemannianGeometry Layer 1, SpinGeometry Layer 4, ComplexComparisonPartII Layer C-1; at its open head HyperkahlerAndQuaternionKahlerGeometryDictionary §§0.2 and 1.3 and its scope. The other citations resolve in the section check.
- Library names at the pins, each found: Mathlib `IsManifold`, `Bundle.RiemannianBundle`, `IsRiemannianManifold`, `CovariantDerivative.leviCivitaConnection`, `ContinuousAlternatingMap.curryLeft`, `Matrix.specialOrthogonalGroup`, `SimplyConnectedSpace`, `QuadraticForm`; Tau Ceti `SmoothForm`, `mextDeriv`, `SmoothForm.IsClosed` (by definition `mextDeriv form.val = 0`), `kahlerTwoForm`, `ricciTensor`, `iteratedCovariantDerivative`, `CovariantDerivative.continuousMultilinearMap`, `Diff`, `IntegralLattice.k3Lattice`, `IntegralLattice.IsPrimitiveEmbedding`, `ComplexAnalyticSpace`, `DivisionOctonionReal`, the pointwise `wedge` and `hodgeStar`.
- Planned supplier additions, as statements: Riemannian holonomy (RiemannianGeometry Layer 1), spin diffeomorphisms (SpinGeometry Layer 4), deformation equivalence (ComplexKahlerGeometry Layer 1), normal complex spaces (ComplexComparisonPartII Layer C-1). Each supplier is on main with the layer named; each statement is general and listed under its supplier as a section the package adds; searched again by object: RiemannianGeometry mentions holonomy twice in passing and defines no holonomy group, FourManifolds and TangentialBordism use spin diffeomorphisms without defining them, no roadmap defines deformation equivalence of compact complex manifolds, ComplexComparisonPartII uses normal analytic spaces (its C4 material) without a defining section. Positivity of definite triples is §1.4, which says where it belongs. Every `gap:` prerequisite of the plan has a `gaps` entry; none has the supplier `none`.
- Duplication by object: no roadmap on main or open pull request states G₂-structures, hypersymplectic structures, twisted connected sums, Calabi–Yau cones, the Beauville–Bogomolov–Fujiki form, the Fujiki constant or Lagrangian fibrations; "asymptotically conical" and "asymptotically cylindrical" occur in MeanCurvatureFlowDictionary for hypersurfaces and in HyperkahlerAndQuaternionKahlerGeometryDictionary's scope as left out. The folder is not on main: no second copy.
- Organisation: nine layers named by their mathematics, in an order the `*Needs:*` lines force (1 → 5 → 6, 2 → 3, 2 → 4 → 8, 1 and 5 → 7, Layer 9 independent). No machine path, pull-request number or LaTeX delimiter in the README, the plan or the manifest; the 22 works of the References are the 22 entries of the manifest.
- The Summary names no end goal; the filed text names none, so none is owed.

Overlap check: read HyperkahlerAndQuaternionKahlerGeometryDictionary, CalibratedGeometry, K3Surfaces, PositiveMass, K3SurfacesAndSymplecticBoundedness; definite and hyperkähler triples, hyperkähler rotations of one manifold, Eguchi–Hanson: HyperkahlerAndQuaternionKahlerGeometryDictionary (its scope leaves compact IHS manifolds and higher-dimensional AC Calabi–Yau metrics out); normalised holomorphic volume forms: CalibratedGeometry; hyperkähler K3 surfaces, the K3 lattice, simple connectivity: K3Surfaces; asymptotically Euclidean ends: PositiveMass; all cited, none restated. K3SurfacesAndSymplecticBoundedness (automorphisms and Picard lattices of K3 surfaces over fields) shares nothing.

Downstream use: moduli space of G₂-metrics on a twisted connected sum (CGN25, Theorems 4–5), 6 clauses: closed seven-manifold `M_T` → §8.4 with §4.2, the gluing map now defined; holonomy G₂ → §6.1 with the planned RiemannianGeometry section; C^∞ topology → ComplexKahlerGeometry §5.3; quotient by Diff(M) → `TauCeti.Diff`, GeometricTopology §3.1; homotopy and spin variants → §5.3 and the planned SpinGeometry section; polarising lattices and configurations → §8.2.

Downstream use: AC Calabi–Yau manifold with a given cone (CH24, Theorem C), 6 clauses: complete → `IsRiemannianManifold`, HopfRinow Layer 3; Calabi–Yau → §2.1; Calabi–Yau cone → §§2.2–2.3; Φ and K → §3.1; decay of g, J, Ω → §3.3 with `CovariantDerivative.iteratedCovariantDerivative`; rates → Conventions.

Downstream use: the ℓ-adic form on `H²(M_H(v)_k̄, ℤ_ℓ(1))` with relation (2.1) (Cha16, Section 3), 4 clauses: `M_H(v)` smooth projective → cited, Cha16 Theorem 2.4 (i); lifting and comparison data → §9.6; trace and cup product → EtaleCohomologyFoundations §F.6, ComplexComparisonPartII §C6.6; the constant `(2n)!/(n! 2ⁿ)` → §9.4 for a fibre of K3^[n]-type only (R01).

Filed text: 22 sections compared; departures: none. Carried as corrected by earlier rounds, checked against their findings: "Torsion-free hypersymplectic structure" (positivity), "Asymptotically cylindrical Calabi–Yau manifold" (compactness clause), "Twisted connected sum" (circle lengths and the constant, the third round's F01), "Hyper-Kähler manifold of K3^[n]-type" (projective S; see the question). "Definite triple of 2-forms", "Hyperkähler manifold" and "Hyperkähler rotation" are carried as citations of HyperkahlerAndQuaternionKahlerGeometryDictionary §§0.2 and 1.1–1.3, the name the board gave the filed "HyperkahlerAndQuaternionKahlerGeometry". R01 concerns a sentence the design adds beyond the filed text of board issue 41467.

Source independence: 16 passages compared with 11 sources (the definitions of §§2.2, 2.3, 3.1, 3.3, 4.2, 8.2, 8.3, 9.2, 9.5, 9.7, the cited facts of §§2.3, 9.3, 9.6, the gluing data of §8.4, the moduli of §6.2, the Check of §9.5), none shared beyond what the mathematics forces (the longest run is seven words, in the list of conditions on the cyclic group actions of §8.4 against CGN25, Section 2.1); largest share CHNP15, 47 of 177 locators; contents compared with CHNP15 (its Sections 2 and 3): independent, Section 2 feeds Layers 1, 5 and 6 and Section 3 Layers 4 and 8, with Layers 2, 3 and 7 between them in an order the `*Needs:*` lines force.

Research link: the sections are the vocabulary of Crowley–Goette–Nordström 2025 (ν̄-invariant, disconnected G₂ moduli), Conlon–Hein 2024 (AC Calabi–Yau classification), Liu 2024, Debarre–Huybrechts–Macrì–Voisin 2024, Maulik–Shen–Yin–Zhang 2025 and Charles 2016; rests on the README's Downstream consumers and on the opened texts.

Scope: mainstream mathematics — Invent. Math. 239 (2025) and 241 (2025), Duke Math. J. 173 (2024) and 164 (2015), J. Amer. Math. Soc. 37 (2024), Ann. of Math. 184 (2016), Acta Math. 232 (2024); venues read from the DOIs the manifest and the filed text record, publisher pages not opened.

## Not verifiable

- CdlO90 (Nuclear Phys. B 342, pp. 246–268): paywalled, recorded as uncertified; the explicit potential rests on CH13, Example 4.4, which the earlier rounds opened.
- The published numbering of the sources: only the arXiv texts were read (the README says it cites those).
- Whether a lift of `M_H(v)` with an IHS complex fibre not of K3^[n]-type exists: unknown to me; R01 rests on what the section's inputs prove, not on such an example.
- Whether an ACyl Calabi–Yau threefold with holonomy SU(3) and non-primitive N exists (C03): not checked; the correction is about what the locator says.
- No Lean was elaborated: this is a design, and this lane does not elaborate.
- Automatic checks set aside as false positives: none.

## Source issues

- **Misprint** in CHNP15 at eq. (3.10), printed page 21: the source says the gluing map sends the cylinder coordinate t to T + 1 − t on the region T < t < T + 1; it should be 2T + 1 − t, which maps that region to itself; affects nothing.

## For the human reviewers

- Venues: the journals in the scope line were read from the DOIs recorded in `packages/RicciFlatManifoldsAndSpecialHolonomyDictionary/sources.toml` and the filed text; the publishers' pages were not opened.
- Licence: all texts read are arXiv copies; CdlO90 is cited by its pages without its text.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "c562dcd427ace13a6810ddc8d90825b306878b20", "job": "REV-DESIGN-RicciFlatManifoldsAndSpecialHolonomyDictionary~4", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
