<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/26716#issuecomment-7485470474 -->
Red team round 1 pass b (claude) of fe5345d

Verdict: accepted

**Source independence:** 17 passages compared with 6 sources (12 with huneke-swanson, one each with temkin-2023-relative-log, lipman-1969, das-roy, lejeune-teissier, stacks-algebra), none shared beyond what the mathematics forces (longest run five words, in the definition of a Krull domain); largest share huneke-swanson, 131 of about 155 locators; contents compared with huneke-swanson: independent (Layers 5, 6, 8, 10 each regroup material of three or more chapters; Layers 7, 9, 11, 12, 13 draw mainly on Chapters 6, 8, 9, 10, 11 in that order, an order the *Needs:* lines force (§12.2 needs §§7.1, 7.5, 10.2; §12.7 needs §11.3; §13.2 needs §12.5), with different scope: Layer 12 also holds §5.4, §9.3 and §§B.4–B.5 of the book, Layer 11 adds the Nagata finiteness of §11.4, Layer 9 reorders §§8.3–8.5).

**Research link:** Rests on the README and huneke-swanson: the headline targets are the theorems of Rees (1961, valuations, multiplicity), Ratliff, McAdam, Burch and Böger as Swanson–Huneke (2006) present them; Temkin (2023) uses §5.4 (b) for normalized blow-ups, and Das–Roy (2024) and Kodiyalam–Verma (2025) build on the Rees-algebra closures of Layers 6 and 11.

**For the human reviewers:** this review raises 5 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

No finding (P1 or P2). Four small corrections and two format notes, none blocking. Every line of
`packages/IntegralClosureOfIdealsAndReductionsPartII/README.md` (1972 lines) and of
`packages/IntegralClosureOfIdealsAndReductionsPartII/Suggested.lean` (382 lines) was read.

## C01 — Three proof plans use a section that their *Needs:* line does not list

A reader who builds in the order of the *Needs:* lines meets an input that the line did not
announce. In §13.2 the route replaces `I`, `J` by the closures of their `kl`-th powers and recovers
`J ⊆ Ī` from "`J ⊆ I_1 = Ī` (§12.10 (a))" (line 1670), but the *Needs:* line of §13.2 (lines
1678–1680) has no §12.10. In §10.1 the route of (a) uses "§5.2 for `R̂ → R̂_red`" (line 989), and
the *Needs:* line (lines 998–1001) lists §§5.4, 5.5, 8.1 only. In §7.5 the route of (d) uses that
`I` is a reduction of `I + (r)` (HS Proposition 1.1.7, a step of the base's §1.1; line 596), and the
*Needs:* line (lines 601–602) lists only base §1.5 from the base. None of the three creates a
cycle (each used section is earlier). Add §12.10 to §13.2, §5.2 to §10.1 and base §1.1 to §7.5.

## C02 — The closure that TorsionCohomologyInfrastructure §0.7 uses is the case `J = image of I` of §6.2, which equals the closure of the ideal `IS` only because `S` is integral over `R`

§6.2 (lines 286–287) and the scope paragraph (lines 1770–1772) say that §0.7 of that roadmap uses
"the case `J = IS` of §6.2". That section defines its closure by equations with `a_k ∈ I^k`
(`TauCetiRoadmap/TorsionCohomologyInfrastructure/README.md`, §0.7, first paragraph), which in the
language of §6.2 is the closure of the `R`-submodule spanned by the image of `I`, not of the ideal
`IS` (coefficients in `I^k S`). The two agree there because `S` is finite over `R`: `S[ISt]` is then
integral over the image of `R[It]`, so the two Rees algebras have the same closure in `S[t]`.
Without integrality they differ: for `R = k`, `S = k[x]`, `I = R`, the first closure is `k` and the
second is `k[x]`. Say "the closure of the image of `I`, which for `S` integral over `R` is the
closure of the ideal `IS`".

## C03 — The first Check of §12.8 proves that `RV(IJ) ≠ {v₁, v₂}`, not that the extra valuation is `ord_{(X, Y, Z)}`

The Check (lines 1552–1554) says that `RV(IJ)` "also contains `ord_{(X, Y, Z)}`, since" the two
valuations `v₁`, `v₂` alone would put `X` in `(IJ)‾`. The reason given shows only that a third
Rees valuation exists. The claim itself is true: `IJ = (X², XY, XZ, YZ)`, and the exponents
`(2,0,0), (1,1,0), (1,0,1), (0,1,1)` span the facet `a + b + c = 2` of the Newton polyhedron, so
§12.9 gives `ord_{(X, Y, Z)}` with value `2`. Add "by §12.9" for the identification, or say only
that `RV(IJ)` is strictly larger.

## C04 — Kodiyalam–Verma, Theorem 1 is stated for Rees algebras of modules, not for multi-Rees algebras

The scope list (lines 1802–1803) cites that theorem for "the finiteness of integral closures of
multi-Rees algebras over analytically unramified rings". The theorem (kodiyalam-verma line 16)
characterises analytic unramifiedness by finiteness of the closure of `S(M)` in `S(F)` for a
submodule `M` of a finitely generated free module `F`; the multi-Rees algebra is the case
`M = I₁ ⊕ ⋯ ⊕ I_r ⊆ R^r`. Name the theorem as it is ("Rees algebras of modules, of which
multi-Rees algebras are the case of a direct sum of ideals").

## N01 — The locator of EGA III differs between the scope paragraph and the reference list

Line 1796 cites (2.3.5)–(2.3.6); the reference list (line 1968) and `sources.toml` give
(2.3.5)–(2.3.7). Use one range.

## N02 — §12.4 restricts HS Corollary 10.2.4 without saying so

The other departures from the book are marked "corrected here"; §12.4 (lines 1364–1366) adds the
hypothesis "in no minimal prime" to Corollary 10.2.4 and explains why only in its third Check.
A phrase "stated there for every ideal" in the citation would match §§7.3, 12.2 and 12.7.

## Verified sound

**Dependency check** (run as the brief gives it): `depcheck: 50 roadmaps, 252 edges, 0 problem(s)`.
No UPWARD, CYCLE or `moved:` line.

**The pull request changes only the package folder** (README.md, Suggested.lean, metadata.toml,
sources.toml, one report). No pull-request number, process word, machine path, `lemma`,
`set_option`, `#eval`, `True` placeholder or sorry'd definition in the README, the Lean file or the
manifest. Declared supplier gaps: none, and none is needed.

**Counts.** Declarations read: 32 (14 definitions, 18 theorems), each compared with its elaborated
type and its README statement; none lost a binder, all 32 names occur in the README, and the three
base names used in prose (`IsReductionOf`, `IsMinimalReductionOf`, `fibreConeSubalgebra`) exist at
the base's head. Bold README targets read: all sections 5.1–13.3 (48 sections). Checks read: all 127
Check bullets, 11 layer examples and 3 normalisation witnesses; the computational ones (about 100)
were recomputed and none is false or vacuous; those that rest on an example of the book (HS
Examples 8.1.11, 8.3.4, 8.5.6, 10.4.6, Exercises 4.8, 4.9, 4.11) or of a supplier (the non-catenary
domain of SchemeAndStackFoundations §0.16) were compared with that text instead. Source locators
opened: about 115 (about 95 in huneke-swanson, 14 errata entries, 4 in lejeune-teissier, Lipman §5 Definition
(5.1) and Remark (e), Temkin Lemma A.1.1 and Corollary A.1.2, Das–Roy Lemma 3.1, the seven Stacks
tags with their lemma numbers, EGA III (2.3.5)–(2.3.6), EGA IV (6.8.1), (6.14.1), Illusie–Temkin
§2.2, Ma–Schwede Appendix A, Kodiyalam–Verma Theorem 1). Sibling citations checked: 31 section or
target citations in 11 roadmaps, all present with the content cited (the base
IntegralClosureOfIdealsAndReductions at the head of its open pull request, a new roadmap of another
author, Conventions and §§1.1–1.6, 2.1–2.3, 3.1–3.3, 4.1 with the Checks and Examples the README
points to; on main: DeformationAndDerivedPatchingAlgebra §§3.11–3.13,
DeformationAndDerivedPatchingAlgebraPartII §K3.6 (both targets), PadicLocalLanglandsForGL2Qp §0.5,
SchemeAndStackFoundations §§0.7a, 0.16, 0.17, 0.20, 0.21, 4.13 with the seven named targets,
GroebnerGeometry §4.2, LogicAndDefinabilityInNumberTheoryPartII §6.3, ClassicalAdicEtaleCohomology
§5.3, AdicSpacesPartIII §R2.10 *adic-local-flatness-criterion*, TorsionCohomologyInfrastructure
§0.7, LocalFieldsRamificationPartII Conventions, AdicCoefficientsAndComparisonsPartII §4.2). Pinned
declarations opened: 30 in Mathlib and 14 in Tau Ceti, all present under the cited names and files,
with the hypotheses the routes use (`Ideal.Filtration.submodule_fg_iff_stable` needs finitely
generated pieces; `TauCeti.IsIntegralClosure.isNoetherianRing` needs Krull dimension at most one
and a finite extension; `TauCeti.Excellence.IsUniversallyCatenary` includes Noetherianity and
quantifies over the universe of `R`; `TensorProduct.toIntegralClosure_bijective_of_smooth` is
stated for an arbitrary `R`-algebra `B`).

**Ownership.** Searched by object, on main and at the open heads: Krull domain, Mori–Nagata,
formally equidimensional (quasi-unmixed), Rees valuation, asymptotic Samuel function, dimension
formula, divisorial valuation, Newton polyhedron, analytically unramified, superficial element,
graded Noether normalization. No second owner: the only roadmaps that state these objects are the
base (which lists them as not treated) and users of the words as hypotheses. No pinned declaration
states a target (no Krull domains, ideal integral closure, analytic spread, Rees valuations or
formal equidimensionality in the pinned Mathlib or Tau Ceti). The six repeated definitions have the
same bodies as at the base's head.

**Headlines and padding.** Headline theorems of the README: the valuative criterion (all rings;
Noetherian form; `v̄_I(r) ≥ c`), existence and uniqueness of Rees valuations with the Samuel
function, rationality and asymptotic primes, Ratliff's two theorems on parameter ideals and the
dimension formula theorem, the bounds for `ℓ(I)`, McAdam, Burch, Mori–Nagata, Rees's finiteness
characterisation, Rees's and Böger's multiplicity theorems. All are stated in `Suggested.lean`; the
docstring's claim that none is unstatable is correct. One-tactic probe: no theorem follows from one
library lemma or by unfolding (the weakest, `asymptoticSamuelFunction_eq_top_or_exists_div`, needs
the existence theorem and the threshold form); the definitions are the six repeated ones and eight
that a headline needs. No padding.

**The adversarial pass.** Values computed on each side; "T" true, "F" false.

| Statement | Instances | Values | Result |
|---|---|---|---|
| `mem_idealIntegralClosure_iff_forall_valuationRing` | zero ring; `R = k`, `I = 0`, `r = 1`; `k[x,y]`, `(x²,y²)`, `r = xy`, `r = x` | no `V`, both T; `V = k` gives `1 ∉ 0`, both F; `v(xy) ≥ min(2v(x),2v(y))`, both T; order valuation `1 < 2`, both F | holds |
| Noetherian form | `R = k`, `I = 0`, `r = 1` (the case the book's (3) gets wrong); `k[ε]/(ε²)`, `I = 0`, `r = ε` | `V = k` allowed (Noetherian), both F; every `φ` kills `ε`, both T | holds |
| `natCast_le_asymptoticSamuelFunction_iff` | `c = 0`; `I = R`; `I = 0`, `c = 1`, `r` nilpotent / not; `k[x]`, `(x²)`, `r = x`, `c = 1` | `0 ≤ ·` and `r ∈ R`, T/T; `∞`, T/T; `∞ ≥ 1`, `r ∈ √0` T/T, and `0 ≥ 1`, F/F; `1/2 ≥ 1` F, `x ∉ (x²)` F | holds |
| `idealOrder`, `asymptoticSamuelFunction` | `k[x]`, `(x²)`; `I = R`; nilpotent `x`; `x = 1`, `I` proper | `ord(xⁿ) = ⌊n/2⌋`, sup `1/2`; `∞`; `∞`; `0` | as README |
| `SatisfiesDimensionFormula` | `k ⊆ k[x,y]`, `Q = (x)`; `k[x] ⊆ k[x,x⁻¹]`, `Q = (x−1)` | `1+1 = 0+2`; `1+0 = 1+0` | matches B.3.3 |
| `height_le_…_le_ringKrullDim` | `I = 0`; `I = m`; `(x²,xy)` in `k[[x,y]]`; `I = R` in a field (excluded) | `0 ≤ 0 ≤ d`; `ht m = d = ℓ`; `1 ≤ 2 ≤ 2`; `ℓ = 1 > 0` | holds; properness needed |
| `IsKrullDomain` | field; rank-two valuation ring; `k[t², t³]` | no height-one prime, `Frac = A`, T; `R ≠ R_P`, F; `R_P` not integrally closed, F | determines the notion |
| `isKrullDomain_integralClosure` | field; `k[t²,t³]` | closure `k`; closure `k[t]` | holds |
| `IsFormallyEquidimensional` | `k[[x,y,z]]/(xy,xz)`; `k[[x,y]]/(x²,xy)`; `k[ε]/(ε²)` | dims `2,1`, F; one minimal prime, T; T | as README |
| `isReduced_adicCompletion_iff_…` | field; `k[[x]]`, `S = k((x))` | T/T; T/T | holds |
| `IsReesValuationSet` | `I = R`; `I = 0` in `k[x]`, `S = {ord_x}`; two equivalent valuations in `S`; `(x²,xy)` | `∅` works; works, any DVR does; irredundancy fails, excluded; `{ord_x, ord_m}` from both charts | determines the object up to equivalence |
| `IsReesValuationSet.exists_isEquiv` | `I = 0` in a domain (excluded); `I = R` | two inequivalent sets, hypothesis fails; both empty | holds; hypothesis needed |
| `exists_isReesValuationSet` | zero ideal of a field; `(ε)` in `k[ε]/(ε²)`; `I = 0` in `k[x]`; `I = R` | excluded, and no set exists; excluded, none exists; `{ord_x}`; `∅` | holds; hypothesis needed |
| `…div_le_asymptoticSamuelFunction_iff` | `(x²)` in `k[x]`, `p = 1, q = 2`; `p = 0`; `I = 0`, `x ≠ 0`, `p ≥ 1` | `1/2 ≥ 1/2` T, `2 ≥ 2` T; T/T; `0 ≥ p/q` F, `v(x^q) ≥ ∞` F | holds |
| `asymptoticSamuelFunction_eq_top_or_exists_div` | zero ring; `(x²,xy)`, `x`, `y` | `⊤`; `1/2`, `0` | holds |
| `…setOf_mem_associatedPrimes_eq` | `I = R`; `(x)` in `k[x]`; `(x²,xy)`; `(x+y)` in `k[x,y]/(xy)`; `(x)×(1)` in `k[x]×k[y]` | `∅ = ∅`; `{(x)}`; `{(x),(x,y)}`; `{(x,y)}` both sides; `{(x)×k[y]}` both sides | holds |
| `mem_idealIntegralClosure_of_mul_mem_of_le_height` | `n = 0` (one parameter); unit ideal `(t, t+1)` in `k[t]` | `r x₀` nilpotent ⇒ `r` nilpotent as `x₀` avoids minimal primes; `(tᵐ) : (t+1) = (tᵐ)` | holds |
| `height_eq_of_mem_associatedPrimes_…` | `n = 0`; `m = 0`; unit ideal | `Ass(R/√0)` = minimal primes, height `0`; no associated prime; none | holds |
| `tfae_isUniversallyCatenary_…` | field; `k[x,y]` | all three T | matches B.5.1 |
| McAdam | `I = 0`; Artinian `R`; `(x)` in `k[[x,y]]/(xy)`; `(x+y)` in `k[[x,y,z]]/(xy,xz)` (not f.e.) | T iff `dim R = 0` on both sides; T/T; `m` kills `xⁿ⁻¹` mod `xⁿ`, `ℓ = 1 = dim`; left T, right `1 ≠ 2` | holds; hypothesis needed |
| Burch | `I = 0`, `dim 0`; `(x)` in `k[[x,y]]/(xy)` | `n ≥ 1`; `n ≥ 2` | holds |
| Rees multiplicity | `d = 0`; `(x²,y²) ⊆ m²`, `⊆ (x,y²)`; `(y,z,x²) ⊆ m` in `k[[x,y,z]]/(xy,xz)` | both polynomials constant `λ(A)`, T/T; `4 = 4`, T/T and `4 ≠ 2`, F/F; `1 = 1` but `x ∉ Ī` | holds; hypothesis needed |
| Böger | `I = R`; `I = 0`; `(x²,y²)` in `k[[x,y,z]]`; `(x²,xy) ⊆ (x)` (`ℓ ≠ ht`) | `ℓ = 1 ≠ ∞`, vacuous; T/T; `4 = 4` and `2 ≠ 4`; excluded | holds |
| §10.3 (e), one direction only | `k[x,y,z]_{(x,y,z)}/(yz, z² − x²z)` | `gr = k[x,y,z]/(yz,z²)`, one minimal prime; `R` has components of dimension `2` and `1`; `dim m²/m³ = 4` on both | the converse in the book fails; README correct |
| §6.5 restricted to domains | `k[ε]/(ε²)`, `I = 0` | total ring of fractions `R`, closure `R`; printed formula adds `εtⁿ` | README correct |
| §12.5 (d), flatness step | `k[[x,y]]/(y − f(x))` over `k[x,y]_{(x,y)}` | annihilator `(y−f)R̂` meets `R` in `0`, so the module is not a completion; local criterion gives flatness | README's route sound |
| §6.7 smooth base change | `S = R[X]`; `k[X²,Y²] ⊆ k[X,Y]` (flat, not smooth) | `(IS)‾ = ĪS`; `XY` integral over the extension of a maximal ideal | holds; smoothness needed |

**Order of the build.** Ratliff's theorems in §12.5 are not circular: (a), (b), then (1)⇒(2)⇒(3)
of (c), then (g), (h), then (3)⇒(1), then (d), (e), (f); the route of (g) uses only the first two
implications of (c), and §10.1 (f) uses the dimension formula as a hypothesis.

Source independence: 17 passages compared with 6 sources (12 with huneke-swanson, one each with
temkin-2023-relative-log, lipman-1969, das-roy, lejeune-teissier, stacks-algebra), none shared beyond
what the mathematics forces (longest run five words, in the definition of a Krull domain); largest
share huneke-swanson, 131 of about 155 locators; contents compared with huneke-swanson: independent
(Layers 5, 6, 8, 10 each regroup material of three or more chapters; Layers 7, 9, 11, 12, 13 draw
mainly on Chapters 6, 8, 9, 10, 11 in that order, an order the *Needs:* lines force (§12.2 needs
§§7.1, 7.5, 10.2; §12.7 needs §11.3; §13.2 needs §12.5), with different scope: Layer 12 also holds
§5.4, §9.3 and §§B.4–B.5 of the book, Layer 11 adds the Nagata finiteness of §11.4, Layer 9 reorders
§§8.3–8.5).

Research link: Rests on the README and huneke-swanson: the headline targets are the theorems of
Rees (1961, valuations, multiplicity), Ratliff, McAdam, Burch and Böger as Swanson–Huneke (2006)
present them; Temkin (2023) uses §5.4 (b) for normalized blow-ups, and Das–Roy (2024) and
Kodiyalam–Verma (2025) build on the Rees-algebra closures of Layers 6 and 11.

## Not verifiable

- flenner-manaresi: recorded as uncertified; cited only in the scope list, by its locator.
- The printed page numbers of huneke-swanson: the README cites by theorem number only, so none was
  needed; the numbering is that of the authors' online version, as the reference list says.
- HS Corollary 2.1.13, Corollary 4.6.2 beyond its statement, Proposition 9.1.3, 9.1.4, Lemma 9.3.3,
  Propositions 10.4.4, 10.5.2 and Corollary 8.6.7 were located but their proofs not read; the
  README's statements of them agree with the statements in the text.
- Ownership against the open pull requests whose files this job does not list was checked only
  through the search tool over the heads' README and Lean files, not by reading each roadmap.

## Source issues

- **Error** in huneke-swanson at Theorem 6.8.3 (3) and Proposition 6.8.4, §6.8: the source says discrete valuation rings of rank one suffice in a Noetherian ring; it should be the fields `κ(P)` are also needed (a field with `I = 0`, `r = 1` has none); affects a stated result.
- **Error** in huneke-swanson at Proposition 5.2.4, §5.2: the source says, for any ring, the closure of the Rees algebra in its total ring of fractions is the sum of the `(IⁿR̄)‾tⁿ`; it should be restricted to domains or reduced rings (`k[ε]/(ε²)`, `I = 0`); affects a stated result.
- **Error** in huneke-swanson at Theorem 10.2.2 (1), §10.2: the source says every ideal of a Noetherian ring has a set of Rees valuations; it should be excluded that the ideal lies in a prime both minimal and maximal (zero ideal of a field); affects a stated result.
- **Error** in huneke-swanson at Corollary 10.2.4, §10.2: the source says for every ideal the associated primes of the closures of the powers are the centres of the Rees valuations; it should be for ideals in no minimal prime (`I = 0` in a domain gives `{0}`); affects a stated result.
- **Error** in huneke-swanson at Proposition 10.4.3, §10.4: the source says the residue transcendence degree formula holds for a Rees valuation ring of any ideal; it should be for ideals in no minimal prime (a non-divisorial discrete valuation is a Rees valuation of `0`); affects a stated result.
- **Error** in huneke-swanson at Lemma B.4.6, §B.4: the source says the associated graded ring of a universally catenary local ring is equidimensional if and only if the ring is; it should be only that an equidimensional ring has equidimensional graded ring (`k[x,y,z]_{(x,y,z)}/(yz, z² − x²z)`); affects a stated result.
- **Gap** in huneke-swanson at Lemma B.4.7, §B.4, proof, case `y = 0`: the source says equidimensionality of the completion follows from that of its graded ring by Lemma B.4.6; it should be argued without that false direction, for instance through the dimension formula theorem; affects the proof.
- **Gap** in huneke-swanson at Theorem B.5.2, §B.5, proof, the Claim: the source says every finite module over the completion of `R_P` is the completion of a finite `R_P`-module; it should be proved by the local criterion of flatness (`k[[x,y]]/(y − f(x))` is no such completion); affects the proof.
- **Error** in huneke-swanson at Theorem 8.6.6, §8.6, second paragraph: the source says a reduction with reduction number `n` gives an open set of `l`-generated reductions of number at most `n`; it should be assumed generated by `l` elements (`(x,y)²`, `l = 2`, `n = 0`); affects a stated result.
- **Misprint** in huneke-swanson at Theorem 5.4.6, §5.4, Corollary 8.4.3, §8.4 and Theorem 10.4.2, §10.4: the source says "an ideal `I`"; it should be a proper ideal, respectively a prime containing `I` (the unit ideal has analytic spread one); affects a stated result.
- **Error** in das-roy at Lemma 3.1, second statement: the source says, for any ring, the closure of a multi-Rees algebra in its total ring of fractions is the sum of the closures of the products extended to `R̄`; it should be for domains or reduced rings, as for the one-ideal case; affects nothing.

## For the human reviewers

- **Not tested / scope.** One book, huneke-swanson, carries 131 of about 155 locators; I judged the layer order forced by the dependency lines (see `Source independence:`), which a human may wish to confirm.
- **Licence.** The text of huneke-swanson was read from the operator's copy; `sources.toml` records it as `operator-local` and says the service did not accept the authors' page URL.
- **Licence.** The base roadmap's README (its "Related formal work") says a public Apache-2.0 formalisation has `fibreCone` and `analyticSpread` with the same bodies; `Suggested.lean` here repeats those two definitions from the base.
- **Scope.** The README departs from the book in ten places the authors' errata do not cover (the huneke-swanson entries under Source issues); each was recomputed here, but they are the roadmap's claims against a refereed text.
- **Supplier.** The base, IntegralClosureOfIdealsAndReductions, is an open pull request of another author, neither on main nor in the merge order; this roadmap cannot merge before it.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "fe5345dbda708ed7964bd18048a4515229105749", "job": "RT-IntegralClosureOfIdealsAndReductionsPartII~1b", "model": "fable", "worker": "chris-x29"} -->
