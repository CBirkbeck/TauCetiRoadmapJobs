<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/27355#issuecomment-7504242201 -->
Red team round 1 pass a (claude) of b767668

Verdict: needs_changes

**Source independence:** 16 passages compared with 9 sources, none shared beyond statements the mathematics forces; largest share KK05, 17 of 114 source citations; contents compared with KK05 (its five sections against Layers 0–7): independent, only §4.3 and §§5.1–5.2 draw on its §§4–5.

**Research link:** Layers 5 and 7 state the theorems of Knaf–Kuhlmann 2005, Cutkosky 2022, Novacoski–Spivakovsky 2014 and Temkin 2024, which reduce or settle cases of local uniformization in positive and mixed characteristic, open in general (T24 Conjecture 2.1.10); rests on the README's sources, read at their locators.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P1) The routes of §§3.2, 3.3, 6.2 and 7.3 rest on three facts about blow-ups that are cited to the Stacks project and are provided by no layer, no supplier section and no pinned declaration.

   An implementer of `isUniformizable_of_charZero` or `isUniformizable_of_height_one` reaches a step
   that nobody has planned. The three facts are: (i) the blow-up of an integral scheme along a nonzero
   ideal sheaf is integral (Tag 02ND; used in the first paragraph of §3.3, line 593, and in the route of
   §6.2, line 998); (ii) such a blow-up, for an ideal of finite type, is a modification (used in
   (c) ⇒ (d) of §3.2, line 573, and in §7.3, line 1154, "a blow-up of an integral member is an integral
   modification, so again in `𝒮`"); (iii) on a Noetherian scheme the composite of a blow-up and a blow-up
   of the result is a blow-up of the base, along a centre with underlying set `Z₁ ∪ f₁(Z₂)` (Tag 080B
   with its part (1); used in the route of §3.3, lines 612–615, in §6.2, lines 1001 and 1006, and in
   §7.3, line 1159). In the README they appear only inside routes and inside the definitional paragraph
   of §3.3, never after "Prove", and the *Needs:* lines of §§3.3, 6.2 and 7.3 name no owner for them.
   I looked for an owner. The pinned Tau Ceti blow-up files (`AlgebraicGeometry/Blowup/`: charts, base
   change, the universal property, properness in `isProper_blowupToBase`, the isomorphism away from the
   centre in the affine case, the extension from an open in `Extension.lean`) contain no integrality
   statement, no `IsModification` instance for a blow-up and no composition statement; the modification
   files do not mention blow-ups. SchemeAndStackFoundations §4.11 cites Tag 080B once, as an ingredient
   of its `modification_domination`, and states none of the three as a target; a search of all roadmap
   READMEs for the tags 02ND and 080B finds no other statement of them. The smallest repair is one
   further "Prove" item in §3.3, in the roadmap's own words, with the three assertions and their
   hypotheses (integral `X`, nonzero ideal sheaf of finite type; Noetherian `X` for the composite, with
   the description of the centre as a set, which the logarithmic routes of §§3.3 and 6.2 use), the tags
   as locators, and a *Needs:* entry naming Tau Ceti's universal property of the blow-up
   (`AlgebraicGeometry/Blowup/UniversalProperty.lean`) and `isProper_blowupToBase`; §§3.2, 6.2 and 7.3
   then cite §3.3 for them. Tested on the instance that shows the need: for `X = A²`, the blow-up of the
   origin followed by the blow-up of a point of the exceptional curve must be exhibited as one
   `IdealSheafData.blowup` of `A²` for `IsUniformizable` (which quantifies over single blow-ups of `X`)
   to be reached from a tower; with the new item this is its statement (iii).

One finding (R01, an unowned prerequisite of three proof routes), three small corrections and one
format note. No stated result was found false; every Lean statement read as true as typed and at the
README's generality.

## C01 — The docstring of `isUniformizable_of_charZero` gives T24 Remark 2.1.11 (iii) for quasi-excellent schemes, but that item is about varieties.

Item (iii) of the remark records Zariski's theorem for varieties of characteristic zero; the
statement for quasi-excellent schemes of characteristic zero is item (iv) (T24 lines 213–225). The
README (§6.2, line 994) cites (iii)–(iv); the docstring in `Suggested.lean` (line 237) should say the
same.

## C02 — The extension of a blow-up from an affine open, cited in §3.2 to Tag 080M, is a pinned Tau Ceti theorem.

In (b) ⇒ (c) of §3.2 (line 572) the blow-up of `Spec A` centred off `D(c)` is extended to `X` by Tag
080M. The pinned Tau Ceti proves this for locally Noetherian schemes:
`AlgebraicGeometry.Scheme.IdealSheafData.exists_blowup_extension`
(`AlgebraicGeometry/Blowup/Extension.lean`), with exactly the conclusions the route uses (the extended
ideal restricts to the given one, its support is disjoint from the chosen open, the extension is
proper and the square is cartesian). Name it in the *Needs:* line of §3.2 and in the Tau Ceti
contracts; the tag can stay as the locator.

## C03 — §5.6 says the residue assertion of KK09 Theorem 1.6 fails; the Check is right, and the opening sentence should say which version of the theorem is meant.

I confirmed the counterexample against the text read (arXiv v1, KK09 lines 231–233, with the
definition at lines 66–73): `K = 𝔽_p(t)` trivially valued, `F = K(x)`, the place at `xᵖ − t`; `A¹_K`
is smooth at the centre and the residue field `K(t^{1/p})` is inseparable over `K`. The README cites
the numbering of v1 in its References; since the statement is contradicted, §5.6 would do well to say
"(arXiv v1)" at the Check too, so that a reader holding the journal version knows what was compared.

## N01 — A statable result of the same weight as the Knaf–Kuhlmann headline is not in `Suggested.lean`.

§5.3's first assertion (C22 Theorem 1.1: every valuation without transcendence defect of a function
field over any field dominates a regular algebraic local ring, with no separability hypothesis) is
statable with the carriers the file already uses (`Subalgebra k F`, `Algebra.EssFiniteType`,
`IsFractionRing`, `Dominates`, `IsRegularLocalRing`). The README does not list it among its headline
theorems, so nothing is missing by its own account; the author may wish to add it, or not.

## The pass

Values computed for each statement. "L" marks a declaration of `Suggested.lean`.

| Statement | Instances tried | Values on each side | Result |
|---|---|---|---|
| L `rationalRank_add_trdeg_le_ringKrullDim` (§0.3) | order valuation of `k[x,y]_(x,y)`; weights `(1,√2)`; transcendental arc; `R = K`; non-Noetherian `R = V` with values `(1,√2)` | `1+1 ≤ 2`; `2+0 ≤ 2`; `1+0 ≤ 2`; `0+0 ≤ 0`; `2+0 > 1` (excluded by `IsNoetherianRing`) | true; both sides in `WithBot ℕ∞`, binders `IsLocalHom`, `IsScalarTower` present |
| L `free_and_fg_of_rationalRank_add_trdeg_eq` | weights `(1,√2)`; order valuation; arc valuation | `ℤ+ℤ√2 ≅ ℤ²` free, `κ_V = k`; `ℤ`, `κ_V = k(y/x)` f.g.; hypothesis fails (`1 ≠ 2`) | true |
| §0.3 third clause | order valuation composed with `(y/x)`-adic; weights `(1,√2)` | `h = 2`, `2+0 = 2`, `v(x) = (1,0)`, `v(y) = (1,1)`, `ℤ²` lex; `h = 1`, `1+0 ≠ 2`, clause silent | true |
| §0.2 | `ℤ+ℤ√2`; `ℤ²` lex; trivial group | `1 ≤ 2`; `2 ≤ 2`, `2 = 1+1`; `0 ≤ 0` | true |
| §0.4 | `k[x,y]_(x)`; `k[x,y]_(x,y)` | `1+1 = 2`; `2+0 = 2` | true |
| L `existsUnique_monomialValuation` (§1.2) | `d = 0`; `α = 0`; `α = (1,0)` on `x − xy`, `1 − y`, `x + y`; `α = (1,0,0)` against `w` monomial in `(x, y−z, z)` with weights `(1,1,0)`; `α = (1,1/2)` on `p − y²` in `ℤ_(p)[y]_(p,y)` | trivial valuation, value `0` on a unit; trivial; `1`, `0`, `0`; `v(y−z) = 0 ≤ 1 = w(y−z)`, so minimality holds; `1` | true; uniqueness follows from minimality alone; `s.Nonempty` guards `inf'` |
| §1.1 | `y = (1+x)y − xy`; `x² = x·x` | lowest part `Y` twice; non-admissible, would give degree `1` | true |
| §1.3 | `k[x,y]_(x,y) ⊊ k[x,y/x]_(x,y/x)`; unequal dimension | `ℓ(mS) = 1 < 2`; `m_S ∩ R = (x) ≠ m` | true, matches HS06 8.8.1, 8.8.2 |
| L `Dominates`, §0.1 | trivial `V` on a non-field; lex valuation | centre `0 ≠ m`; `p = (x)`, `V̄` the `y`-adic valuation | definition determines the object |
| L `IsLocalBlowup`, §2.1 | order valuation, `u₀ = x` and `u₀ = y`; cusp; prime other than the centre | both `k[x,y/x]_(x)`; `k[t]_(t)`; `(x, y/x − 1)` contains a unit of `V` | true |
| §2.2 | weights `(1,√2)`; order valuation; centre `(x²,y²)` | `dim 2`, `v(y/x) = √2−1 > 0`; `dim 1`; `k[x,y,w]/(x²w − y²)` at `(x,y)`: dimension one, `y/x` integral and absent, not regular | true |
| §2.3 | quadric cone, `p = (x,z)` | `R_p` a discrete valuation ring, `R/p = k[y]_(y)`, `R` not regular | true, matches NS14 2.19 |
| §2.4 | `T = k[x,y/x²]_(x,y/x²)` | chain of length two | true |
| §2.5, §5.4 | order valuation; weights `(1,√2)`; arc; trivial `v` | `1+1 = 2`; `2+0 = 2`; `1+0 < 2`; `R = F`, `0 = 0` | true |
| L `HasLocalUniformization`, §3.1 | trivial `V` on a field; `x, y` with `(1,√2)`; `x + y` with order valuation | `S = K` regular; `y = x·(y/x)`; `x(1 + y/x)` | true |
| L `IsCentre`, L `hasLocalUniformization_tfae` (§3.2) | zero ideal; unit ideal; doubled origin; cusp; a modification with an embedded point | empty blow-up (excluded by `I ≠ ⊥`); identity; two centres, each regular; ideal `(t²,t³)`; regular stalk forces a domain with fraction field `K` | true; `⊥` is the zero ideal sheaf at the pin |
| L `IsUniformizable`, §3.3 | `I = ⊤`; centre `Z = X` on `A¹_ℚ`; `(x²,y²)` on `A²` | gives (c); empty blow-up receives no `X`-morphism from a nonempty one; non-regular centre, must be dominated | true; trivial valuation is uniformizable (generic stalk a field) |
| §3.4 | `k(x)`, `Z = {x + x²}`; `𝔽_p(t)`, `xᵖ − t`; `R = V_E` | `x(1+x)`; smooth, residue inseparable; `O_{X,x} = V_E` | true |
| §3.5 | `ℚ(t)(√(1+t))`; `ℚ(t)(√t)` | simple root mod `t`, étale; `e = 2` | true, matches KK05 5.1, KK09 3.7 |
| §4.1 | `(1,√2)`, `M₁ = z₂`, `M₂ = z₁²`; equal values | `M₁ = z₁′z₂′²`, `M₂ = z₁′²z₂′²`; no divisibility | true |
| §4.2 | `√2 − 1` in `ℤ+ℤ√2`; `(1,−5)` in `ℤ²` lex | `(0,1)` in basis `(1, √2−1)`; `(1,0)`, determinant `1` | true |
| §4.3, §4.4 | `x³/(x+x²)`; trivial valuation of `k(x)`; arc valuation as `V ∩ K` over `dim R = 2`; `y² − x³` with `(1,√2)` | `x²(1+x)⁻¹`; `dim 0 = ρ`; uniformizer `π ∉ m_i²` since `v(π) = 1`, one parameter occurs; `y²(1 − x³/y²)`, `3 − 2√2 > 0` | true |
| L `exists_smooth_model_of_abhyankar` (§5.1) | `(1,√2)` on `k(x,y)`; trivial `V = F` with `F/k` separably generated; `𝔽_p(t)`, `xᵖ − t` | `A²` at the origin, `n = 2`; `S = F`, `n = 0`; excluded by the separability instance | true, matches KK05 1.1 |
| §5.2 | Gauss valuation over `ℤ_(p)`; `v(x) = 1/2` | `0 + 1 = 1`; `Γ_V/Γ_ℚ ≅ ℤ/2`, excluded | true, matches KK05 1.2 |
| §5.3 | lex valuation on `k[x,y]_(x,y)`; order valuation | `x_{1,1} = y`, `x_{2,1} = x`, centres `m` and `(x)`; `k[x,y/x]_(x)` | true, matches C22 1.1–1.3 |
| §5.5 | basic open set with `aᵢ` units, `aᵢ ∉ V₀`, `bⱼ ∈ m` | Rees valuation at a closed point: `bⱼ ∈ q`, `aᵢ^{±1} ∈ A`, `aᵢ⁻¹ ∈ q`; `1 + (d−1) = d` | true |
| §5.6 | `𝔽_p(t)`, `xᵖ − t`; `ℚ(√x)` | `T = {x}`, residue inseparable; `T = {√x}` | true; see C03 |
| L `exists_smooth_model_of_charZero` (§6.1) | cusp over `ℚ` | `A¹` with parameter `y/x` | true, matches K00 15.1 |
| L `IsQuasiExcellentRing`, `IsQuasiExcellentScheme` | compared with SchemeAndStackFoundations §0.21 and `IsGRing` at the pin | `IsGRing` contains Noetherian; J-2 over all finite type algebras in the same universe | same notion |
| L `isUniformizable_of_charZero` (§6.2) | `A²_ℚ` with three lines; unit ideal blown up along the cusp | `E` alone at the centre; `f⁻¹(D ∪ W)` a cusp | true given R01's item |
| L `hasLocalUniformization_of_dim_le_three` (§6.4) | quadric cone; doubled zero section over `ℤ` | vertex blow-up regular; dimension three, not separated, excluded by `hsep` | true, matches §§PA.0.11–PA.0.12 |
| L `hasLocalUniformization_of_height_one` (§7.1) | trivial `V`; `p = m` in the decomposition; `s = ∅` in `hloc` | `A` a field, `S = K`; `R_p = R`; gives `R_q` | true, matches NS14 1.1 |
| §7.2 | `A²`, `Y = V(y)`; quadric cone with centres `V(z,y)`, `(x,z)`, `V(z)` | `a = 1`; `k[y,z′]` regular, strict transform `V(z′)`; charts `k[x,w]`, `k[u,y]`, strict transform empty; identity | true, matches T24 2.2.2–2.2.6 |
| L `isUniformizable_of_height_one` (§7.3) | residual valuation trivial on `k(Y)`; class of quasi-excellent `ℚ`-schemes | height `0` is uniformizable without hypothesis; hypothesis and conclusion hold | true, matches T24 2.3.1 |

Elaborated signatures: I compared the elaborated type of each of the 17 declarations with its README
statement. No declaration has lost a binder, and nothing changed. Dependency check (run on the
package README against the merge order):

    depcheck: 45 roadmaps, 197 edges, 0 problem(s)

Headline theorems (README Summary, items 1–4, with §§3.2, 6.2, 6.4): all are stated; the logarithmic
forms are named in the module docstring as not statable, and neither pinned library has strict normal
crossings divisors on schemes. Padding: none found; the seven definitions are each used by a stated
theorem and have real bodies.

## Verified sound

- Declarations read: 17 of 17 (10 theorems, 7 definitions). Imports: `import Mathlib` and five
  `TauCeti.*` modules, all used and present at the pin. No `set_option`, no `lemma`, no sorry'd data.
- Targets read: all 34 numbered sections of the README, with their 81 Check bullets; each Check was
  recomputed or read against its section, none found false, none vacuous.
- Locators verified against the texts: 59. KK05 (10: Theorems 1.1, 1.2, 4.1, 5.3, Corollaries 1.3,
  5.2, Lemmas 4.2, 5.1, §1, §4); T24 (11: §1.3, Lemma 2.1.3, §2.1.4, Definitions 2.1.6, 2.1.9, Remark
  2.1.11, Lemmas 2.2.2, 2.2.4, 2.2.6, §2.2.5, Theorem 2.3.1); HS06 (10: Corollary 5.5.9, Propositions
  6.6.4, 6.6.6, Theorem 6.6.7 with its printed page 133, Lemma 6.6.8, Theorems 6.7.9, 8.8.1, Lemma
  8.8.2, Definition 14.5.1, Theorem 14.5.2); NS14 (7: Theorems 1.1–1.3, Definitions 2.8, 2.11, Lemmas
  2.18, 2.19); C22 (4); KK09 (3); K00 (3); JM12 (3); MN15 (2); stacks (3: Tags 02ND, 080B, 080M);
  dMN20, Te14, T13 (1 each).
- Sibling citations checked at main or at the open head: every section cited in the supplier
  contracts and in the scope section, all present with the content cited. LocalFieldsRamificationPartII Conventions, §§2.1, 2.3, 5.1–5.3;
  DefectOfValuedFields Conventions, §§2.1, 2.3, 8.1, 8.4; IntegralClosureOfIdealsAndReductionsPartII
  Conventions, §§8.1 (a)–(c), 9.6, 12.2, 12.5 (c), 12.7 (c), 12.9;
  ResolutionOfSingularitiesCharacteristicZero §§7.5, 7.7; AdicCoefficientsAndComparisonsPartII
  §§PA.0.8, PA.0.10–PA.0.12, PA.1.3; SchemeAndStackFoundations §§0.21, 4.11, 4.13, 4.17;
  ArcTopologyAndDescent §0.7; LogCalabiYauPairs §3.2. All suppliers are on main or earlier in the
  merge order.
- Pinned declarations checked: the Mathlib and Tau Ceti declarations named in the supplier contracts
  (about forty), each found at the pin under the name given; `IsGRing`, `regularLocus`,
  `IsModification`, `centerIdeal`, `ValueGroup` and `LocalSubring.ofPrime` read in full.
- Ownership: searched every roadmap README (main and open heads) for monomial and quasi-monomial
  valuations, local uniformization, the Abhyankar inequality, quadratic transforms and local blow-ups.
  No second owner; the two special cases the README names (LogCalabiYauPairs §3.2,
  IntegralClosureOfIdealsAndReductionsPartII §12.9) are as described. No declaration of
  `Suggested.lean` has the fully qualified name of a declaration in another roadmap.
- The declared gap `principalization-by-blowups`: same slug in the plan and in the README, one
  sentence, one supplier; §7.7 on main indeed does not assert blow-ups centred over `V(J)`.
- Policy: the pull request changes only the package folder; no machine path, pull-request number or
  process narrative in the README or the Lean file.

## Not verifiable

- A65 §4 Theorem 2, A56v Lemma 12 and Theorems 1, 3, Z40, Z44r Theorem U1, E79: recorded as
  uncertified, texts not read. The second assertion of §2.4 (the union of an infinite quadratic
  sequence is `V`) and the case `trdeg(κ_V/κ_R) = 0` of §4.4 have no route in the README beyond these
  locators.
- HS06 Theorem B.3.2, NS14 Lemmas 2.3, 2.5, 2.9, 2.10, 2.12, 2.15, Corollaries 2.13, 2.14, 2.17, NS16
  §2 and Theorem 3.1, T08, ELS03 Proposition 2.8, CP19 Proposition 4.6, JM12's standing hypotheses on
  `X`: located or cited, statements not read line by line.
- KK09 was read in arXiv v1 only; the journal numbering was not compared.
- No Lean was run; the Lean statements were checked by reading them against the pinned definitions.

## Source issues

- **Error** in KK09 at Theorem 1.6 (arXiv v1): the source says smooth uniformizability over the valuation ring of the base makes the residue field extension separable; it should be claimed only for the function field extension, since the place of `𝔽_p(t)(x)` at `xᵖ − t` is a counterexample; affects a stated result.
- **Gap** in T24 at Definition 2.1.9 with §1.3: the source says cofinality is taken among all blow-ups, whose centres by its conventions may be the whole scheme; it should exclude that centre, whose blow-up is empty and carries no lift; affects nothing.

Source independence: 16 passages compared with 9 sources, none shared beyond statements the mathematics forces; largest share KK05, 17 of 114 source citations; contents compared with KK05 (its five sections against Layers 0–7): independent, only §4.3 and §§5.1–5.2 draw on its §§4–5.

Research link: Layers 5 and 7 state the theorems of Knaf–Kuhlmann 2005, Cutkosky 2022, Novacoski–Spivakovsky 2014 and Temkin 2024, which reduce or settle cases of local uniformization in positive and mixed characteristic, open in general (T24 Conjecture 2.1.10); rests on the README's sources, read at their locators.

## For the human reviewers

- Licence: five sources (A65, A56v, Z40, Z44r, E79) are cited by locator only; §2.4's last assertion and §4.4's algebraic-residue case rest on two of them with no independent route in the README.
- Not tested: KK09 was compared in its arXiv v1; the roadmap asserts that its Theorem 1.6 is partly false (README §5.6), which the journal version may or may not repeat.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "b7676689139fcf0bb4d437ecc15c2325bb9d4c80", "job": "RT-LocalUniformization~1a", "model": "fable", "worker": "chris-x29"} -->
