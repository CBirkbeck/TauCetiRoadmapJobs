<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48558#issuecomment-8157528703 -->
Red team round 1 pass b (claude) of 98edd33

Verdict: needs_changes

**Source independence:** 9 passages compared with 3 sources (MilneADT, OAI26TCD, OAI26lib), none shared; largest share OAI26lib, 24 of 33 locator mentions; contents compared with OAI26lib: independent as far as it could be tested (a code library with no table of contents; two of its files were read, `LFunctions/BirchSwinnertonDyer.lean` and `LFunctions/Continue.lean`; its folder listing was not read, see the last section). The order of the layers is forced by the needs lines (2.3 needs 2.4; 3.9 needs 2.3, 2.4, 3.6 and 3.8; 4.10 needs 2.3–2.5, 4.16 and 4.17; 5.12 needs 4.10).

**Research link:** The headline targets are the route, in the formal library OAI26lib, of the theorem of Kato and Trihan (2003) that one finite primary part of Ш gives the Birch–Swinnerton-Dyer formula over global function fields, stated by OpenAI (2026, Theorem 1.2) for all abelian varieties; README Summary, 1.2 and OAI26TCD §§1, 13.2.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance for OAI26lib (github.com/openai/math), which carries every headline. Field: arithmetic geometry. Refereed context: Kato–Trihan, Invent. Math. 153 (2003), venue not verified from the text; Milne, Arithmetic Duality Theorems, BookSurge 2006, read.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The sign over the torus and the incomplete Euler product are statable at the pins, and the reason the Lean file gives for leaving them out does not hold

   The acceptance test omits the one result the family assigns to this part: FunctionFieldLeadingTerms
   §1.5 (b) states the class of the sign and says it is proved here, in 3.9. The module docstring of
   `Suggested.lean` (the first item under "Not statable at the pins") says that 2.3 (c), (d) and
   3.9 (b), (c) need "the Frobenius polynomial of the fibre of an abelian scheme at a point with values in
   a finite field", and that the pins have none. But the README's own Conventions take the Frobenius
   polynomial from NeronModelsAndHeightsPartII §1.1, and §1.1 (a) there defines it by point counts alone:
   `P_G` is a polynomial fitted to the counts of `G` (monic, nonzero at `0`, complex roots of square norm
   at most `1/q`, and the product of `1 − αⁿ` equal to `#G(k′)/(#k′)^d` for every extension of degree `n`).
   That definition has a real body on pinned carriers: the Lean file of NeronModelsAndHeightsPartII, at the
   same pins, declares `pointOver`, `IsGoodGroup` and `IsFittedToCounts` in a few lines each and states
   `existsUnique_isFittedToCounts` with them. With those, a trace sum is a `finsum` over the morphisms
   `Spec (GaloisField p n) ⟶ Spec 𝔽_p[T, T⁻¹]` of minus the next-to-leading coefficient of a polynomial
   fitted to the fibre `(Over.pullback x).obj A`, and `IsL` is one line on the `ghost` this file already
   defines. The resolution statement (R₀)_k of 3.9 (c) is likewise a definition with a real body
   (`ResolutionByProjectiveModifications` in the Lean file of ResolutionInPositiveCharacteristic on main).
   So 3.9 (c) can be stated as: for a prime `p` with (R₀) over `𝔽_p`, a commutative group `A` over the
   torus that is good and projective of relative dimension `d`, a family of polynomials fitted to the counts
   of its fibres, and `num`, `den` with constant term `1` whose ghost components are the trace sums, every
   `IsLead num den r a` has `0 < a`. The same definitions state 2.3 (d). The smallest repair: restate
   `IsFittedToCounts` and the good-group predicate in this file (as `ghost` and `IsLead` are restated,
   since a Lean file imports no other roadmap's), state the sign over the torus in the form above, and
   state 2.3 (d) or say truthfully why it is left out; in either case correct the docstring's sentence
   that the pins lack the Frobenius polynomial. I ran no Lean, so the exact binders are the repair's to
   settle; the witness that the definitions elaborate is the sibling file.

2. **F02** (P2) On the needs lines, three suppliers and the two added sections are cited in a parenthesised form that the section check does not read

   A needs line is what the merge order and the section check are built from, and here the edges to
   NeronModelsAndHeightsPartII, AbelianDualityAndLifting and FunctionFieldLeadingTerms, and to the two
   sections this package adds, are written so that the tools pass over them. The Conventions bullet
   "Citations" (README line 80) says so: these are written `NeronModelsAndHeightsPartII (its sections
   §§1.1 and 1.6)`, `AbelianDualityAndLifting (its section §1.1, clauses (a1), (a2) and (b))`,
   `FunctionFieldLeadingTerms (its sections §§1.1 and 1.26)`, `DeligneWeightsAndPurity Layer DWP.4 (its
   section §4.8, …)` and `SchemeAndStackFoundations Layer 2 (… its section §2.27, …)`; there are 25 such
   lines. How I know the edges are lost: the section check, run on this README, lists the roadmaps not on
   main whose sections it read at an open head, and the list is the three parts of
   DivisorClassesOnSurfacesOverFiniteFields and NeronModelsAndHeights; it does not name
   NeronModelsAndHeightsPartII or AbelianDualityAndLifting, although both now have an open head with every
   cited section (I opened §§1.1, 1.6, 2.2, 2.8, 3.3, 3.4, 3.5 of the first and §§1.1, 2.4 of the second),
   and it raises nothing for the unreadable sections either. I confirmed it on a copy of the README: with the
   needs line of 3.6 changed to cite a section that does not exist, `NeronModelsAndHeightsPartII (its sections
   §§9.9 and 1.6)`, the check still reports no finding; with the same line in the signed form,
   `NeronModelsAndHeightsPartII §§9.9 and 1.6`, it reports §9.9 as never defined and adds
   NeronModelsAndHeightsPartII to the roadmaps it read. So a section these roadmaps renumber, or a
   cycle through them, would go unseen. This is the shorthand form of a supplier citation ("its sections"),
   which is graded as a citation that does not hold. The repair is the signed form on each needs line, as
   the Dependencies paragraphs already have it: `NeronModelsAndHeightsPartII §§1.1 and 1.6`,
   `AbelianDualityAndLifting §1.1` (clause letters may follow in parentheses),
   `FunctionFieldLeadingTerms §§1.1 and 1.26`, `DeligneWeightsAndPurity §§4.3 and 4.8`,
   `SchemeAndStackFoundations §2.27`; and the Conventions bullet goes with it. For FunctionFieldLeadingTerms,
   whose text is a package on the board only, the report of the repair should say what the check then
   answers.

Two findings (both P2), five small corrections, three format notes. No stated result of the README
was found false: every worked example and Check was recomputed and agrees with its theorem.

Source independence: 9 passages compared with 3 sources (MilneADT, OAI26TCD, OAI26lib), none shared; largest share OAI26lib, 24 of 33 locator mentions; contents compared with OAI26lib: independent as far as it could be tested (a code library with no table of contents; two of its files were read, `LFunctions/BirchSwinnertonDyer.lean` and `LFunctions/Continue.lean`; its folder listing was not read, see the last section). The order of the layers is forced by the needs lines (2.3 needs 2.4; 3.9 needs 2.3, 2.4, 3.6 and 3.8; 4.10 needs 2.3–2.5, 4.16 and 4.17; 5.12 needs 4.10).

Research link: The headline targets are the route, in the formal library OAI26lib, of the theorem of Kato and Trihan (2003) that one finite primary part of Ш gives the Birch–Swinnerton-Dyer formula over global function fields, stated by OpenAI (2026, Theorem 1.2) for all abelian varieties; README Summary, 1.2 and OAI26TCD §§1, 13.2.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance for OAI26lib (github.com/openai/math), which carries every headline. Field: arithmetic geometry. Refereed context: Kato–Trihan, Invent. Math. 153 (2003), venue not verified from the text; Milne, Arithmetic Duality Theorems, BookSurge 2006, read.

## C01 — The README and the docstring say the pinned libraries do not carry Néron models, and the README says the same of abelian schemes; the pinned Tau Ceti has both

The Acceptance-test bullet (README line 177) lists "bases, abelian schemes and their Frobenius
polynomials, Néron models, …" as what "the pinned libraries do not carry", and the docstring's second
item says of "Néron models with their component counts and Lie bundles, …" that "the pins have none of
them". Tau Ceti at the pin has `TauCeti.AlgebraicGeometry.Neron.NeronModel` (file
`TauCeti/AlgebraicGeometry/Neron/Model.lean`), which NeronModelsAndHeights §2.2 (b) and (d) name as the
carrier of its Néron models, and an `AbelianScheme` directory; the docstring's first item itself says
"the pins have abelian schemes". What is missing for 4.10 is the component count, the Lie bundle with
its cohomology, local polynomials, heights and duals. Say that, and drop Néron models and abelian
schemes from the two lists.

## C02 — The sentence on the weight class in the Status of 3.8 points to a section TwistedBundlesAndHermitianPencils does not have and misdescribes its use of weights

README line 738 says the class of Weil's theorems is closed "with the weight class that
TwistedBundlesAndHermitianPencils §5 takes as an input, whose statement is DeligneWeightsAndPurity §4.3".
That roadmap on main has a Layer 5 with §§5.1–5.3 and no section 5; its Conventions (iv) say that
weights are "a cited supplier theorem and never a hypothesis"; and the one place it uses them, §5.1,
cites DeligneWeightsAndPurity §§0.12 and 1.7 (purity of `H¹` of a curve), not §4.3. The sentence is
carried from the filed text (§8, board issue 45413), where "§5" is the filer's numbering. Write it with
the section that exists: "the weight statement that TwistedBundlesAndHermitianPencils §5.1 uses
(DeligneWeightsAndPurity §§0.12 and 1.7 for curves; §4.3 is the statement for all smooth projective
varieties)".

## C03 — FunctionFieldLeadingTermsPartIII is cited by a section number and for a count that no text defines

5.14 (README line 1262) cites "FunctionFieldLeadingTermsPartIII §3.10", and the Downstream consumers
(line 1357) say that it "derives the torus class of 4.17 (a) … from twelve classes". That roadmap has
no README on main, at an open head or on the board: only its filed target exists, in which the section
is §10. A reader cannot find §3.10, and "twelve" cannot be checked. Say that the proof of the torus
class is planned in FunctionFieldLeadingTermsPartIII, without a decimal id and without the count. (The
other board-only citations of 5.14 were checked against the accepted designs and exist there:
AbelianDualityAndLiftingPartII §§1.2, 2.3, 3.5; FunctionFieldLeadingTermsPartII §§2.7, 3.12, 4.21;
CrystalsAndSyntomicWindowsPartVII §3.7.)

## C04 — "Addition 8" of AbelianDualityAndLifting is a label that roadmap does not carry

5.12 (h) (README line 1146) and the supplier contract (line 1503) cite "AbelianDualityAndLifting §1.1,
clause (g), with its Addition 8". At its open head that roadmap has no unit or label of that name:
clause (g) itself states what 5.12 (h) uses (the tangent module `Tan(G, s)`, the kernel of
`G(s_ε) → G(s)`, is an `R`-module identified with `Hom_R(s^*ω_G, R)`, naturally in `R`) and refers for
it to SchemeAndStackFoundations §3.15. Cite clause (g) alone, or with the section it names.

## C05 — Two sections other roadmaps add are cited in words although they have ids at the heads that add them

5.12 (c), its needs line and the unit added to SchemeAndStackFoundations cite "the section of Layer 2
on Godement cochains on the small étale site", and 5.12 (d) "the section NeronModelsAndHeightsPartII
adds to HeightsRationalPointsAndObstructions Layer 1 (its addition (5))". At the open head of
RankGapsOnThickCrosses the first is SchemeAndStackFoundations §2.28, with the statements used
(*etaleGodement_cohomology*, *etaleGodement_pointSystem*, *etaleGodement_functorial*); at the open head
of NeronModelsAndHeightsPartII the second is HeightsRationalPointsAndObstructions §1.20. A reader of the
merged tree searches for an id. Cite the ids once those heads are on main (the first id is contested,
N01), and until then name the adding roadmap in the citation, as 5.12 (d) does and the needs line of
5.12 does not.

## N01 — The id 2.27 of SchemeAndStackFoundations is taken by several adders

The open heads of RankGapsOnThickCrosses (which adds §2.27 "Étale direct images along integral
morphisms" and §2.28), of DivisorClassesOnSurfacesOverFiniteFieldsPartIII and of a third roadmap, and
several board packages, each add a §2.27 to SchemeAndStackFoundations: the second to merge renumbers
its addition and its citations.

## N02 — The unit added to DeligneWeightsAndPurity writes its needs line in plain text

The units of that layer write `*Needs:*` with links to their own headings (§4.7) and close with a
`(Sources: …)` line; the new §4.8 writes `§4.3, EtaleCohomologyFoundations §§…` in plain text. Its
content is right; the form is the layer's to match. Neither added unit comes with a line for the
supplier's Downstream consumers.

## N03 — The header of `Suggested.lean` imports two modules unrelated to the file

`Mathlib.Analysis.CStarAlgebra.Classes` and `Mathlib.Combinatorics.Quiver.ReflQuiver` read as leftovers
of an import search; a reader looks for C*-algebras in the file. Not a defect.

## Verified sound

Counts: 12 Lean declarations read (8 definitions, 4 theorems; elaborated types compared with 1.1 (a)–(c),
2.4 (e), 2.5 (d) and 3.8 (c): same generality, no binder lost); 17 README sections and 2 added units
read in full; 9 source locators verified (MilneADT III Proposition 9.6 and Corollary 9.7 with the
hypotheses before them, printed pp. 297–298, MilneADT lines 10656–10687; OAI26TCD Theorem 1.2 and the
reference to Kato and Trihan, p. 2, lines 50–51 and 78–79; §13.2, p. 63, lines 3134–3136 and 3153–3154;
§13.4, p. 70, lines 3467–3468; §13.5, pp. 73–74, lines 3652–3667; OAI26lib `LFunctions/Continue.lean`,
`Germ`, `Germ.continuation`, `Germ.leading`, and `LFunctions/BirchSwinnertonDyer.lean`, the private
steps of 4.10); KT03 is uncertified and was not read; 46 Checks of the README and 8 of the added units read, those of the pass table recomputed, none false
or vacuous; 29 pinned declarations grepped at the pins, all present; sibling citations checked: the table below.

Truth as stated: the pass table below. Proof plans: every input is a section of this roadmap, a cited
section that exists and states what is used, an added unit, or a pinned declaration. The five classes
that 4.10 (j) calls theorems are stated as theorems at their homes (NeronModelsAndHeightsPartII §§1.6,
2.2 (c), 3.4 (b); NeronModelsAndHeights §2.2 (b), clause (1); AbelianDualityAndLifting §2.4), and
DivisorClassesOnSurfacesOverFiniteFields §10.7 (c), on which 5.15 rests, is proved there. The Lean
definitions `ghost` and `IsLead` agree with FunctionFieldLeadingTerms §§1.1 (a) and 1.3 (a), and their
fully qualified names differ from that roadmap's (`Fraction.IsLead`). No padding: each of the four
theorems needs an argument (the identity theorem, isolated zeros, Weil's theorems). Policy: no
`set_option`, no `lemma`, no pull-request number or process word in the README, the Lean file or the
added units; the pull request changes only the package folder.

The two added units. DeligneWeightsAndPurity §4.8: next free id after §4.7 at the end of Layer DWP.4,
no earlier mention of 4.8 in that README, stated for pure dimension `d` without connectedness as a text
on the subject would; recomputed on `ℙ¹` (`1 + 1/q`), an elliptic curve (`(p + 1 − a)/p`), `Spec 𝔽₄`
over `𝔽₂` (trace `0 = #X₀(𝔽₂)`) and two copies of `ℙ¹` (`2 + 2/q`); the derivation
`tr(g^* | Hⁱ) = q^(−d)·tr(Φ^* | H^(2d−i))` follows from the sections its needs line cites, which exist on
main (EtaleCohomologyFoundations §§F.2.2, F.5, F.6, F.10.2, F.10.2b;
InverseGaloisAndArithmeticFundamentalGroups §IG.0.T3); not stated in WeilConjectures,
EtaleCohomologyFoundations or DeligneWeightsAndPurityPartII. SchemeAndStackFoundations §2.27: next free
id after §2.26 at the end of Layer 2 on main; general (any scheme, both sites, any point system meeting
every point); the projection map `f^{-1}G_X(F) → G_Y(f^{-1}F)` and its negative Check (a point system of
`Y` missing that of `X`) were recomputed; its Tau Ceti names exist
(`CategoryTheory.Sheaf.H.pullback`, `CategoryTheory.Sheaf.H.pullback_δ`,
`TauCeti.Topology.rightDerivedΓIsoGodement`, `TauCeti.Topology.moduleCohomologyForgetComparison`).

Dependency check (output):

    depcheck: 164 roadmaps, 1104 edges, 0 problem(s)

Section check (output):

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartIII; DivisorClassesOnSurfacesOverFiniteFields; NeronModelsAndHeights; DivisorClassesOnSurfacesOverFiniteFieldsPartII
    sections: 0 finding(s) (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Ownership against open work: FunctionFieldLeadingTerms owns fractions, ghost components, leads, `IsL`
and families (§§1.1–1.3, 1.26, 1.27) and this part cites them; `KT(f)`, the torus class and the transfer
class (4.16, 4.17) are stated here because TransferToTheTorus, which the filed text cites for them, has
no text and is not in the merge order: the notion moved down, as the package's report records.

Filed text: 14 sections compared; departures: none (C02 is a filed sentence corrected in form only; the citations of TransferToTheTorus §1 are carried as sections 4.16 and 4.17 of this roadmap and FunctionFieldLeadingTerms §§1.26, 1.27, the notions having moved down; Additions 1 and 2 are written as units at the end of the layers of their filed homes).

Beyond the filed text, and no departure: the general forms 2.3 (d), 2.5 (d), 3.6 (c), 3.7 (b), 3.8 (c), (d),
3.9 (c), 4.10 (j) and 5.15 stand beside the filed statements, which keep their filed statuses. 5.15 (a)
asserts the one-primary class, which the filed scope paragraph says no section asserts; it does so from
DivisorClassesOnSurfacesOverFiniteFields §10.7 (c), a theorem there, and each step of its route was
checked (the pass table and the citation table).

### The adversarial pass

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| 1.1 (c) uniqueness of `Leading` | `L = s − 1` | `r = 1`: limit `1`; `r = 0`: limit `0`, excluded by `a ≠ 0` | holds | none |
| 1.1 (f), 4.10 (c) regulator | `deg B = 2`, `h(x, y) = 2`; `M = ℤ ⊕ ℤ/2` | `2 log p`; with `log q`: `4 log p`; torsion part of a basis changes nothing | holds | none |
| 1.1 (g), (j) formula and claim | `A = 0`; `E ⊗ 𝔽_p(T)`, `p = 2`, `a = 1` | `1 = 1`; `den(1) = N₀·N₀/p`, `L(1) = p/N₀² = 1/2`, formula `1·1·2·1/4 = 1/2` | holds | none |
| 1.1 (b) `Continuation` | `(0, 1)` for `P_v = 1` | product `1`, `L = 0` | excluded | none |
| 2.3 (a) crude bound | `𝔸¹`, `𝔾_m ⊂ 𝔸¹`, `k` of another characteristic | `p^n ≤ 1·p^n`; `1 ≤ (#k)^0`; no points | holds | none |
| 2.3 (b) | place `T² + T + 1` of `ℙ¹_(𝔽₂)` | `0, 2, 0` points over `𝔽₂, 𝔽₄, 𝔽₈` | holds | none |
| 2.3 (c) Euler product | `A = U`; `E × 𝕋_p`; `E : y² + y = x³`, place of degree 2, `z = 1/2` | `1 = 1`; `gh_n = (p^n − 1)(α^n + β^n)/p^n` on both sides, product `Z(𝕋, z/α)Z(𝕋, z/β) = L(z)`; `(1 + 1/8)^(−2) = 64/81` | holds | none |
| 2.4 (b), (d), (e) | `(1 − 2X, 1)`; `(1 + X, 1)`; `(1 − X, 1)`; `F = (1 − 2X, 1)`, `G = F⁻¹` | `gh_n = −2^n`, lead `(0, −1)`; lead `(0, 2)`; lead `(1, 1)`; sum of ghosts `0`, `G(1) = −1` | hypotheses needed, statement holds | none |
| 2.5 (a) rotation | `d = 2`, `Q = 1 + X + X²`; `d = 1` | `2 + 2z² = 2(1 + z²)`; `Q = Q` | holds | none |
| 2.5 (b), (d) `continuation_of_germ` | `deg B = 2`, `F = (1, 1 − X²)`; `deg v = 0` allowed? | uncontracted `1/(1 − z⁴) ≠ F`; contracted `1/(1 − z²)`; Lean asks `0 < deg v` | holds | none |
| 2.5 (c), (d) `leading_of_germ` | `deg B = 2`, `F = (1 − X², 1)`, realised by `P_n = 1 + X^(2^n)`, all of degree 2 | lead `(1, 2)`; `L′ = 1 − q^(1−s)`, limit `log q = 2 log p = a·log p` | holds | none |
| 3.6 (a) | `n = 0`; `{1/2, 1/2}`; `E/𝔽_q`; `d = 0` | `0 ≤ ρ²`; `1/4 ≤ 9/4`; `1/q ≤ 9/q`; `0 ≤ 1/#k` | holds | none |
| 3.6 (b), (c) | `E × 𝕋_p` | difference `(p^n − 1)/p^n ≤ 9` | holds | none |
| 3.7 | `E/𝔽_p`; `ℙ¹` | `p^n(α^(−n) + β^(−n)) = α^n + β^n`, `L(1) = N₀`; `L = 1` | holds; the geometric convention fails by `p^n` | none |
| 3.8 (a) semi against arith | `ℙ¹`, `f = id ⊗ σ` | semi (`σ` the inverse Frobenius): trace `1 + q = #ℙ¹(k)`; arith: `1 + 1/q = #ℙ¹(k)/q` | consistent | none |
| 3.8 (c) `two_main_terms` | `ℙ¹ × ℙ¹`; a curve; general `X` by the weights of `H^(2d+1)` | `2 + 1/q ≤ 3`; `1`; the `H^(2d+1)` term is `−Σ α_(1j)^n = gh_n(L)`, the rest at most `Σ_(i≥2) dim` | holds | none |
| 3.9 (b) | `E × 𝕋_p` | `gh_n(L) + gh_n(F) = −a_n/p^n`, at most `2`; lead `(0, 1/p)` | holds | none |
| 4.16, 4.10 (e), (f) | zero family; `E × 𝕋_p` | `lead = d = 1`; `volume = p(N₀/p)² `, `lead = 1/p`, `u = (N₀/p)²`, `a/u = p/N₀²` = formula | holds | none |
| 4.17 (b) | zero triple; the wrong model "isomorphic to generic data" | equality of the data is what an arbitrary predicate needs; the family may be built on the given `A`, `N`, `M` | holds as a class | none |
| 5.12 (d), (e), (f) | `O(1)` on `ℙ¹_(𝔽₄)`; `L′ = 1 − p^(1−s)` | `2 log 2 = log 4`; order `1`, limit `log p` | holds | none |
| 5.15 Check | nonsplit `I₅` | Frobenius acts by `−1` on `ℤ/5`: one fixed component, three orbits | holds | none |
| DeligneWeightsAndPurity §4.8 | `ℙ¹`, `E`, `Spec 𝔽₄/𝔽₂`, `ℙ¹ ⊔ ℙ¹` | `1 + 1/q`; `(p + 1 − a)/p`; `0`; `2 + 2/q` | holds | none |
| Conventions, Frobenius | `𝔾_m/𝔽₂`, `ℓ = 3` | `f^* = 1/2` on `H¹`, `|1/2|² = 1/4 ≠ 1/2` | the weight sentence is rightly limited to smooth projective | none |

### Supplier citations of the sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §§1.1 and 1.2 | yes, open head | yes | bases, places, `Ш` |
| 1.1 | DivisorClassesOnSurfacesOverFiniteFields §§4.2 and 10.4 | yes, open head | yes | continuation, regulator with `r = rank A`, formula; constant curve in the Checks of §4.2 |
| 1.1 | AbelianDualityAndLifting §1.1 | yes, open head | yes | (a1), (a2), (b) | 
| 1.1 | NeronModelsAndHeights §§2.2 and 3.4 | yes, open head | yes | `c_v`, Lie bundle, `χ`, volumes |
| 1.1 | NeronModelsAndHeightsPartII §§2.2 and 3.3 | yes, open head | yes | local polynomials; `IsHeight`, witness, `IsRegulator` |
| 1.1 | JacobianChallenge §E.2 | yes, main | yes | projectivity |
| 1.2 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2; DivisorClassesOnSurfacesOverFiniteFields §4.2 | yes | yes | |
| 2.3 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 | yes | yes | `K` infinite, `deg B` divides `deg v`, windows |
| 2.3 | NeronModelsAndHeightsPartII §§1.1 and 1.6 | yes | yes | (b) (i), (v); (d) extension of the field; the hypothesis proved |
| 2.3 | FunctionFieldLeadingTerms §§1.1 and 1.26 | yes, board package | yes | `IsL` by trace sums over `GaloisField p n` |
| 2.3 | AbelianDualityAndLifting §1.1 | yes | yes | |
| 2.3 | WeilConjectures §0.2 | yes, main | yes | closed points as Frobenius orbits |
| 2.3 | DeligneWeightsAndPurity §1.5 | yes, main | yes | point counts of abelian varieties |
| 2.3 | SieveMethodsAndPrimePatterns §5.4 | yes, main | yes | the upper bound `#W(𝔽_q) ≤ C·q^e` in a presentation class |
| 2.4 | FunctionFieldLeadingTerms §§1.1 and 1.3 | yes | yes | additivity, ring maps, products of leads |
| 2.5 | DivisorClassesOnSurfacesOverFiniteFields §10.4; DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1; FunctionFieldLeadingTerms §§1.1 and 1.3 | yes | yes | |
| 3.6 | NeronModelsAndHeightsPartII §§1.1 and 1.6; NeronModelsAndHeights §1.1; AbelianDualityAndLifting §1.1 | yes | yes | `P_G(1) = #G(k)/q^d` |
| 3.7 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §3.8 | yes, open head | yes | (b) `exists_picVar`, a theorem there |
| 3.7 | NeronModelsAndHeightsPartII §§1.1 and 1.6; FunctionFieldLeadingTerms §§1.1 and 1.2 | yes | yes | arithmetic polynomial; `gh_n(det(1 − XA)) = −tr(Aⁿ)` |
| 3.7 | SchemeAndStackFoundations §§2.1 and 2.11; EtaleCohomologyFoundations §§F.3 and F.4.5 | yes, main | yes (read at the level of the section's statement) | |
| 3.8 | DeligneWeightsAndPurity §4.3 and §4.8 | §4.3 on main; §4.8 the added unit | yes | |
| 3.8 | EtaleCohomologyFoundations §§F.3.0, F.3, F.4.2, F.4.5 and F.10.2 | yes, main | yes | `H^q = 0` for `q > 2 dim X`; absolute Frobenius acts as the identity |
| 3.8 | GL2AutomorphicRepresentationsAndTransfer §§R17.6.3a and R17.6.3b | yes, main | yes | stated for separated schemes of finite type, not for curves only; isolated fixed point gives the stalk trace |
| 3.8 | NeronModelsAndHeightsPartII §1.6; DivisorClassesOnSurfacesOverFiniteFieldsPartII §3.8; FunctionFieldLeadingTerms §1.1 | yes | yes | |
| 3.9 | ResolutionInPositiveCharacteristic §§8.1 and 9.4 | yes, main | yes | (R₀)_k; 9.4 (c) given (R₀)_k |
| 3.9 | FunctionFieldLeadingTerms §§1.5 and 1.26; NeronModelsAndHeights §1.1; AbelianDualityAndLifting §1.1 | yes | yes | §1.5 (b) names this part as the place of its proof |
| 4.16 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §§1.1 and 1.2; NeronModelsAndHeights §§2.2 and 3.4; NeronModelsAndHeightsPartII §§3.3 and 3.4; FunctionFieldLeadingTerms §§1.3, 1.26 and 1.27 | yes | yes | `volume(G, E) = q^χ·∏ vol_v` |
| 4.17 | FunctionFieldLeadingTerms §1.27; NeronModelsAndHeights §§1.1 and 2.2; AbelianDualityAndLifting §1.1; DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 | yes | yes | |
| 4.10 | NeronModelsAndHeightsPartII §§1.1, 1.6, 2.2, 3.3 and 3.4 | yes | yes | (c): `P(0) = 1`, `P(1) > 0`, `c_v ≠ 0`, `vol_v = P(1)·c_v`, good places |
| 4.10 | NeronModelsAndHeights §§2.2 and 3.4; AbelianDualityAndLifting §2.4; FunctionFieldLeadingTerms §§1.3, 1.26 and 1.27 | yes | yes | |
| 4.10 | SchemeAndStackFoundations §§2.5 and 2.6; DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 | yes | yes | Noetherian vanishing; finiteness over a proper base |
| 4.11 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.3; AbelianDualityAndLifting §1.1 | yes | yes | one prime `ℓ ≠ p`, existence only |
| 5.12 | DivisorClassesOnSurfacesOverFiniteFields §§10.1, 10.2, 10.4, 10.7 and 10.8 | yes | yes | clauses (1)–(9) |
| 5.12 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §§1.1 and 1.2; DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.2 | yes | yes | 1.2 (e); 1.2 (d) |
| 5.12 | NeronModelsAndHeightsPartII §§2.2, 2.8, 3.3, 3.4 and 3.5 | yes | yes | (g); (model), (extend), (bound) |
| 5.12 | NeronModelsAndHeights §2.2; AbelianDualityAndLifting §1.1 | yes | yes | 2.2 (d); clause (g), see C04 |
| 5.12 | SchemeAndStackFoundations Layer 2, the section on Godement cochains on the small étale site | at the open head of RankGapsOnThickCrosses, as §2.28; not on main | yes | C05 |
| 5.12 | SchemeAndStackFoundations §2.27 | the added unit | yes | N01 |
| 5.13 | DivisorClassesOnSurfacesOverFiniteFields §10.8 | yes | yes | |
| 5.15 | DivisorClassesOnSurfacesOverFiniteFields §§4.5, 5.3 and 10.7 | yes | yes | 10.7 (c) proved there |
| 5.15 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §§1.3 and 5.2; DivisorClassesOnSurfacesOverFiniteFieldsPartII §3.8 | yes | yes | 5.2 (c); 3.8 (a) |
| 5.15 | NeronModelsAndHeightsPartII §§2.2, 3.4 and 3.5; NeronModelsAndHeights §2.2 | yes | yes | |
| DeligneWeightsAndPurity §4.8 | EtaleCohomologyFoundations §§F.2.2, F.5, F.6, F.10.2 and F.10.2b; InverseGaloisAndArithmeticFundamentalGroups §IG.0.T3 | yes, main | yes | |
| SchemeAndStackFoundations §2.27 | SchemeAndStackFoundations Layer 2, the section on Godement cochains on the small étale site | as above | yes | C05 |

## Not verifiable

- KT03 (the main theorem of Chapter I, p. 541): paywalled and recorded as uncertified; the locator
  agrees with OAI26TCD's own citation of it (p. 2, "[39, p. 541]"), which is all that was read.
- The files of OAI26lib other than the two in the cache (the declarations named after each section, the
  closed terms of 5.14, the status "proved in the collection's Lean development"): not read; the
  statuses are carried as filed.
- FunctionFieldLeadingTermsPartIII and TransferToTheTorus: no text to check a citation against (C03).
- No Lean was run: the elaborated types of the twelve declarations were compared with the README by reading.

## Source issues

- none

## For the human reviewers

- Licence: the names `Germ`, `Continuation`, `Leading`, `lValue` and the statement of `leading_of_germ` in `Suggested.lean` agree with OAI26lib (github.com/openai/math, `LFunctions/Continue.lean` and `FunctionFieldBSD/BirchSwinnertonDyer.lean`); the manifest records Apache-2.0.
- Not tested: OAI26lib has the largest share of the locators; only two of its files were in the cache, and its folder listing was not read, so the arrangement was compared against the file names the README cites.
- Licence: KT03 is cited by locator alone (uncertified); its venue was not verified from the text.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "98edd33838b4430722f4210b8288fe42836aa7a7", "job": "RT-FunctionFieldLeadingTermsPartIV~1b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x73"} -->
