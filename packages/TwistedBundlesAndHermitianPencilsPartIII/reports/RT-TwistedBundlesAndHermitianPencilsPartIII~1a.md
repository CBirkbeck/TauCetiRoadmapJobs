<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/42219#issuecomment-7975193721 -->
Red team round 1 pass a (claude) of 3fc6a2f

Verdict: needs_changes

**Source independence:** 21 passages compared with 5 sources, none shared; largest share OAI26lib, all 30 of the README's Locator lines against 5 for all other sources; contents compared with OAI26lib: the worker holds one file of it (SurfaceDeformation/Main.lean), whose import order the route of 25.1 does not follow line by line; the folder's arrangement could not be read; the README's order 17 → 25 is forced by its `*Needs:*` lines (18 needs 17, 19 needs 17, 21 needs 20, 22 needs 21, 23 needs 19–22, 25 needs 18, 23, 24).

**Research link:** 25.1 is the geometric deformation statement behind the exclusion statement from which TwistedBundlesAndHermitianPencils deduces the Tate conjecture for divisors over finite fields (OpenAI, 2026, preprint and formal library); rests on the README's Summary and OAI26lib Main.lean.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the published-mathematics, personal-mathematics and importance tests for the OpenAI collection, which carries every headline here (OAI26lib; OAI26TCD, a preprint, not refereed). Field: arithmetic geometry, mathematics. The cited authors (OpenAI) do not match the pull request's author.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The resolution statement (R₀) is cited as DivisorClassesOnSurfacesOverFiniteFields §5(b), but at that roadmap's head §5.2 is the finiteness of Ш and (R₀) is §10.6

   A reader who follows the citation lands on a section about Tate–Shafarevich groups. The citation
   stands in Conventions (iv) (`packages/TwistedBundlesAndHermitianPencilsPartIII/README.md` line 132)
   and in Scope and ownership (line 1365); by the README's own Conventions (vi), §5(b) means §5.2. At
   the head of the open pull request that adds DivisorClassesOnSurfacesOverFiniteFields, the heading
   `### 5.2 Finiteness of Ш` stands at README line 999, and (R) and (R₀) are defined under
   `### 10.6 The resolution statement` (line 1815; its line 2042 says "(R) and (R₀) of §10.6"). The
   filed text (board issue 40712, "Owned elsewhere" and §§18–19) wrote §5(b) when that roadmap was
   planned with another numbering; the citation follows the text to the id it has now. Smallest repair:
   write `DivisorClassesOnSurfacesOverFiniteFields §10.6` in both places (it stays a named home, not a
   supplier edge).

2. **F02** (P2) The paragraph "Relation to DivisorClassesOnSurfacesOverFiniteFields" attributes to that roadmap two statements it does not make

   The paragraph (README lines 1419–1427) says that roadmap "gives the geometric deformation statement
   as its formal locator" for its joint statement and "counts that statement among the seven inputs of
   the formal exclusion term, the compression statement being among the four others". At the head of
   the open pull request that adds it, the joint statement on surfaces is J7 in §8.4 (README line
   1451), whose locator line (line 1470) names only the manuscript (OAI26TCD Lemma 3.1, Theorem 3.11
   and §3.5.1); the words "deformation", "compression" and "inputs of" occur nowhere in that README
   (searched case-insensitively, 0 hits), and no passage counts seven inputs. The count of seven class
   hypotheses is a fact about the formal library, recorded in TwistedBundlesAndHermitianPencils §4.5,
   Checks (OAI26lib, BoundedGerbeExponent/UniformBound.lean, instance exclusion). Smallest repair:
   say that DivisorClassesOnSurfacesOverFiniteFields §8.4 states the joint statement J7 in the
   manuscript's form as a named input with manuscript locators, and attribute the "seven inputs, the
   geometric deformation statement among them, the compression statement among the others" to the
   formal library (OAI26lib, Assembly/TateSurface.lean) and to TwistedBundlesAndHermitianPencils §4.5,
   not to that roadmap. The last sentence of the paragraph (the counterpart is not the joint statement
   as written there: no failure hypothesis, no Frobenius-fixed class, no cross, no clause on orders)
   agrees with §8.4 and stays.

3. **F03** (P2) Step (3) of 19.2 takes the normalisation of S in a finite étale cover of U as finite over S on the strength of SchemeAndStackFoundations §4.13, which states only the normalisation of a curve in its own function field

   An implementer of 19.2 finds no supplier for the finiteness of f : B → S. Step (3) (README lines
   440–446) defines B as "the normalisation of S in U′ (SchemeAndStackFoundations §4.13)" and uses
   that f is finite. §4.13 on main states: regularity of normal locally Noetherian schemes of
   dimension ≤ 1, and, for Y integral of dimension ≤ 1 "with the normalisation Y^ν → Y of Y in its
   function field … finite", that Y^ν is regular and a modification. The normalisation here is in the
   function field of U′, a finite separable extension of that of S; its finiteness is the N-2
   (Japanese) property, SchemeAndStackFoundations §0.20 (`TauCeti.Ring.IsJapanese`: "for every finite
   extension L of the fraction field … the integral closure is finite"). Regularity of B is covered by
   §4.13 (normal of dimension 1). Smallest repair: in step (3) cite
   `SchemeAndStackFoundations §§0.20 and 4.13` (finiteness of the normalisation in a finite extension;
   regularity), and add §0.20 to the `*Needs:*` line of 19.2, to the Dependencies paragraph of Layer 1
   and to the SchemeAndStackFoundations entry of the supplier contracts. 17.5 is not affected: it
   normalises an integral curve in its own function field, which §4.13 states.

**Summary.** Three findings, all P2 and all about citations: two citations of
DivisorClassesOnSurfacesOverFiniteFields that do not match that roadmap at its open head, and one
step of 19.2 that uses a finiteness statement its cited section does not make. No stated theorem,
definition, Check or route was found false; the three supplier additions were recomputed and hold.
Three small corrections and three format notes, none blocking.

## C01 — The Check of 23.1 calls the double planes z² = xy − b·w² a family, but they are not a family in the sense the section uses

Fairness is defined for a family M of TwistedBundlesAndHermitianPencilsPartII §3.1(c), which carries
corner roots a_(b,i) ∈ Γ(S, N). For the book T² − (xy − b·w²) the restriction to the corner
(0 : 0 : 1) is T² + b, whose roots ±√(−b) are not sections over the b-line, so this is not such a
family over that base (README lines 1000–1003). The geometry of the Check is right (smooth fibre for
b ≠ 0, singular at b = 0). Either say "a flat family of double planes (not a family of sheets)", or
pull it back along b = −c² so that the corner roots ±c exist.

## C02 — The sentence that the isomorphism case of proper excision "is also reached through h-descent (ArcTopologyAndDescent §§1.3–1.4)" names sections that state the h-sheaf criterion, not that torsion étale cohomology is an h-sheaf

ArcTopologyAndDescent §1.3 defines the h-site and abstract blow-up squares and §1.4 proves that an
fppf sheaf sending abstract blow-up squares to pullbacks is an h-sheaf, and conversely (README
lines 1355–1358 here). The step "étale cohomology with torsion coefficients is an h-sheaf" is not in
those two sections. Say "the criterion of ArcTopologyAndDescent §§1.3–1.4 turns h-descent into
excision for such squares", or name the section that gives h-descent for torsion étale cohomology
if one exists.

## C03 — The contract line for AlgebraicModuliForArithmeticGeometryPartII §0.1 lists "nonnegative for a bundle with a nonzero section", which §0.1 gives only through its divisor formula

§0.1's API has additivity, the finite-pullback law and, on a regular integral proper curve,
deg L = Σ n_x[κ(x):κ] for the divisor of a nonzero rational section. Nonnegativity for a bundle with
a nonzero section is the case of a regular section, whose divisor is effective. One clause ("by the
divisor formula for a regular section") in the contract entry (README lines 1568–1570) would let a
reader find it.

## N01 — `*Needs:*` lines name the three added sections by layer and description while routes, Dependencies and contracts name them by id

17.4, 18.2, 21.1, 21.2 and 22.4 write "EtaleCohomologyFoundations Layer EC.4 (its section on proper
excision)", "SchemeAndStackFoundations Layer 5 (its section on dilatations)" and "AdicEtaleGeometry
Layer A1 (its section on uniform approximation over a base)"; elsewhere the same sections are
§F.2.8, §5.14 and §A1.17. One form, the id, would let a reader match them.

## N02 — SchemeAndStackFoundations §5.14 is added by two other changes as well

An open pull request and the board package DonaldsonThomasTheoryDictionary each add a §5.14 to
SchemeAndStackFoundations (there: Segre classes of cones). The second to merge renumbers its
addition and its citations.

## N03 — SchemeAndStackFoundations §5.14 could name the pinned universal property of the affine dilatation

The pinned Tau Ceti has `TauCeti.AlgebraicGeometry.existsUnique_comp_affineBlowup_eq_iff`
(`TauCeti/AlgebraicGeometry/Blowup/Dilatation.lean`): lifting to `Spec R[I/a]` for test schemes on
which `V(a)` is an effective Cartier divisor. It is the affine form of the comparison with
Proposition 2.6 of MRR20 that §5.14 draws; it is not the statement of §5.14 (all test schemes, with
the section u as data), so nothing is duplicated.

## Verified sound

Counts: 0 declarations in `Suggested.lean` (module docstring read whole); 30 README targets read
(17.1–17.6, 18.1–18.2, 19.1–19.2, 20.1–20.5, 21.1–21.4, 22.1–22.4, 23.1–23.4, 24.1–24.2, 25.1) and
the 3 added units; 21 source locators verified; 65 Checks recomputed (58 in the README, 7 in the added units); 70 rows of
supplier citations of `*Needs:*` lines checked (table below, one row per section and cited section or run of sections); 19 pinned declarations opened.

**Headline theorems and `Suggested.lean`.** Headlines: descent (18.1, 18.2), extension (19.1, 19.2),
depth (22.4), travel (23.3, 23.4), geometric deformation (25.1). None is stated; the docstring names
each and what it lacks. I checked the claim at the pin: `smallEtaleExtensionByZero`
(`TauCeti/AlgebraicGeometry/Sites/Etale/ExtensionByZero.lean`) has the adjunction, exactness,
fibres and restriction along the same étale map, and the vanishing of the pullback off the image,
but no comparison f⁻¹j_! ≅ j′_!f′⁻¹ for a morphism of schemes, so f^* on H^i(X, j_!j^*ℤ/n) for a map
of pairs is not available; `relativeH'` (`TauCeti/CategoryTheory/Sites/SheafCohomology/Relative.lean`)
has no restriction along a closed immersion; flags and panels are not at the pins. No statable
headline is absent, nothing is padding, no `set_option`, no sorry'd data. No Lean was run (the file
has no named declaration, so there is no signature to compare).

**Adversarial pass** (statement; instances; values; result).

| statement | instances tried | values computed | result |
|---|---|---|---|
| Conv. (i) c₁^ζ | n = 3, 5, u = 2; n ≤ 2 | (ζ∘u)_*⁻¹ = u⁻¹ζ_*⁻¹; 2⁻¹ = 2 in ℤ/3, 3 in ℤ/5; −1 = 1 for n ≤ 2 | holds; sign pinned by TwistedBundlesAndHermitianPencils Conv. (v), Checks (trace +1) |
| 17.1 | U = ∅; f = id | W = {m} not open on a curve; id has W = U ∪ {φ}, cofinite | holds |
| 17.2 | n = 1; Z = X; S × F | all groups 0; H²(X,X) = 0; retraction (W×F, W×G) → (F, G) | holds |
| 17.3 | ℙ² ∖ line, ℙ² ∖ conic, Z = ∅ | 𝔸²; complement of a section of O(2); ℙ² not affine | holds |
| 17.4 (a)–(d) | nodal cubic; Y = Spec k with X elliptic, U = ∅; n = p; n = 1 | E finite, H^i(E) = 0 for i > 0 so H¹(Y) ↠ H¹(Z) ⊕ H¹(X) and H²(Y) ↪ H²(Z) ⊕ H²(X); cubic: H¹ = ℤ/n → 0, H² = ℤ/n ≅ H²(ℙ¹); elliptic: 0 → (ℤ/n)² not onto | holds; hypothesis g(X) ∩ U ≠ ∅ needed and present |
| 17.5 | dim Y₀ = 0; nodal cubic in degree 1; h on ℙ², n = 2 | C a point, H² = 0; loop class vanishes on curves, not on Y; h restricts to generator on a line | holds; induction terminates (Z ⊊ Y) |
| 17.6 | j_!A, j_*A; pushforward along t ↦ t² on 𝔾_m | stalks 0, A: germs of sections; (ℤ/2)² versus diagonal ℤ/2 when not constant off m | holds; fibre of V ×_W V over m is the single point (v, v) since κ(v) = k |
| 18.1, 18.2 | f = id; ℙ² with conic, n = 2; n = 1; f(η) ∈ ∂Q | H²(ℙ², conic; ℤ/2) = ℤ/2, π(v) = h not curve-zero; f(η) ∈ ∂Q forces ∂P = P, dim 1 ≠ 2 | holds; uses neither n invertible nor Q separated |
| 19.1, 19.2 | constant family; n = p (Legendre); n = 1; U = ∅ | E₂^(a,b) = 0 for a > 0, b < 2, so d₂, d₃ from E^(0,2) land in 0; H¹(E_λ; ℤ/p) = ℤ/p or 0 | holds given R03 |
| 20.1 | j = 0, 1; τ = σ² | X₀ = ∅ (t⁰ = 1), X₁ the fibre; double point excluded | holds |
| 20.2 | δ = 0 on O(−1); constant family | deg −1 < 0 excluded; H ⊗ H_x⁻¹ = O = π^*O | holds |
| 20.3, 20.4 | place with δ(c) = 0; conic over ℝ; deg Δ = 1, κ = 0 | ι₁^*π^*δ = 0 ≠ 1; no place, no evaluation; 1 ≤ 0·e fails | holds |
| 20.5 | corner section | σ^*m_(b,j) = t_g·δ_(ij), becomes δ_(ij) after trivialising | holds (PartII §3.1(c)) |
| 21.1 | t^N u = v; x = 0, δ = t; δ ↦ aδ | Spec k[t,u]; Spec k[t,u]/(tu) ≠ blow-up of (t); y ↦ a⁻¹y | holds |
| 21.2, §5.14 | x = 0; regular pair | u is t-torsion, b not flat; Tor₁^A(I^(n+1), −) squeezed between Tor₂(I^n/I^(n+1)) = 0 and Tor₁(I^n) = 0 | holds; no noetherian hypothesis needed |
| 21.3, 21.4 | unit ink, r = id, δ = 1 | Y = M.X, y = x; marks in π^*(r^*Λ_ink ⊗ Λ_h) = π^*Δ = H ⊗ H_x⁻¹ | holds |
| 22.1, 22.2 | S = ∅; E = Y; S = Y = 𝔸¹ with {0}, {0,1}; n = p | H⁰: ℤ/n → (ℤ/n)² diagonal; H¹(𝔸¹; ℤ/p) ∋ class of t ≠ 0; S = Y gives H^q(Y, E) = 0 | holds |
| 22.3, 22.4 | good(g) = B; x = 0; D = Spec k[t,z]/(tz); basic example | bad(δ) = ∅; x = 0 with b flat forces empty fibre over bad(δ); k[t,z,u]/(t(t^(N−1)u − z)) has t-torsion, so not admitted; H²_(Y₀)(𝔸²) = H¹(𝔾_m) = H²₀(𝔸¹) | holds; K′₀ = K₀ follows from flatness of Z as the route says; N₀ fixed before C, r, δ, n |
| 23.1 | double planes (C01); o ∉ good(ink) | singular at z = x = y = 0 for b = 0 | (c) holds |
| 23.2 | u = id, c = o | jets = infinitesimal neighbourhoods of the fibre | holds |
| 23.3, 23.4 | unit ink, r = id, F = {a} | μ = N, Δ = O(Na) ⊗ O(−Na) = O, δ = 1, deg Δ = 0 ≤ N; in general zeros of δ = r⁻¹(B ∖ U) ∖ {m} = C ∖ W, deg Δ = eκ − μ | holds |
| 24.1, 24.2 | m = 0; r = 0; n = 5, u = 2; n = 1 | c·π(α) = 0; gcd(0, n) = n; r′ ≡ u⁻¹r = 3r | holds; agrees with PartII §4.3(b) |
| 25.1 | p = 2, e = 1 | d = 3 ≥ 2; hypotheses of 18.1 from RankGapsOnThickCrosses §1.2 (X, D integral, dims 2 and 1, π projective) | holds; route matches OAI26lib Main.lean lines 92–119 |
| §F.2.8 | nodal cubic; Z = ∅; closed point of 𝔸¹ | coker((a,b) ↦ (a−b, a−b)) = ℤ/n; stalks ℤ/n and 0 at 1 | holds |
| §A1.17 | ℤ[X]/(X² − 7), p = 14, 2; p = 1 | 14 = X·2X − 2(X² − 7); mod 7, H + J = (X) ∌ 2; (V, V) henselian forces V = 0 | holds; matches A1.0.4 *henselian-approximate-solutions* with t = p, I = V |

**Supplier citations of the `*Needs:*` lines.**

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 17.2 | TwistedBundlesAndHermitianPencils §4.3 | yes (open head) | yes | pairs, π, maps of pairs, long exact sequence |
| 17.4 | EtaleCohomologyFoundations Layer EC.4 (§F.2.8, added) | added unit | yes | N01 |
| 17.4 | EtaleCohomologyFoundations §F.3 | yes | yes | affine vanishing over separably closed k |
| 17.5 | SchemeAndStackFoundations §4.13 | yes | yes | normalisation in own function field |
| 17.5 | EtaleCohomologyFoundations §F.0.4 | yes | yes | |
| 17.5 | TwistedBundlesAndHermitianPencils §4.4 | yes | yes | vanishing on curves is Conv. (ii) there, curve-zero §4.4 |
| 18.2 | TwistedBundlesAndHermitianPencils §4.3 | yes | yes | |
| 18.2 | TwistedBundlesAndHermitianPencils §4.4 | yes | yes | |
| 18.2 | EtaleCohomologyFoundations Layer EC.4 (§F.2.8, added) | added unit | yes | N01 |
| 19.2 | TwistedBundlesAndHermitianPencils §4.3 | yes | yes | |
| 19.2 | EtaleCohomologyFoundations §0.7 | yes | yes | |
| 19.2 | EtaleCohomologyFoundations §F.0.2 | yes | yes | |
| 19.2 | EtaleCohomologyFoundations §F.2.1 | yes | yes | |
| 19.2 | EtaleCohomologyFoundations §F.2.3 | yes | yes | cospecialisation |
| 19.2 | EtaleCohomologyFoundations §F.3 | yes | yes | finiteness, lisse direct images |
| 19.2 | EtaleDualityAndPerverseSheaves §4.1 | yes | yes | clause (d), smooth affine case |
| 19.2 | SchemeAndStackFoundations §2.2 | yes | yes | Leray for a morphism of sites |
| 19.2 | SchemeAndStackFoundations §2.11 | yes | yes | `finite_pushforward_exact`, integral base change |
| 19.2 | SchemeAndStackFoundations §4.13 | yes | no | R03: finiteness in a finite extension is §0.20 |
| 19.2 | RankGapsOnThickCrosses Conventions (iii) | yes (open head) | yes | (EB) |
| 20.1 | RankGapsOnThickCrosses §1.1 | yes | yes | |
| 20.1 | RankGapsOnThickCrosses §1.2 | yes | yes | split flags, panels |
| 20.2 | RankGapsOnThickCrosses §1.1 | yes | yes | |
| 20.2 | RankGapsOnThickCrosses §1.2 | yes | yes | |
| 20.2 | AlgebraicModuliForArithmeticGeometryPartII §0.1 | yes | yes | C03 |
| 20.5 | TwistedBundlesAndHermitianPencilsPartII §1.2 | yes (open head) | yes | clause (a) over every base |
| 20.5 | TwistedBundlesAndHermitianPencilsPartII §3.1 | yes | yes | (c), (e) |
| 20.5 | RankGapsOnThickCrosses §1.1 | yes | yes | |
| 20.5 | RankGapsOnThickCrosses §1.2 | yes | yes | |
| 21.1 | TwistedBundlesAndHermitianPencilsPartII §3.1 | yes | yes | gauges |
| 21.1 | SchemeAndStackFoundations Layer 5 (§5.14, added) | added unit | yes | N01, N02 |
| 21.2 | SchemeAndStackFoundations Layer 5 (§5.14, added) | added unit | yes | clauses (a), (c), (d), (e) |
| 21.3 | TwistedBundlesAndHermitianPencilsPartII §1.2 | yes | yes | |
| 21.3 | TwistedBundlesAndHermitianPencilsPartII §3.1 | yes | yes | |
| 21.3 | RankGapsOnThickCrosses §1.2 | yes | yes | |
| 21.3 | AlgebraicModuliForArithmeticGeometryPartII §0.1 | yes | yes | C03 |
| 21.4 | TwistedBundlesAndHermitianPencilsPartII §1.2 | yes | yes | |
| 21.4 | TwistedBundlesAndHermitianPencilsPartII §3.1 | yes | yes | |
| 21.4 | RankGapsOnThickCrosses §1.1 | yes | yes | marks over U_z |
| 21.4 | RankGapsOnThickCrosses §1.2 | yes | yes | d ≥ 2 is part of "over π in degree d" |
| 21.4 | AlgebraicModuliForArithmeticGeometryPartII §0.1 | yes | yes | |
| 22.1 | EtaleCohomologyFoundations §0.7 | yes | yes | excision, Mayer–Vietoris |
| 22.1 | PurityForFlatCohomology §0.2 | yes | yes | étale excision, with the comparison to étale supports for smooth group schemes |
| 22.2 | TwistedBundlesAndHermitianPencils §4.3 | yes | yes | |
| 22.2 | EtaleCohomologyFoundations §0.7 | yes | yes | |
| 22.2 | SchemeAndStackFoundations §2.11 | yes | yes | |
| 22.2 | RankGapsOnThickCrosses Conventions (iii) | yes | yes | |
| 22.3 | TwistedBundlesAndHermitianPencilsPartII §3.1 | yes | yes | |
| 22.4 | AdicEtaleGeometry §A1.0.4 | yes | yes | *henselian-approximate-solutions* |
| 22.4 | AdicEtaleGeometry Layer A1 (§A1.17, added) | added unit | yes | N01 |
| 22.4 | SchemeAndStackFoundations §0.12 | yes | yes | |
| 22.4 | SchemeAndStackFoundations §0.13 | yes | yes | |
| 22.4 | SchemeAndStackFoundations §0.14 | yes | yes | |
| 22.4 | SchemeAndStackFoundations Layer 5 (§5.14, added) | added unit | yes | |
| 22.4 | LefschetzPencilsAndVanishingCycles §2.5 | yes | yes | k algebraically closed, Λ prime to char k: this is where 22.4 uses k algebraically closed |
| 22.4 | AdicSpacesPartIII §R2.1 | yes | yes | *adic-local-flatness-criterion* |
| 22.4 | EtaleCohomologyFoundations §0.7 | yes | yes | |
| 22.4 | PurityForFlatCohomology §0.2 | yes | yes | |
| 22.4 | RankGapsOnThickCrosses Conventions (iii) | yes | yes | |
| 23.1 | TwistedBundlesAndHermitianPencilsPartII §1.2 | yes | yes | |
| 23.1 | TwistedBundlesAndHermitianPencilsPartII §3.1 | yes | yes | (d), (e)(i) |
| 23.1 | RankGapsOnThickCrosses §1.2 | yes | yes | |
| 23.2 | TwistedBundlesAndHermitianPencilsPartII §3.1 | yes | yes | (e)(iii) |
| 23.2 | RankGapsOnThickCrosses §1.2 | yes | yes | |
| 23.4 | RankGapsOnThickCrosses §1.2 | yes | yes | H = H_x ample |
| 23.4 | AlgebraicModuliForArithmeticGeometryPartII §0.1 | yes | yes | finite pullback law |
| 24.1 | RankGapsOnThickCrosses §§1.1, 1.2 | yes | yes | |
| 24.2 | TwistedBundlesAndHermitianPencils §§1.1, 4.3, 4.4 | yes | yes | |
| 25.1 | TwistedBundlesAndHermitianPencilsPartII §§1.1, 1.2, 2.2, 2.3, 3.1, 3.2, 4.3 | yes | yes | 2.2(d) with p ≥ 2 gives degree p^e + 1; 4.3(b) has the same digits, r and c |
| 25.1 | RankGapsOnThickCrosses §1.2 | yes | yes | |

**Supplier additions.** `additions/proper-excision.md`: the stalk argument was redone in both cases
(over Z two parallel isomorphisms; off Z the fibre is universally homeomorphic to a point); needs
line cites §§0.7, F.0.4, F.2.1, which exist on main; no record line; the two Stacks tags are in the
consumer README. `additions/dilatations-of-a-section.md`: (a)–(e) recomputed; the seven pinned
names exist (`totalSpace`, `totalSpaceHomEquiv`, `InvertibleSheaf`, `Ideal.affineBlowup`,
`Ideal.adjoinRootEquivAffineBlowup`, `Ideal.affineBlowupQuotEquivPolynomial`,
`RingTheory.Sequence.IsWeaklyRegular.associatedGradedEquiv`); not stated in
SchemeAndStackFoundations (no occurrence of "dilatation" on main), nor at the pin (N03).
`additions/uniform-approximation-over-a-base.md`: (a) and (b) recomputed against A1.0.4. Ownership
search over main and the open pull requests: no other statement of proper excision for étale
cohomology, of this dilatation, or of the uniform approximation.

**Mechanical checks.** Dependency check: `depcheck: 86 roadmaps, 349 edges, 0 problem(s)` (no
UPWARD, no CYCLE). Section check: `sections: citations of roadmaps not on main read against the head
of the open pull request that adds each: TwistedBundlesAndHermitianPencils …;
RankGapsOnThickCrosses …; TwistedBundlesAndHermitianPencilsPartII …` and `sections: 0 finding(s)`.

**Policy.** The pull request changes only the package folder (README, Suggested.lean, the three
units, additions.json, metadata, sources.toml, reports). No pull-request number, process narrative
or machine path in the README or the Lean file; every target has a Locator line; no `lemma`.

**Sources.** OAI26TCD: Proposition 8.3 (p. 41), Lemma 8.5 (p. 44), Lemmas 9.1 (p. 45) and 9.2
(p. 47), §9.4 (p. 47), Definition 10.1 (p. 48), Definition 10.2 and Lemma 10.3 (p. 49), Remark 10.4,
Lemma 10.5 and Definition 10.6 (p. 50), Propositions 10.7–10.8 (p. 51), sections 8, 9, 10 starting
on pp. 40, 45, 48: all found (OAI26TCD lines 2078, 2220, 2292, 2362, 2387, 2440, 2445, 2452, 2496,
2507, 2537, 2543, 2583, 334–336). MRR20: Definition 2.1 (p. 3), Lemma 2.5 (p. 4), Propositions 2.6
(p. 5), 2.9 (p. 6), 2.16 (p. 11) found (MRR20 lines 148, 198, 230, 289, 490). StacksEtale: Lemmas
0EW5 and 0EW3 found (lines 10979, 11016). Elkik §0.2 on printed p. 555 (line 90). OAI26lib,
SurfaceDeformation/Main.lean: the instance `deformation` and its steps agree with the route of 25.1.

Filed text: 15 sections compared (Scope, statuses, Owned elsewhere, Conventions, §§17–26, the relation paragraph); departures: none (R01 is a filed citation following its text to its present id; R02 is a filed sentence about another roadmap that its head does not bear out, raised on the facts).

Source independence: 21 passages compared with 5 sources, none shared; largest share OAI26lib, all 30 of the README's Locator lines against 5 for all other sources; contents compared with OAI26lib: the worker holds one file of it (SurfaceDeformation/Main.lean), whose import order the route of 25.1 does not follow line by line; the folder's arrangement could not be read; the README's order 17 → 25 is forced by its `*Needs:*` lines (18 needs 17, 19 needs 17, 21 needs 20, 22 needs 21, 23 needs 19–22, 25 needs 18, 23, 24).

Research link: 25.1 is the geometric deformation statement behind the exclusion statement from which TwistedBundlesAndHermitianPencils deduces the Tate conjecture for divisors over finite fields (OpenAI, 2026, preprint and formal library); rests on the README's Summary and OAI26lib Main.lean.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the published-mathematics, personal-mathematics and importance tests for the OpenAI collection, which carries every headline here (OAI26lib; OAI26TCD, a preprint, not refereed). Field: arithmetic geometry, mathematics. The cited authors (OpenAI) do not match the pull request's author.

## Not verifiable

- The OAI26lib locators other than SurfaceDeformation/Main.lean (file and declaration names in the
  Locator lines of 17.1–24.2): the worker's copy of that source is the single file Main.lean.
- The statuses "proved in the collection's Lean development" for 18.1, 19.1, 21.2, 21.4, 22.2,
  22.4, 23.2, 23.3: their files were not available; carried as filed.
- The numbering of MRR20 in the published version (the README says it cites arXiv v4).
- Whether `Suggested.lean` elaborates: no Lean command was run in this pass (it has two imports and
  an empty namespace).

## Questions for the author

- In 22.3 the filed text has "x a function on X" and the README "x a section of L"; 22.4 trivialises
  L on charts, so nothing changes. Is the section form intended as the definition? (No change asked.)

## Source issues

- none

## For the human reviewers

- Licence: OAI26TCD and OAI26lib are recorded with licence class `author-page`
  (`packages/TwistedBundlesAndHermitianPencilsPartIII/sources.toml`); the filed text says the
  repository is Apache-2.0 with the copyright placeholder unfilled.
- Not tested: the source with the largest share of locators, OAI26lib, is held as one file
  (Main.lean); wording and arrangement were compared with that file only.
- Status: the instance `deformation` (OAI26lib line 92) proves 25.1 from six class hypotheses
  (integral base change, homotopy, transport, spectral, Hermitian, Bertini); "proved in the
  collection's Lean development" is carried as filed.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "3fc6a2fe74a4fd34794d867a7bea470c63e757f9", "job": "RT-TwistedBundlesAndHermitianPencilsPartIII~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
