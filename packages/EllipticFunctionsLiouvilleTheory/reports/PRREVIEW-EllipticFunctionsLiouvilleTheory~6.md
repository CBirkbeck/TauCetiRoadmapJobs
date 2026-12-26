# Review of EllipticFunctionsLiouvilleTheory (pull request #9292 at 74095c6)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 65 changed lines since `19d1e78`. The four added identities and their Lean signature pass the checks, but the proof route falsely evaluates a raw meromorphic function at a removable singularity; one P2 finding asks it to evaluate the continuation instead. The added section, its prerequisites, numerical Checks, consumer entry and preservation of existing material were checked; elaboration and the automatic checks pass. Two small corrections about inherited text and one format note remain from the preceding review; no additional decision is left for the human reviewers.

## R01 (P2) — The raw function F − G does not have value zero at zero

The evaluation used to determine the constant is false under this roadmap's explicit junk-value conventions. In the proof route of §4.5, `TauCetiRoadmap/EllipticFunctionsLiouvilleTheory/README.md`, line 667, the assertion “constant by §2.1, and `0` at `0`” concerns the functions defined in lines 661–662. At the pins, `PeriodPair.weierstrassP_zero` and `PeriodPair.derivWeierstrassP_zero` (`Mathlib/Analysis/SpecialFunctions/Elliptic/Weierstrass.lean`, lines 503 and 580), and `PeriodPair.weierstrassZeta_zero` (`TauCeti/Analysis/SpecialFunctions/Elliptic/Weierstrass/Zeta.lean`, line 155), give
`F(0) − G(0) = −℘′(w)/(2℘(w))`, not zero. Both this equality and its nonvanishing when `℘(w)` and `℘′(w)` are nonzero were verified in Lean. For the section's lattice `τ = 0.3 + 1.1i` and `w = 0.13 + 0.21i`, the value is approximately `2.31510303 − 3.37820455i`. Independently, its Laurent expansion as `w → 0` starts with `1/w`, so it is not identically zero.

Replace that clause by: “The removable continuation of `F − G` is entire and elliptic, hence constant by §2.1; its value at `0` is `0` by the displayed Laurent expansions.” This repairs the route without changing the theorem or its signature.

## C01 — Untouched text: the module docstring's claim that the pins lack Weierstrass σ remains out of date

In `TauCetiRoadmap/EllipticFunctionsLiouvilleTheory/Suggested.lean`, lines 31–33, “the pinned libraries, which have no Weierstrass `σ`” still explains why the §3.2 product formula is absent. `PeriodPair.weierstrassSigma` already has its canonical-product body in `TauCeti/Analysis/SpecialFunctions/Elliptic/Weierstrass/Sigma.lean`, line 84, and its logarithmic derivative is identified with ζ at line 206. The new §4.5 itself uses this API. Previous C01 is not repaired. A separate update of the inherited text should correct the stated reason and reassess the product-formula signature against this carrier.

## C02 — Untouched text: the two addition targets of §4.3 restate pinned Tau Ceti theorems

`TauCetiRoadmap/EllipticFunctionsLiouvilleTheory/Suggested.lean`, lines 278–294, still admits `weierstrassP_add` and `derivWeierstrassP_add`. The pinned declarations `PeriodPair.weierstrassP_add` and `PeriodPair.derivWeierstrassP_add` in `TauCeti/Analysis/SpecialFunctions/Elliptic/AdditionTheorem.lean`, lines 307 and 317, have the same hypotheses and conclusions, so each restatement closes with `exact` and that declaration. Previous C02 is not repaired. In a separate pull request, retain the readable §4.3 statements, name their implementations on an `*In Tau Ceti:*` line, and remove their admitted restatements.

## N01 — The supplier-contract list still omits the additional library inputs of §4.5

Previous N01 is not repaired: `TauCetiRoadmap/EllipticFunctionsLiouvilleTheory/README.md`, lines 800–855, has no entries for `PeriodPair.weierstrassZeta_add`, `PeriodPair.deriv_derivWeierstrassP`, `PeriodPair.weierstrassSigma_two_mul` or `PeriodPair.logDeriv_weierstrassSigma`. Adding an entry would make the contracts agree with the already explicit *Needs:* line at 677–681.

## Verified sound

The preceding review at this same head had no blocking findings. Its C01, C02 and N01 remain as recorded above. The new finding is about the raw value, not the Laurent constant term checked in that review.

In the table, `a = 0.23 + 0.17i`, `b = −0.31 + 0.42i`, `t = 0.13 + 0.21i`, and `Λ = ℤ + ℤ(0.3 + 1.1i)`. Numerical values were recomputed from a 20-term Jacobi theta series and its analytic derivatives; they are rounded checks, not proofs. The raw-value equality and nonvanishing implication were also elaborated as proved Lean examples.

| statement | instances tried | left value | right value | result / change |
|---|---|---|---|---|
| §4.5 slope definition and first identity | `z=a, w=b`; `m=−3.93902319+4.44999076i` | `41.32386229+77.60411716i` | `41.32386229+77.60411716i` | agrees |
| §4.5 second identity | `z=a, w=b` | `−3.03363592−0.38893956i` | `−3.03363592−0.38893956i` | agrees |
| §4.5 third identity | `z=a, w=b` | `−8.83109129−12.81394072i` | `−8.83109129−12.81394072i` | agrees; opposite sign fails |
| §4.5 fourth identity and second Check | `z=a, w=b` | `−725.48809990−490.40810287i` | `−725.48809990−490.40810287i` | agrees |
| First identity at a tangent | `z=w=t` | `0` | `m·0=0` | agrees |
| Second identity at a tangent | `z=w=t` | `−3.29351174−2.79239955i` | `−3.29351174−2.79239955i` | agrees |
| Third identity at a tangent | `z=w=t` | `15.32014574+9.42693864i` | `15.32014574+9.42693864i` | agrees |
| Fourth identity at a tangent | `z=w=t` | `−959.99978842+1297.94209929i` | `m℘′(t)=−959.99978842+1297.94209929i` | agrees |
| Tangent slope and first Check | `z=w=t` | `m=−6.02297100+10.49672881i` | `℘″(t)/℘′(t)=−6.02297100+10.49672881i` | omitting 2 gives `−3.01148550+5.24836441i` |
| Lattice-shifted tangent | `z=t+1, w=t` | first difference `0`; `m=−6.02297100+10.49672881i` | same slope and three remaining tangent values above | agrees |
| Half-period allowed in a chord | `z=a, w=1/2` | `℘(z+w)=4.51611206+8.30573701i` | `m²/4−℘(z)−℘(w)=4.51611206+8.30573701i` | all four identities agree |
| Order-three tangent | `z=w=1/3` | `℘(2/3)=9.83285762+0.11200983i` | `m²/4−2℘(1/3)=9.83285762+0.11200983i` | all four identities agree |
| Half-period exclusion, third Check | `z=w=1/2` | `z+w=1∈Λ`; `℘′(w)=0` | `℘″(w)≈195.76022179−2.96611625i≠0` | vertical tangent; excluded |
| Necessity of excluding lattice arguments | `z=0, w=t` | `℘′(0)−℘′(t)=−132.50395319−15.42693199i` | `m(℘(0)−℘(t))=0`, since `m=0` | correctly excluded |
| Route: periodicity of F and G | `z=a` and `a+1`, `w=b` | both at `a`: `−1.96951160+2.22499538i` | both at `a+1`: `−1.96951160+2.22499538i` | quasi-periods cancel |
| Route: Laurent coefficients at zero | fixed `w=t` | F coefficients of `z⁻¹,1,z`: `−1,0,−℘(t)` | G coefficients: `−1,0,−℘(t)` | continuation's value is zero |
| Route: residue at −w | `2w∉Λ` | F residue `1` | G residue `−℘′(w)/(−℘′(w))=1` | agrees |
| Route: residue at −w | `w=1/2`, `2w∈Λ` | F residue `1` | numerator `℘″(w)h`, denominator `℘″(w)h²`: residue `1` | agrees; double zero accounted for |
| Route: regularity at w | `w=t`, `2w∉Λ` | G removable value `℘″(t)/(2℘′(t))` | F value `−3.01148550+5.24836441i` | same value |
| Route: differentiate the first identity | `z=a,w=b` | `F′=℘(a)−℘(a+b)=6.59916154−10.72964081i` | product rule gives the fourth identity's value above | factor 2 retained |
| Alternative route: σ duplication | `z=t` | `σ(2t)=0.24872991+0.43112023i` | `−℘′(t)σ(t)⁴=0.24872991+0.43112023i` | agrees |
| Alternative route: logarithmic derivative | `z=t` | `2ζ(2t)=2.62443342−3.24647531i` | `℘″(t)/℘′(t)+4ζ(t)=2.62443342−3.24647531i` | agrees |
| R01: raw evaluation at zero | `w=t`; also symbolic Lean proof | `F(0)−G(0)=2.31510303−3.37820455i` | claimed `0`; actual `−℘′(w)/(2℘(w))` | false; evaluate continuation |
| Lean generality | elaborated `@weierstrassZeta_chord_law` | `L,z,w,m; hz,hw,hzw,hm`; four equalities | README: arbitrary lattice, same three exclusions and slope | identical; no lost hypothesis |
| Added consumer entry | EllipticCurveEnvironments §§2.4(c), 2.7(b) | 2.4 lists `2.1,3.1,4.3,4.5`; 2.7 lists `2.1` | exactly the entry's section list | true; no reverse dependency |
| C01: missing-carrier assertion | pinned σ definition | canonical product at `Sigma.lean:84` | docstring says no σ | inherited stale assertion |
| C02: repeated addition targets | pinned theorem signatures | `hz,hw,℘(z)≠℘(w)` and both addition expressions | identical admitted signatures | inherited redundancy |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.5 | §2.1, this roadmap | yes | pole-free elliptic functions are constant off a discrete set | distinguish their continuation from raw values |
| 4.5 | §3.1, this roadmap | yes | ζ, its principal parts, derivative and quasi-periods | supplied by the pinned ζ API |
| 4.5 | §4.3, this roadmap | yes | distinct-abscissa addition laws | tangent extension is the new work |
| 4.5 | Mathlib and Tau Ceti declarations in lines 677–681 | yes | all seven named declarations have the stated generality | no other-roadmap prerequisite in the added section |

Headline inventory: Liouville's three theorems, Abel's condition and theorem, Hermite decomposition, rational representation by ℘ and ℘′, algebraic relations and addition, and the torus function field are inherited. The new headline is precisely the four-part ζ chord law; all four clauses occur in `Suggested.lean`. A one-tactic `simp_all` probe leaves its four mathematical conclusions unresolved; it is neither a definition restatement nor a library theorem with identical hypotheses.

Downstream use: EllipticCurveEnvironments §2.4(c), 5 clauses: `Λ_τ` → pinned `UpperHalfPlane.periodPair`; three excluded lattice memberships → §4.5 `hz,hw,hzw`; theta-logarithmic slope → consumer §2.4(c)'s `L−ζ=αw`, whose three-term difference is zero; four chord identities → §4.5; replacement of ℘″ by `6℘²−g₂/2` → `PeriodPair.deriv_derivWeierstrassP`. Its §2.7(b) uses §2.1 on an entire lattice-periodic function. This checks the added consumer entry, not the consumer roadmap as a whole.

- Sources: six equations read in [DLMF §23.10](https://dlmf.nist.gov/23.10), (23.10.1), (23.10.2), (23.10.5), (23.10.7), (23.10.9), (23.10.10); four declarations read in OAI26lib TR/Fay.lean at 25d68c0. The added section uses an internal derivation, with no new textbook locator.
- Pinned libraries: Mathlib 9a422c5 and Tau Ceti f98bd9c3; seven *Needs:* declarations opened, including `Weierstrass/Addition.lean:153,275`, `Weierstrass/Zeta.lean:125,193`, `Weierstrass/Sigma.lean:206`, `AdditionTheorem.lean:122`; also the zero-value lemmas and the §4.3 addition signatures cited above.
- Cross-roadmap checks: both added consumer references resolved at this head; the new section has zero cross-roadmap supplier edges. The three internal prerequisites and their uses were read directly.
- Record and scope of edits: 65 insertions, zero deletions; no existing id, heading, statement or declaration removed; no change outside the two named roadmap folders; no fingerprint transition; `metadata.toml` has `core = true`.
- Automatic checks: every worker check passed, including the targeted build and supplier-gap check. Independent output: `depcheck: 168 roadmaps, 946 edges, 0 problem(s)`; `sections: 0 finding(s) against 19d1e784e0d3 (CYCLE, UNRESOLVED and HELD block)`.
- Lean: original file elaborated with exit 0 and 29 `sorry` warnings only; all 34 declarations were checked with `#check @name` in one copy, with no errors or missing binders in the addition; the raw-value equality and nonvanishing probes elaborate without admissions.
- Pull-request text: the supplier-addition paragraph accurately names §4.5, its appended declaration and the consumer entry. The other named folder is authorized scope; no additional correction to the description is needed for this folder.
- Filed text: none found.

Overlap check: read SpecialFunctionsJacobiElliptic, SpecialFunctionsTheta and SpecialFunctionsLame on main and at #6810, plus ZerosOfLFunctions at #3027 and #6810. Jacobi functions belong to SpecialFunctionsJacobiElliptic, theta functions to SpecialFunctionsTheta, Lamé equations to SpecialFunctionsLame, and analytic L-function zeros to ZerosOfLFunctions; none owns the added general ζ chord law. Mathlib owns ℘, Tau Ceti owns ζ and the distinct-abscissa formulas; §4.5 adds the tangent-inclusive conjunction. Searches of open roadmaps, main and board packages found the addition's own EllipticCurveEnvironments package, not a second owner. The supplier README in #6810 equals the merge-base README; no conflicting addition or dropped id was found.

Source independence: changed passages only — 9 passages compared with 4 texts: DLMF §23.10, pinned Tau Ceti `AdditionTheorem.lean` and `Weierstrass/Addition.lean`, and OAI26lib TR/Fay.lean. Shared material is mathematical formulas, not copied prose. The added passages have zero external-source locators, so no source has a largest locator share there. Arrangement comparison is inapplicable: no layer was added, removed or reordered. OAI26lib's four separate declarations use a theta logarithmic derivative and `stdPair τ`; the addition has different names and binders, arbitrary `PeriodPair`, and native ζ. The preceding licence observation does not establish copied expression.

Research link: The README places this lattice-side theory beneath ModularCurvesPartII's elliptic-curve uniformization and the Jacobi and Lamé roadmaps. The added chord-and-tangent formula also supplies EllipticCurveEnvironments §2.4(c). Whittaker–Watson (1927), Ch. XX, is the classical source named by the README and by DLMF §23.10; the connection rests on those explicit statements of use.

Scope: mainstream mathematics — the headlines are textbook theorems (Whittaker–Watson, CUP 1927; Lang, Springer GTM 112, 1987; Freitag–Busam, Springer 2009, as the README cites them). The added §4.5 is the ζ and ℘ addition and duplication theorems, DLMF §23.10, (23.10.1), (23.10.2), (23.10.7), (23.10.9), read at dlmf.nist.gov (NIST).

## Not verifiable

- Textbook locators in the unchanged sampled §§1.1–4.4 were not re-certified; this review checks the addition and reads those sections as its context, rather than reviewing the accepted roadmap again.
- Automated LeanSearch near-matches were unavailable because of HTTP 429; the added object's duplication check used the pinned source files and roadmap searches directly.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- none
