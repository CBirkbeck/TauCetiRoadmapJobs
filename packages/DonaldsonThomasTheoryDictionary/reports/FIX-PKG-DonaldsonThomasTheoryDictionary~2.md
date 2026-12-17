# FIX-PKG-DonaldsonThomasTheoryDictionary~2

Review settled: `REV-PKG-DonaldsonThomasTheoryDictionary` (three findings, three small corrections,
two format notes). Files changed: `packages/DonaldsonThomasTheoryDictionary/README.md` and the
addition unit `packages/DonaldsonThomasTheoryDictionary/additions/betti-descent-smooth-surjections.md`
(one locator; see F02). `Suggested.lean`, `metadata.toml`, `sources.toml`, `additions.json` and
`design/plan.json` are unchanged.

## F01 (P2) — applied

Conventions "Euler characteristics": "χ(Y) of a finite-type K-scheme … of EtaleCohomologyFoundations
F.2.5" → "of a separated finite-type K-scheme … rational compactly supported étale cohomology of
F.4.5 (finite-dimensional, finitely many nonzero), the rationalisation of the adic theory of
F.4.2–F.4.3, built from F.2.5's lower shriek on torsion coefficients". Needs line of 0.1 and the
contract line changed the same way; F.3 dropped.

Evidence (`TauCetiRoadmap/EtaleCohomologyFoundations/README.md` on main). F.2.5 (lines 983–990)
defines `RΓc(X,K)=RΓ(Spec k,Ra!K)` "on its torsion domain", and F.3 is finiteness for torsion
sheaves. F.4.2 (lines 1474–1477) builds the adic lower shriek and `RΓc(X,K_Zℓ) ≅ Rlim RΓc(X,K_n)`.
F.4.3 (lines 1527–1528) gives the adic compact-support comparison "on F.2's separated finite-type
domain". F.4.5 (lines 1653–1654) proves, on separated finite-type X over a separably closed field
with ℓ invertible, `RΓ_c(X,K_Qℓ) ≅ RΓ_c(X,K_Zℓ) ⊗ ℚ_ℓ`, finite-dimensional `H^i_c` and bounded
amplitude. "Separated" is added because that is F.2.5's and F.4.5's domain. Every χ of a
scheme in the README is of a separated one: ℙ¹, 𝔸¹, 𝔾_m (0.1 Checks), the Y of χ^na (0.1 already
says separated), the groups Ker φ_* and homogeneous spaces Iso(φ_*x)/φ_*Iso(x) (quasi-projective),
quasi-projective U (6.1). The other χ's are topological Euler characteristics of Milnor fibres or Euler
forms. The Check values do not change (table below).

## F02 (P2) — applied

4.5 "Atlases": "(S^an × EG^an)/G^an" now names EG^an → BG^an as the universal bundle of the
topological group G^an (CharacteristicClasses C1.1b), with a short route through Orbifolds §§4.3
and 4.9. Needs line: §8.8 → C1.1b, Orbifolds §§4.3, 4.9. Dependencies and contracts follow. New
Check: the discrete `K(ℂ^×,1)` is not `B𝔾_m^top`.

Evidence. `TauCetiRoadmap/AlgebraicTopology/README.md` §8.8 (lines 3444–3460) owns "the single
generic bar/nerve construction for every discrete group π" and its K(G,1) property.
`TauCetiRoadmap/CharacteristicClasses/README.md` C1.1b (lines 326–459) builds, "for every Hausdorff
topological group G", the join `EG → B_join(G)` with principal charts over `V_i = U_i/G`, a native
partition of unity on BG subordinate to the `V_i`, and vanishing homotopy groups of EG. Its Check
computes `B_join(S¹) = ℂP^∞` (lines 454–455). §8.8 was cited only by 4.5; the contract listed it for
7.1 and 11.3 too, but their needs lines cite only AlgebraicTopology Layer 6, which stays.

Why the route sentence. C1.1b gives EG, not the identification of the realised nerve `(G^n × S)^an`
with the Borel construction. The pullback of C1.1b's charts along `(S^an × EG^an)/G^an → BG^an` gives
the section `[x, e] ↦ (x·g_i(e)⁻¹, e·g_i(e)⁻¹)` of `S^an × EG^an → (S^an × EG^an)/G^an`. This is
well defined because `g_i(eg) = g_i(e)g` (C1.1b). Its Čech nerve is `(G^n × S)^an × EG^an`. Orbifolds
§4.3 (main, lines 823–825) gives realisation descent for a Čech nerve from local sections and a
subordinate partition of unity. Orbifolds §4.9 (its lemma on proper simplicial spaces) gives the
fat-realisation invariance. That is the route the added EtaleHomotopyTypes §5.4 already uses.
Orbifolds is on main.

Related locator: the added §5.4 cited "Orbifolds §4.3, item 3". Orbifolds numbers its blocks so that
"item n of block Ok … is §k.n" (main, line 61). So "§4.3, item 3" indexes twice and points at no
item inside §4.3. It now reads "Orbifolds §4.3", in both places. The worker's addition check still
reports 0 problems.

## F03 (P2) — disputed

No change: the locator that the finding calls absent is in the supplier's README.

The finding's premise is that SchemeAndStackFoundations never cites Fulton at §4.1. That is false. On main, `TauCetiRoadmap/SchemeAndStackFoundations/README.md` §5.5 (normal cones)
writes "(Fulton, §4.1 and Theorems 6.2–6.3)" at line 9135, about the normal sheaf of the zero section
of a cone. Its Checks write "the cone of a regular codimension-one `K`-point is the affine line over
`K` (Fulton, §4.1)" at line 9262. Both refer to the supplier's reference entry "Fulton 1998:
W. Fulton, *Intersection Theory*, 2nd ed." (line 10527). The README uses "Fulton, §…" and
"Fulton 1998, §…" for that entry interchangeably: lines 9135 and 9138 are in the same paragraph.

So the unit's "(Fulton 1998, §4.1)" uses a locator that the supplier's README already gives, as the
rule for additions requires. It cites it for the notion that the supplier's own §4.1 citations are
about: cones and their normal cones. The unit's §5.14 is appended to the same Layer 5, right after
§5.5's group, and that is the subject of Fulton's Chapter 4. A grep for "Fulton 1998, §4.1" finds
nothing, because the supplier writes it "Fulton, §4.1". The parenthesis is not needed for the
derivation, but deleting a correct citation is not a repair.

## Small corrections and format notes (applied, not disputed)

- C01 (6.1 Check on χ^na): "so these classes lie in S̲F̲(Spec K) and not in SF(Spec K)" → "so
  [𝔾_m × B𝔾_m] is a generator of S̲F̲(Spec K) and not of SF(Spec K), and the relation is not a
  relation among generators of SF(Spec K)". [pt] is representable over Spec K.
- C02 (μ₂-torsors): Conventions "Square roots", 2.4 "Orientations" and its needs line, 3.1
  "Principal ℤ/2-bundles" and its needs line, and the SchemeAndStackFoundations contract now cite
  §1.15 for the torsor. §2.11 is kept where the class of the torsor is described by a line bundle
  with a trivialised square (Conventions, 2.4), and its contract line reads "the Kummer sequence and
  the classes of μ_n-torsors". This was checked: §1.15 (main, line 3463) defines `IsTorsor` for a
  flat, locally finitely presented group space, which μ₂ is over any base. §2.11 (line 5230) has
  `H¹_fppf(X, μ_n)` as pairs (Stacks 040Q).
- C03 (4.3 Checks): "Hilb^d(𝔸³)" → "the open subscheme of the Hilbert scheme Hilb^d(ℙ³) of
  §4.14 of length-d subschemes contained in 𝔸³ (§4.14 is stated for projective schemes)". The same
  pattern appeared in the preceding Check, "Hilb^d(𝔸¹) = 𝔸^d", which now adds "the open subscheme
  of Hilb^d(ℙ¹) = ℙ^d of length-d subschemes missing ∞". The other §4.14 citations were checked.
  5.1 and 6.2 are on projective schemes, and 11.2 on a projective surface. 11.1 states no Hilbert or
  Quot scheme of its quasi-projective Y, so it is left as it is.
- N01 (5.1 Check): "larger than τ(O_C ⊕ O_p)" → "larger than τ of the quotient O_C". Both have
  degree 1.
- N02 (EtaleHomotopyTypes contract): "§5.3a Betti descent for smooth surjections of smooth
  quasi-projective varieties" removed. No section of the README uses it, and the added §5.4 names it
  as its special case.

The review's "Questions for the author" (11.3 and T3; JOY21 Definition 4.1) and its section for the
human reviewers list no finding, so nothing was changed for them.

## Adversarial pass (changed and added statements)

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| χ via rational H^i_c (Conventions) | Y = ∅; pt; Spec K[x]/(x²); ℙ¹; 𝔸¹; 𝔾_m | 0; 1; 1 (same étale site as pt); H⁰_c = H²_c = ℚ_ℓ, χ = 2; only H²_c, χ = 1; H¹_c and H²_c of dimension 1, χ = 0 (as the 𝔾_m Check of F.4.5); additivity 1 = 1 + 0 | true; torsion F.2.5 alone gives `H⁰_c(𝔸¹, Λ) = 0` but no ℚ_ℓ dimensions | citation and "separated" |
| χ domain | affine line with doubled origin | not separated, so outside F.2.5/F.4.5. No χ in the README is taken of a non-separated scheme (list in F01) | true | "separated" added |
| Borel identification (4.5) | G trivial; G = 𝔾_m, S = pt; G = μ₂ | nerve constant S, EG contractible, (S × EG)/G ≃ S; B_join(ℂ^×) ≃ B_join(S¹) = ℂP^∞, H* = ℚ[t]; EG = S^∞, BG = ℝP^∞, H*(−; ℚ) = ℚ in degree 0, the rational cohomology of Bμ₂ | true | route and citations |
| local section of S × EG → (S × EG)/G | (x, e) replaced by (xg, eg) | g_i(eg) = g_i(e)g, so (xg·g⁻¹g_i(e)⁻¹, eg·g⁻¹g_i(e)⁻¹) = (x·g_i(e)⁻¹, e·g_i(e)⁻¹) | well defined | none |
| new Check: discrete model | K(ℂ^×_disc, 1) against ℂP^∞ | H¹(K(ℂ^×,1); ℚ) = Hom(ℂ^×, ℚ) ⊇ Hom(ℝ, ℚ) ≠ 0 (ℂ^× = S¹ × ℝ_(>0), ℝ_(>0) ≅ ℝ a nonzero ℚ-vector space); H¹(ℂP^∞; ℚ) = 0 | the Check tells the two models apart | Check added |
| H^*(BGL_n) Check | n = 1; n = 2 | ℚ[x₁] = ℚ[t]; ℚ[x₁, x₂]^(S₂) = ℚ[e₁, e₂], degrees 2 and 4 = H*(BU(2); ℚ) (C5.2) | true | none |
| C01 χ^na Check | [pt]; [𝔾_m × B𝔾_m] | pt → Spec K representable, in SF; 𝔾_m × B𝔾_m → Spec K not representable; χ^na = 1 and 0 | true | wording |
| C02 μ₂-torsor | two square roots M, M′ of L | Isom of square roots is a μ₂-torsor (μ₂ flat, finitely presented, as §1.15 requires); its class is (M′ ⊗ M⁻¹, trivialisation of its square), §2.11 | true | citation |
| C03 Hilb^d(𝔸¹) | d = 1, 2 | Hilb¹(ℙ¹) = ℙ¹ ⊇ 𝔸¹; Hilb²(ℙ¹) = Sym²ℙ¹ = ℙ², minus the line of subschemes through ∞ = 𝔸²; agrees with NHilb_(1,d) = 𝔸^d | true | wording |
| C03 Hilb^d(𝔸³) | d = 1 | NHilb_(3,1) = 𝔸³ and all 1 × 1 matrices commute, so the commuting locus is 𝔸³ = Hilb¹(𝔸³) ⊆ ℙ³ open | true | wording |
| openness of "contained in 𝔸^n" | universal family Z → Hilb^d(ℙ^n) | Z finite over Hilb, so the image of Z ∩ (H_∞ × Hilb) is closed; its complement is the open locus | true | none |
| N01 Check | O_C ⊕ O_p on an integral curve | τ(O_p) = 1 (degree 0) > τ(O_C) (degree 1) | true | wording |

## Supplier citations changed or added

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, 0.1 | EtaleCohomologyFoundations F.2.5 | yes | yes | lower shriek on torsion coefficients |
| Conventions, 0.1 | EtaleCohomologyFoundations F.4.2, F.4.3 | yes | yes | adic RΓc and its comparison on separated finite-type schemes |
| Conventions, 0.1 | EtaleCohomologyFoundations F.4.5 | yes | yes | rational RΓc, finite-dimensional H^i_c, bounded amplitude |
| 4.5 | CharacteristicClasses C1.1b | yes | yes | EG → B_join(G) for Hausdorff G; charts, partition of unity, vanishing homotopy groups |
| 4.5 | Orbifolds §4.3 | yes | yes | realisation descent for a Čech nerve from local sections and a partition of unity |
| 4.5 | Orbifolds §4.9 | yes | yes | realisation preserves levelwise weak equivalences of proper simplicial spaces |
| Conventions, 2.4, 3.1 | SchemeAndStackFoundations §1.15 | yes | yes | `IsTorsor` |
| Conventions, 2.4 | SchemeAndStackFoundations §2.11 | yes | yes | `H¹_fppf(X, μ_n)` as line bundles with a trivialised power |
| 4.3 | SchemeAndStackFoundations §4.14 | yes | yes, for ℙ¹ and ℙ³ | projective case only, as now stated |

All of these ids are also present at the heads of every open pull request that changes the cited
roadmap. For CharacteristicClasses those are the roadmap pull requests numbered 2772, 5314 and 5417;
for Orbifolds 4352 and 5417; for EtaleCohomologyFoundations 3027 and 5417; for
SchemeAndStackFoundations 2450, 4629, 4787, 5417 and 6636. The check read the section headings at
each head.

## Suggested.lean

Unchanged: no finding touches its two declarations. `#check @…` for both, in one scratch file:
`sSections : (K : Type u_1) → {A : Type u_2} → [Field K] → [CommRing A] → [Algebra K A] → (I : Ideal
A) → Submodule K (A ⧸ I ^ 2)`; `sSections_map_eq_span_idempotents` keeps `[IsAlgClosed K]`,
`[CharZero K]` and `[Algebra.FiniteType K A]`. This agrees with README §2.1, and no binder is lost.

## Checks run

- `lake env lean packages/DonaldsonThomasTheoryDictionary/Suggested.lean` (from the content
  checkout): one warning, `declaration uses 'sorry'` at line 66, and no error.
- Dependency check (`gate --depcheck … --movable --content …`):

  ```
  depcheck: 37 roadmaps, 143 edges, 0 problem(s)
  ```

  No UPWARD or CYCLE line. The unedited README gives the same line. Orbifolds and CharacteristicClasses
  are on main.
- Scratch package gate (README, `Suggested.lean`, `metadata.toml` in a scratch repository):
  `set_option=0 … depcheck=0 gaps=0 metadata=0 stray-files=0 … source-material=0 OK`.
- Worker addition check (`additions.package_problems` against main): 0 problems for the five units,
  including the edited §5.4.
- `roadmaps resolve` on the README: one lead, "SchemeAndStackFoundations §5.14", which is this
  package's own addition (`additions/segre-class-of-cone.md`). No Lean name was unresolved.

## Notes for the maintainer

- No name that another roadmap cites changed. No layer or section id changed.
- The edited addition unit (EtaleHomotopyTypes §5.4) changes only its Orbifolds locator, in two
  places. Its id, placement and statement are as before.
- `sources.toml` does not record Fulton 1998. The only citation of it is in the SchemeAndStackFoundations
  unit, and that roadmap's References already carry the entry. This README cites no Fulton locator.
