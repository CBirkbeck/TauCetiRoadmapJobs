# Review of PadicDifferentialEquationsAndRigidCohomology (pull request #5289 at e8a2a56)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 142 changed lines since `e63e000`. I checked the six added units and the nine list lines this pull request adds or extends, reading Drinfeld–Kedlaya, Abe–Esnault, André and Katz–Messing at the cited locators. There are two findings, both cases where the cited source proves less than the unit states. §RD.5.119 states Abe–Esnault's Lefschetz isomorphism for every overconvergent isocrystal with unipotent monodromy, but the source proves it only for isocrystals whose constituents admit a Frobenius structure; §RD.7.23 takes its crystalline case from Katz–Messing's Theorem 2, whose part on cycles covers Weil cohomologies only. There are also five small corrections (two in untouched text) and two format notes; nothing is left for a human to decide.

## R01 (P2) — §RD.5.119 drops the source's restriction to isocrystals whose constituents carry a Frobenius structure

The unit asserts its isomorphism for every isocrystal of §RD.3.24 with unipotent monodromy, and says "No Frobenius structure is assumed" (line 10986). For an isocrystal with a constituent that admits no Frobenius structure, the cited source proves nothing, so an implementer who follows the citation has no proof for part of the statement.

In the journal version, whose numbering the unit cites, Corollary 2.4 (p. 1255) is stated for tame isocrystals with nilpotent residues "in Isoc(X∖Z)". Their §1.1 (p. 1247) defines that category as the full subcategory of Berthelot's overconvergent isocrystals, with `ℚ̄_p`-structure, consisting of the objects each of whose constituents can be given an `i`-th Frobenius structure for some `i > 0`. Remark (ii) on p. 1248 warns that this category differs from Berthelot's. Remark 2.5 (p. 1255) removes only the finiteness of the base field ("any base tuple"). The proof works in the holonomic arithmetic `D`-module formalism of their §1.3. So the source's "no Frobenius structure" means that none is part of the data, not that none need exist.

The smallest change is to add the hypothesis that every constituent of `E` admits an `n`-th Frobenius structure for some `n ≥ 1` (Abe–Esnault §1.1, the category PadicDifferentialEquationsAndRigidCohomologyPartII already names). Then replace "No Frobenius structure is assumed" by "No Frobenius structure is part of the data". Both Checks stay as they are, since `O_X` and the pullback of the Dwork isocrystal carry Frobenius structures. Otherwise, cite a source that proves the statement on the whole of §RD.3.24's category.

## R02 (P2) — Katz–Messing's Theorem 2 does not state the crystalline equality that §RD.7.23 takes from it

The proof sketch says "The equality is Katz–Messing's Theorem 2; it is taken from the source" (line 14011). A reader who opens the theorem finds no statement about endomorphisms acting on crystalline cohomology, so the unit's whole content, the crystalline side, is unsupported as cited.

Theorem 2 (pp. 76–77) has two parts:

- Part 1) allows two kinds of theory: a Weil cohomology in Kleiman's sense, or crystalline cohomology tensored with `Frac W(F̄_q)`. The source adds that the crystalline class of a cycle is so far defined only for smooth subvarieties. Its conclusion is that the Künneth components of the diagonal are `ℚ`-combinations of graphs of Frobenius iterates.
- Part 2) is the statement that the characteristic polynomial of an integrally algebraic cycle lies in `ℤ[T]` and does not depend on the theory. It is stated only "if ℋ is a Weil cohomology", and its proof is one line: it "follows from 1) for any Weil cohomology", citing Kleiman, Prop. 2.6.

Nothing in the paper makes crystalline cohomology a Weil cohomology.

The smallest change is to write the step that carries part 2) over to crystalline `H¹` and cite what it uses. One route is that crystalline cohomology tensored with `K_0` is a Weil cohomology, with a cycle class for all cycles. Another is the derivation from part 1): for an endomorphism `α`, the cycles that enter are the graphs of the maps `α^m ∘ F^j`, which are smooth subvarieties, so the crystalline class of part 1) and a Lefschetz trace formula for these graphs suffice. Neither this README nor the consumer's states that step at present.

## C01 — Two of the added downstream-consumer lines name uses that the consumers do not make

A reader of the list would take §RD.6.99 and §RD.5.119 to be in use, and would expect a later change to them to affect the named consumers. Line 14040 says KloostermanSheavesAndBesselIsocrystals uses "the bound of boundary breaks by formal slopes §RD.6.99 in its §§6.3–6.4". At this head, the *Needs:* lines of its §6.3 and §6.4 cite `gap:formal-slope-comparison`, not §RD.6.99. That contract says §RD.6.99 does not cover the connection of §§6.3–6.4, whose coefficients are arbitrary `p`-adic.

Likewise, line 14041 says PadicDifferentialEquationsAndRigidCohomologyPartII uses §RD.5.119 "in its §MS.5.8". The *Needs:* line of §MS.5.8 cites `gap:docile-curve-restriction` only, whose text says §RD.5.119 does not cover its good-position hypothesis. Drop the two clauses. The lines would then read "… uses the dense-open convergence criterion §RD.3.54 in its §3.4." and "… uses the descent of `(σ,∇)`-submodules from `R^bd` to the bounded disc ring §RD.5.118 in its §MS.1.5."

## C02 — §RD.3.55 stops short of the case its source also proves and its consumer applies

Drinfeld–Kedlaya's Proposition 4.2.3 and Corollary 4.2.4 (p. 11) show that Theorem 1.1.5 holds in `F-Isoc(X) ⊗_{ℚ_p} L` for every finite extension `L` of `ℚ_p`, and in `F-Isoc(X) ⊗ ℚ̄_p`. These are objects with an `L`-action, with indecomposability taken in that category, which is a weaker hypothesis than indecomposability after forgetting `L`. The unit states only the case without coefficients, while PotentialAutomorphyDworkMotivesPartII §7.12 applies it to companions, which carry such coefficients (the description says so too). A second clause stating the coefficient form, with that locator, would close the step.

## C03 — §RD.6.99 is narrower than André's Proposition 3.2 and than the step of §RD.6.97 it names

André's Proposition 3.2 (p. 788) applies to differential modules over Laurent series in `1/z` with coefficients in `K ∩ ℚ̄` that converge on `|z| > 1`. §RD.6.97 step 3 restates it in that generality. §RD.6.99 asks for rational-function coefficients over `F(z)`, a special case. Nothing becomes false, but an implementer would prove less than the source gives. The unit could state the source's class and keep the algebraic connection as its main instance.

## C04 — Untouched text: the statements of §§RD.2.31–RD.2.33 and the overview still give the supplier's domain as finite extensions of `ℚ_p`

The previous review raised this, and it is not repaired. §RD.2.31 (line 4503) still says "When `K` is a finite extension of `ℚ_p` (so `k` is finite)", and the same clause stands in §§RD.2.32–RD.2.33. The overview (line 53) still says "for `K` finite over `ℚ_p` and an overconvergent lift". Meanwhile NoncommutativeAndEquivariantIwasawa §F.6.2 covers perfect residue fields, as the *Needs:* lines beside these statements already say. This is for a separate pull request: replace the clause by "When `k` is perfect".

## C05 — Untouched text: citations still quote NoncommutativeAndEquivariantIwasawa §§F.6.1–F.6.2 under former titles

The previous review raised this too. Lines 191, 3843, 4184, 4341, 4523, 4545, 4568 and 14730 quote "*Field Robba and étale prefix*" or "*Slope and local-monodromy prefix*". The supplier's headings are "F.6.1 Field Robba and étale realization" and "F.6.2 Field slopes and local monodromy". For a separate pull request: quote the headings as they are.

## N01 — Two of the new units have Checks that use sections their *Needs:* lines do not list

The second Check of §RD.5.119 uses the Dwork isocrystal (§RD.6.42) without naming a section, and the Checks of §RD.6.99 use §RD.1.46 and §RD.3.17. List them as used by the Checks only.

## N02 — The new reference entry for Abe–Esnault would be clearer with its version and open copy

The entry (line 14902) says that page locators refer to the author's PDF, but this README cites no page of the paper. Its locators "Corollary 2.4 and Remark 2.5" follow the journal numbering: in arXiv v1, 2.5 is the irreducibility theorem and §2 assumes a finite field. Say that the numbering is the journal version's, and link its open copy on Numdam (doi:10.24033/asens.2408).

## Questions for the author

- §RD.5.118 rests on de Jong's Proposition 6.4, which I could not read (Invent. Math. 134 is behind a paywall). Does that proposition assume a perfect or an algebraically closed residue field, and does it allow any Frobenius lift preserving `O_K[[t]]`, as the unit does?

## Verified sound

| Statement | Instances tried | Values computed on both sides | Result; change |
| --- | --- | --- | --- |
| §RD.3.54, Dwork Check | `∇1 = −π dt`, `p = 3`, `k = 3`, `U = G_m` | `|(−π)³/3!| = 3^(−3/2+1) = 3^(−1/2) = p^(−s_3(3)/2)` in `K⟨t⟩` and `K⟨t,t⁻¹⟩`; convergent on both | Agree; none |
| §RD.3.54, non-example | `∇1 = −dt`, `k = 3^m`, `λ > 3^(−1/2)` | `|1/k!|λ^k = 3^((3^m−1)/2)λ^(3^m) → ∞` on both rings | Neither convergent; none |
| §RD.3.54, density | `Spf O⟨t⟩ ⊔ Spf O⟨s⟩`, `U` first component | Idempotent `e₂`: norm 1 in `R_K`, image 0 in `R′_K`; `∇1 = −ds` convergent on `U` only | Hypothesis needed; none |
| §RD.3.54, steps 2–5 | `A` reduced noetherian, `h` outside minimal primes | `h` nonzerodivisor ⇒ `A → A[1/h]` injective ⇒ `R ∩ πR′ = πR`; `M → M′` isometric; §RD.3.17 with `Z = ∅`, `[X]_λ = 𝔛_K` | Derivation sound; none |
| §RD.3.55 against DK Theorem 1.1.5 (p. 3) | Legendre family, `p = 3`, supersingular `λ = −1` | Generic slopes `1, 0`, gap `1 ≤ 1`; slopes `1/2,1/2` at `λ = −1` exclude a sum of rank-one objects (integral slopes) | Agree; none |
| §RD.3.55, negative control | constant `1 ⊕ (Φ = p²)` | Slopes `2, 0`, gap `2 > 1`; decomposable | Indecomposability needed; none |
| §RD.3.55, generality | DK Prop. 4.2.3, Cor. 4.2.4 (p. 11) | Source: also in `F-Isoc(X) ⊗ L`, `L/ℚ_p` finite; unit: no coefficients | Narrower; C02 |
| §RD.5.118, PID claim | `O_K[[t]][1/π]` | Regular local dim 2 ⇒ UFD; primes avoiding `π` have height ≤ 1 ⇒ dimension 1 UFD ⇒ PID | Sound; none |
| §RD.5.118, constant Check | `K = ℚ_p`, `σ_K = id`, `F_V = diag(1, p)` | `D`-stable `P = R^bd ⊗ W` (constants of `d/dt` are `K`, Plücker); `W ∈ {0, Ke₁, Ke₂, V}`; `N = K[[t]]₀ ⊗ W` | Agree; none |
| §RD.5.118, `log(1+t)` Check | coefficients `1/n` | `|1/p^m| = p^m` unbounded; converges on `|t| < 1` | True; none |
| §RD.5.119, docility Check | `X̄ = P²`, `Z` line at infinity, `C: x = 0`, `∇e = πe dx` | `exp(−πx)` converges only on `|x| < 1`: `H⁰(A²) = 0`; `E|_C` trivial: `H⁰ = K` | `0 ≠ 1`; none |
| §RD.5.119 against AE Corollary 2.4 | category of Cor. 2.4 (§1.1, p. 1247; Rem. (ii), p. 1248) | Source: constituents admit a Frobenius structure; unit: every object of §RD.3.24, "No Frobenius structure is assumed" | Missing hypothesis; R01 |
| §RD.5.119 against AE Remark 2.5, Lemma 2.3 | perfect `k`; intermediate intersections | "Any base tuple" supports perfect `k`; induction in Lemma 2.3 uses a smooth ample `H ⊇ C`, matching smooth `Y_j` | Agree; none |
| §RD.6.99 against André Prop. 3.2 (pp. 788–789) | Dwork `∇e = πe dz`, `F = ℚ(π)` | In `u`: `−πu⁻² du`, formal slope 1; `R(ρ) = ρ²`, break 1; `1 ≤ 1` | Equality; none |
| §RD.6.99, Kummer Check | `a = 1/2`, `p` odd | `binom(−1/2, n) ∈ ℤ_p` ⇒ full radius, break 0; formal slope 0 | Agree; none |
| §RD.6.99, rank two | Swan 1, formal slopes `1/2, 1/2` | Breaks `≤ 1/2`, sum 1 ⇒ `1/2, 1/2`; `(0, 1)` excluded | Agree; none |
| §RD.6.99, generality | André's ring: `(K ∩ ℚ̄)((1/x))` convergent on `|x| > 1` | Unit: entries in `F(z)`, poles `|z₀| ≤ 1`, a special case; §RD.6.97 step 3 has the source's class | Narrower; C03 |
| §RD.7.23, CM Check | `y² = x³ − x` over `𝔽₅`, `α(x,y) = (−x, 2y)` | `#E = 8`, `a = −2`, `P_π = T² + 2T + 5`; `α² = −1`, `P_α = T² + 1`; `π = −1 ± 2α`: trace `−2`, norm `5` | Agree; none |
| §RD.7.23, `[n]` Check | `g = 1`, `n = 2, 0` | `P = (T − n)²`; `P(0) = 4 = deg[2]`; `deg[0] = 0` | Agree; none |
| §RD.7.23 against KM Theorem 2 (pp. 76–77) | parts 1) and 2) | Part 2) only "if ℋ is a Weil cohomology"; crystalline only in part 1), with classes of smooth subvarieties | Unsupported; R02 |
| List line 14040 | Kloosterman *Needs:* of §3.4, §6.3, §6.4 | §3.4 cites §RD.3.54; §§6.3–6.4 cite `gap:formal-slope-comparison` only | Half untrue; C01 |
| List line 14041 | PartII *Needs:* of §MS.1.5, §MS.5.8 | §MS.1.5 cites §RD.5.118; §MS.5.8 cites `gap:docile-curve-restriction` only | Half untrue; C01 |
| List lines 14042–14043, 14516, 14540, 14560, 14900–14902 | PotentialAutomorphyDworkMotivesPartII §7.12; ProetaleCohomologyOfPAdicCurvesAndTowers §4.6; contracts; references | §7.12 cites §RD.3.55; §4.6 cites §RD.7.23; each contract and reference is cited by a new unit | True; N02 on 14902 |
| Previous review's C01, C02 | lines 53, 4503, 191, 3843, 14730 | Clauses and italic titles unchanged | Not repaired; C04, C05 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §RD.3.54 | AdicSpacesPartIII §R3.2 | yes, on main; bold item "Kiehl's theorem: coherent sheaves on a strongly noetherian Tate affinoid are the `M̃`" | yes: coherent sheaves are `M̃` with `M` finite; finite projective descent | used for `Γ(𝔛_K, E)` finite projective |
| §RD.7.23 | AbelianSchemesAndArithmeticModuli §A6.11 | yes, on main, unchanged by this pull request | yes: `P_α = det(X − V_ℓα)` for `α ∈ End A`, integral and independent of `ℓ ≠ p`; fails for `ℓ = p` | |
| §RD.5.118 | Tau Ceti `PowerSeries.HasGaussNorm.subring` | yes, `TauCeti/RingTheory/PowerSeries/Bounded.lean` at `f98bd9c` | yes: at radius 1, membership iff bounded coefficients (`HasGaussNorm.mem_subring_one_iff`) | library, not a roadmap |

- Source locators checked against the text: 7 (Drinfeld–Kedlaya Theorem 1.1.5, p. 3, and Proposition 4.2.3/Corollary 4.2.4, p. 11; Abe–Esnault, journal version, §1.1, p. 1247, Remark (ii), p. 1248, Corollary 2.4 and Remark 2.5, p. 1255, compared with arXiv v1; André Proposition 3.2, pp. 788–789; Katz–Messing Theorem 2, pp. 76–77, from the GDZ scan, rendered page images read).
- Library declarations opened at the pin: `PowerSeries.HasGaussNorm.subring`, `PowerSeries.HasGaussNorm.mem_subring_one_iff` (`TauCeti/RingTheory/PowerSeries/Bounded.lean`, Tau Ceti `f98bd9c`).
- Cross-roadmap citations resolved: 2 supplier sections (above) and 6 consumer sections (KloostermanSheavesAndBesselIsocrystals §§3.4, 6.3, 6.4; PadicDifferentialEquationsAndRigidCohomologyPartII §§MS.1.5, MS.5.8; PotentialAutomorphyDworkMotivesPartII §7.12; ProetaleCohomologyOfPAdicCurvesAndTowers §4.6).
- Record: 8 layers at the merge base and at the head; 0 headings removed, 6 added, each at the end of its layer with the next free id; 2 old lines grown at their ends; `Suggested.lean` unchanged.
- Duplication: none of the six statements is on main, in an open roadmap pull request, in Mathlib or in Tau Ceti; §RD.6.97 step 3 contains the comparison of §RD.6.99 inside a proof sketch (C03).
- Automatic checks at this head: all passed. Elaboration of `TauCetiRoadmap/PadicDifferentialEquationsAndRigidCohomology/Suggested.lean`: 14 `sorry` warnings, no error.
- Dependency check output: "depcheck: 30 roadmaps, 160 edges, 0 problem(s)"; no UPWARD or CYCLE line.
- Files changed outside the folder: only the 18 roadmap folders this pull request names as its own; none outside `TauCetiRoadmap/`.

Previous review: it read another pull request's head and had no findings. Its C01 and C02 lie in untouched text and are not repaired (C04, C05 here). Its C03 concerned that pull request's description.

Overlap check: read PadicDifferentialEquationsAndRigidCohomologyPartII, CrystallineCohomology and PadicHodgeTheory (main), and the consumers KloostermanSheavesAndBesselIsocrystals, PotentialAutomorphyDworkMotivesPartII and ProetaleCohomologyOfPAdicCurvesAndTowers. None states the dense-open convergence criterion, the Drinfeld–Kedlaya bound, de Jong's descent, the docile Lefschetz isomorphism, André's comparison or the endomorphism form of Katz–Messing; the consumers only cite them; owner of all six: this roadmap.

Source independence: changed passages only; 6 passages (the statements and proof sketches of §§RD.3.55, RD.5.119, RD.6.99, RD.7.23, and two hypothesis bullets) compared with 4 sources (Drinfeld–Kedlaya, Abe–Esnault, André, Katz–Messing), none shared beyond forced phrases ("complete intersection of ample divisors"); no layer added, removed or reordered, so the arrangement was not compared.

Research link: The roadmap develops p-adic differential equations and rigid cohomology after Kedlaya (2001–2002); the new units supply results of Drinfeld–Kedlaya (2017), Abe–Esnault (2019), André (2002) and Katz–Messing (1974) to the Bessel-isocrystal, potential-automorphy and p-adic Hodge roadmaps that cite them. Rests on the README and the four sources read.

## Not verifiable

- de Jong, *Homomorphisms of Barsotti–Tate groups and crystals in positive characteristic*, Proposition 6.4 (cited by §RD.5.118): Invent. Math. 134 resolves only to the publisher's paywall; no open copy was found through the sources service.

## Source issues

- none

## For the human reviewers

- none
