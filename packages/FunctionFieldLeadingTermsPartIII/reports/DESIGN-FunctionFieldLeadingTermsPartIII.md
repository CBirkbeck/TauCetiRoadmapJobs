# DESIGN-FunctionFieldLeadingTermsPartIII

## What the design covers

`packages/FunctionFieldLeadingTermsPartIII/design/README.md` (three layers, eleven numbered sections) and
`packages/FunctionFieldLeadingTermsPartIII/design/plan.json` (42 targets with flattened clause ids
`1.1a` … `3.12c`, 43 tests, one planned supplier addition). `design.validate_plan` returns `[]`;
`design_summary` reads "3 layers, 11 targets, 43 tests, 1 gap (1 for suppliers)".

- Layer 1, lengths at one finite level: 1.1 probe pairs, the probe length, reduction, Kummer levels,
  probes from levels, the top degree and the shear (filed §1(a)–(g)); 1.2 run complexes, profiles, nets,
  scores, the shift and the tame score (§2); 1.3 stabilisation, torsion layers, determinants and deep
  bases (§3).
- Layer 2, windows of overconvergent Laurent matrices at the characteristic: 2.4 precision and Gauss
  bounds (§4); 2.5 windows and Fredholm polynomials (§5); 2.6 Dwork's trace formula in finite form,
  Teichmüller sums, matching and the cross estimate (§6); 2.7 twisted Lang rows, squares and window scores
  (§7); 2.8 the horizon and the determinant theorem at `p` (§8).
- Layer 3, readouts and the input over the torus: 3.9 single levels and readouts (§9); 3.10 the input over
  the torus under twelve classes (§10); 3.12 the same with the classes their homes prove discharged (new).
  Filed §11 is the README's section on provenance; the id 11 is not used, as in Parts I and II of the
  family.
- One planned addition to PadicDifferentialEquationsAndRigidCohomology at the end of its Layer RD.6:
  Dwork's trace formula for Laurent polynomials in `n` variables (filed in §6 with home §RD.6.6); 2.6(a)
  is its case `n = 1`.
- Summary: the end goal as filed (finite `Ш` and the formula for abelian varieties over global function
  fields, stated in DivisorClassesOnSurfacesOverFiniteFields given named inputs, reached through
  FunctionFieldLeadingTermsPartIV and TransferToTheTorus).

No `Suggested.lean` is written at the design stage; the README's Conventions say which statements the
package's Lean file can carry.

## Inputs and supplier status

The filed text is the revised text of board issue #45412 (the operator's note on the design issue: known
theory cited at its owner, nothing renumbered); where the triage differs, the filed text is followed. The
triage predates the revision in one point: it says no addition is filed, while the revised §6 files one
(PadicDifferentialEquationsAndRigidCohomology, home §RD.6.6). The triage's G1–G3 are carried as 3.12 and
as the addition's `n`-variable form with the sharp bound.

Supplier READMEs read, by state:

| Supplier | State on the board | Read at |
|---|---|---|
| FunctionFieldLeadingTerms | design submitted, under review (round 2), not in ORDER | its design PR head bfb00ce |
| FunctionFieldLeadingTermsPartII | design submitted, under review, not in ORDER | its design PR head 24ea1ac |
| TransferToTheTorus | triage only; its design job is held by the operator (filed text under revision) | `packages/TransferToTheTorus/target.md` (ids 1.1–1.6 = filed `§1(a)–(f)`) |
| CrystalsAndSyntomicWindows, PartIII, PartIV | designs accepted, ORDER 556, 558, 559 | board main |
| CrystalsAndSyntomicWindowsPartV, PartVII | designs submitted, not in ORDER | design PR heads 60889a5, 2ec52f7 |
| CrystalsAndSyntomicWindowsPartVI | package (ORDER 560) | branch chris-x23/PKG-CrystalsAndSyntomicWindowsPartVI |
| AbelianDualityAndLiftingPartII, NeronModelsAndHeights, NeronModelsAndHeightsPartII, AbelianDualityOnTori | designs accepted, ORDER 553–555, 561 | board main |
| DivisorClassesOnSurfacesOverFiniteFieldsPartIII, DivisorClassesOnSurfacesOverFiniteFields | open roadmap PRs, ORDER 550, 549 | `roadmaps show` at their heads |
| PadicDifferentialEquationsAndRigidCohomology, AbelianSchemesAndArithmeticModuli | main | content checkout |

Every cited section and clause was read at those copies (the section check on a clone carrying the twelve
supplier READMEs confirms that every id except TransferToTheTorus's exists; below).

## Filed text

| Filed section | Where in the roadmap | Status |
|---|---|---|
| Scope, statuses, Notation | Summary, How to read the build, Conventions (Numbering, family suppliers, Statuses) | reworded |
| Conventions (lengths, primary parts, fibre and sign, Kummer complex, frames, `T_v`, probe value, inverse cost, fractions) | Conventions | reworded; fibres, frames and cups cited at CrystalsAndSyntomicWindowsPartVI §§0.8, 1.1; inverse cost and the square lemma cited at FunctionFieldLeadingTerms §3.10; fractions at TransferToTheTorus §1.2 and FunctionFieldLeadingTerms §§1.1–1.3 |
| Classes | 3.10 (the list of twelve), Conventions (Statuses) | reworded; "the class on `Ш` of DIV-III §3(b)" follows its text to DivisorClassesOnSurfacesOverFiniteFieldsPartIII §2.3 (the class ShaOpen at the PR head), clause (a) used |
| §1(a)–(c) | 1.1(a)–(c) | reworded |
| §1(d)–(f) | 1.1(d)–(f) | reworded; `X/n` written `X ⫽ n` (CrystalsAndSyntomicWindowsPartVI's notation) |
| §1(g) | 1.1(g) | reworded |
| §2(a)–(c) | 1.2(a)–(c) | reworded |
| §3(a)–(d) | 1.3(a)–(d) | reworded; bases modulo torsion cited at NeronModelsAndHeightsPartII §3.3(d) |
| §4(a)–(e) | 2.4(a)–(e) | reworded; Gauss bounds given a compatibility with Mathlib `Polynomial.gaussNorm` |
| §5(a)–(e) | 2.5(a)–(e) | reworded; `win M` cited at CrystalsAndSyntomicWindows §1.1(k) |
| §6(a) | 2.6(a) | reworded (hypothesis `c < M` as filed) |
| §6 Addition (home §RD.6.6) | planned section at the end of PadicDifferentialEquationsAndRigidCohomology Layer RD.6 (Exact supplier contracts; plan gap `dwork-trace-laurent-windows`) | reworded; clause (i) states `M > c` as filed and the route's `c < (q − 1)M` beside it |
| §6(b)–(d) | 2.6(b)–(d) | reworded |
| §7(a)–(c) | 2.7(a)–(c) | reworded; squares at CrystalsAndSyntomicWindowsPartVI §2.3(b) (filed "§3(b)"), the slot rule and WinCmp at §3.6(d) (filed "§6(b), §6(d)") |
| §8(a), (b) | 2.8(a), (b) | reworded |
| §9(a)–(e) | 3.9(a)–(e) | reworded; splittings at AbelianDualityOnTori §2.6(b) (filed "DAS I §6(b)") |
| §10 | 3.10 | reworded; the filed ids mapped as in the Conventions (TransferToTheTorus §§1.1–1.5; FunctionFieldLeadingTerms §§1.3, 1.5, 3.10, 5.16, 5.20; FunctionFieldLeadingTermsPartII §§3.9, 4.13; CrystalsAndSyntomicWindowsPartIV §3.4; PartV §2.2; PartVI §§1.1, 3.6, 3.7; PartVII §§1.1, 3.7; AbelianDualityAndLiftingPartII §§1.2, 3.5; NeronModelsAndHeights §3.4; NeronModelsAndHeightsPartII §§1.1, 3.3; DivisorClassesOnSurfacesOverFiniteFieldsPartIII §2.3); "Part IV §§9, 10" and "TransferToTheTorus §1(f)" kept in prose (consumer, and a section 3.10 does not use) |
| §11 | section "Provenance: the formal library and the manuscript" | moved (to the provenance section, as Parts I and II place their manuscript sections); DivisorClassesOnSurfacesOverFiniteFields §5.3 cited in prose; Part IV's ids written as what it plans |
| Why it matters (end goal) | Summary, first two sentences | reworded |
| Known sources | References, `sources.toml` | same keys (OAI26lib, OAI26TCD, KT03) plus Dwo62 |

## Beyond the filed text

- 3.12, the input over the torus from the theorems of its suppliers: (a) without the class of the sign,
  for `|a|`; (b) given only the crystalline trace identity; (c) given that and the class of the sign. 3.10
  follows from (c); the filed 3.10 stays as filed.
- The addition's clause (i) also under `c < (q − 1)·M`, with a sharpness remark (numerically checked,
  below).
- The compatibility of Gauss bounds with Mathlib's `Polynomial.gaussNorm` (2.4(b)).
- Citations added where the filed text uses an object without naming its owner: CrystalsAndSyntomicWindows
  §1.1(b) (the PID) and (k) (windows) and (l) (the matrix `E`), TransferToTheTorus §1.2 (leads),
  CrystalsAndSyntomicWindowsPartVI §0.8 (fibres, exchange of fibres), Tau Ceti's mapping-cocone API.
- Checks in every section (43 in the plan), among them the constant elliptic curve check of 3.10 (the
  predicted value `1/p` is the lead of FunctionFieldLeadingTerms §1.5's Check).
- Dwo62 §2 (pp. 19–20) as the classical counterpart of the window truncations of 2.5.

## Doubts about the filed text

- *§6(a)*: the hypothesis `c < M` is stronger than the route needs (`c < (q − 1)·M`). Carried as filed;
  the addition states the sharp form beside it.
- *§1(b)*: `4t < m` is stronger than the two inequalities the route uses (`2t < m`, `3t ≤ m`). Carried as
  filed; a Check records it.
- *§8(a)*: the horizon `v(L(z_m))` would be the junk value `0` if `L(z_m) = 0`; the route's second step
  shows `L(z_m) ≠ 0` for the `m` in question. No departure; said in the route.
- *Stale ids (plain slips, corrected)*: "DIV-III §3(b)" → DivisorClassesOnSurfacesOverFiniteFieldsPartIII
  §2.3, clause (a); "CSW VI §§3(b), 6(b), 6(d), 7(e)" → §§2.3(b), 3.6(b), 3.6(d), 3.7(e); "CSW IV §4" →
  §3.4; "CSW V §2" → §2.2; "CSW VII §§1(h), 7(e)" → §§1.1(h), 3.7(e); "ADL-II §§2(e), 5(e)" → §§1.2(e),
  3.5(e); "NH I §4(c)" → NeronModelsAndHeights §3.4(c); "NH II §§1, 3" → §§1.1, 3.3; "DAS I §6(b)" →
  AbelianDualityOnTori §2.6(b); "Part I §N" → FunctionFieldLeadingTerms section with minor id `N`; "Part
  II §N" likewise. Each is the filed citation followed to the id its home's README carries.
- *TransferToTheTorus*: the filed citations `§1(a), (c)–(e)` are kept (as §§1.1, 1.3–1.5, with §1.2 for
  leads). That roadmap has a triage only and its design is held by the operator, so these five citations
  cannot yet be resolved; moving its objects here would make TransferToTheTorus, which supplies Parts I
  and II, cite this part (a cycle), and its ownership is filed.
- *Statuses*: the T2 statuses of §§1(d)–(f), 6(b), 9(a), 10 are carried. I opened the cited declarations
  of the formal library (list below); every one has the shape the filing describes.

## Adversarial pass

| Statement | Instances tried | Values computed | Result, change |
|---|---|---|---|
| Conventions, `len_ℓ` | `ℤ/12`; infinite `ℤ` | `len_2 = 2`, `len_3 = 1`; `Nat.card ℤ = 0` gives `len = 0` | as stated |
| Conventions, fibre sign | `f : 0 → ℤ`; `X = ℤ`, `X ⫽ n` | `δ(1) = −1`; `H⁰ = 0`, `H¹ = ℤ/n` | witness added |
| 1.1(a) probe pair | `G = ℤ/ℓ^6`, `A = G[ℓ^5]`, `β = ℓ·` vs `β = id` | `ker β = ℓ^4 A = A ∩ ℓ^5 G`; `id` has kernel `0` while `ι(ℓ^4 a) ∈ ℓ^5 G` | Check |
| 1.1(b) probe length | same, `m = 5`, `t = 1`, `M = ℓ·` | `len ker M = 1 ≤ t`; `6 = 5 + 1` | Check |
| 1.1(b) side conditions | `m = 3, t = 1`; `m = 2, t = 1` | `5 < 6`, `5 ≥ 5`; `4 < 4` false, `3 ≥ 4` false | Check; doubt recorded |
| 1.1(c) reduction | `G = ℤ/ℓ^3`, `m = 2` | `len A = 2 = m`, `len G = 3` | negative control |
| 1.1(d) Kummer levels | `X = ℤ`, `a·b = c` | `0 → ℤ/a → ℤ/c → ℤ/b → 0` exact; degreewise `ℤ →id ℤ →2 ℤ` not exact | Checks |
| 1.1(d) `a·H(X ⫽ a) = 0` | `X = ℤ` | `a·ℤ/a = 0`; `X ⫽ 1` acyclic | as stated |
| 1.1(e) probes | `X = ℤ`, `2m ≤ n`; `m = 2`, `n = 3` | `ι = ℓ^(n−m)`, `β = 0` works; `ι(1) = ℓ ∉ ℓ^2·ℤ/ℓ^3` | Check |
| 1.1(g) shear | componentwise | `S∘d` and `d′∘S` agree: `g x₁ − nΦx₁ = g′x₁`, `n x₂ − g y₁ + d y₂` both sides; `+Φy₁` gives twist `1 − n` | Check |
| 1.2(a) score | `ar = 0`, `geo = ℤ`, `Φ = id` | net of `R_k` is `min(m, k)`; score `m` | Check |
| 1.2(c) tame score | same frame | twist `−ℓ^m` on `ℤ/ℓ^(m²)`: kernel length `m`; `len H² = m = m + 0` | Check |
| 1.3(a) stabilisation | `T = S = ℤ/ℓ^a`, `a ≤ t`; `ℚ_ℓ/ℤ_ℓ` | `a = 0 − 0 + a`; trigger fails (`m > t`) | Checks |
| 1.3(c) change of basis | `ℤ ⊕ ℤ/2`, `h = 2ac` | `D = 2` for `(1,0)` and `(1,1)` | Check |
| 1.3(d) deep basis | `B = ℓℤ ⊂ ℤ`, `Q = ℤ/ℓ` | `δ = 1 ≤ 1`; `v(ℓ) = 0 + 1` | Check |
| 2.4(a) precision | `x = p`, `y = p²`, `x − y` | `v(x − y) = 1 = v(x)` | as stated |
| 2.4(c) integration | `(1 − p⁵X, 1)`, `d = 2`; `(1 − pX, 1)`, `d = 2` | `5 ≥ 2`; `1 < 2` with `gh_1` of precision `1 < 5` | Checks |
| 2.4(c) constant term | any fraction | coefficient `1` forces `C ≤ 0` | recorded in Check |
| 2.4(d) | `A = (0)`, `w = 1` | `det = 1`, bound `0 ≠ 1` | negative control |
| 2.4(e) | `A = (p²)`, `w = 2`, `r = 2` | cost `2` (`B = 1`), no cost `1` | Check |
| 2.5(a) window matrix | `p = 2`, `V = T`, `M = 2` | entries at `(1,0)`, `(−1,−1)` | Check |
| 2.5(c) Fredholm bound | same, `u = 1`, `1/2` | `1 − X` bound `−1`; `1 − X/2` bound `−2`; `floorCost = −60` | Check |
| 2.5(c) entry precision | `|a − p b′|` | `≥ 2bπ(b′) − |a| > b(2π(b′) − π(a) − 1)`; `π(b′) − 3 ≥ δ(b′)` in both cases (`−3 ≥ −4`, `1 ≥ 0`) | recomputed |
| 2.5(d) column relation | `V = P·diag(1,p)` vs `P·diag(p,1)`, `u = 1/p` | `e = (1,0)`, `diag = (p,1)` vs `e = (0,1)`, `diag = (1,p)`; `u = 1` would need `e = (0,−1)` | Check |
| 2.5(e) horizontal cost | cap | `δ + e + π(y) − π(x) ≤ 0 + 1 + ⌊M/b⌋ = r` | recomputed |
| 2.6(a), addition | random `2 × 2` Laurent matrices, coefficients in `[−3, 3]`, `q^d − 1` complex roots of unity | `(q,d,c,M) = (2,1,1,2)`: `5 = 5`; `(2,2,1,2)`: `51 = 51`; `(2,3,1,2)`: `−539 = −539`; `(3,2,2,2)`: `304 = 304`; `(2,3,2,3)`: `−266 = −266`; `(3,3,1,1)` (`c = M`, `c < (q−1)M`): `−208 = −208` | holds; sharp bound confirmed |
| addition, boundary | `q = 2`, `c = M = 2` (`c = (q−1)M`), three seeds | `15 ≠ −9`, `36 ≠ 30`, `30 ≠ 6` | fails at the boundary: `c < (q−1)M` is needed |
| 2.6(a) monomial | `V = T`, `q = 2`, `d = 2` | `tr(A²) = 1`; `Σ t³ = 3 = 3·1` | Check |
| 2.6(b) Teichmüller sums | `𝔽_4` | sums `3`/`0`; modulo `2`: `1 = −1`/`0` = `FiniteField.sum_pow_units` | Check |
| 2.6(b) moments | `V = 1` | trace `p^d − 1`; `L = (1 − X/p, 1 − X)`: `gh_d = 1 − p^(−d)` | Check |
| 2.6(c) matching | `V = 1`, that `L` | `(p^d − 1)·1 − p^d(1 − p^(−d)) = 0` | Check |
| 2.6(d) cross | ghost identity | `p^d(p^d−1)gh_d(ρ)` = `−[(p^d−1)T_M − p^d g] + p^d[(p^d−1)T_N − p^d g]`, both expanded to `−(p^d−1)T_M + p^d(p^d−1)T_N − p^d(p^d−1)g`; `v_3(72) = 2` | recomputed |
| 2.7(a)/(c) twisted Lang rows | `α` with `a_W(α) = z_mα` | `α t − z_mφ_W(α t) = α(t − φ_W t)`; `φ_W(α) = z_m⁻¹α` | Check |
| 2.7(b) square | `A = (p)`, `C = (1)`, `u = p`, `v = id`, `k ≥ 2` | net `1 − 0 = v(p) − v(1)` | Check |
| 2.7(c) empty | `I = ∅` | slots `0`, horizon `0`, score `0` | Check |
| 2.8(a) inequalities | `β = ⌊m²/64⌋`, `m = 8` | `β = 1`, `21 > 5`, `32 ≥ 7`; general `5β < 21β ≤ ⌊m²/3⌋`, `6β + 1 ≤ 32β ≤ ⌊m²/2⌋` | Check |
| 2.8(a) step | `x = p·z_m` | `fred(V,N,1)(p z) ≡ 1 mod p`; `fred(V,N,p⁻¹)(pz) = fred(V,N,1)(z)` | recomputed |
| 2.8(b) weight | `H = m = g = 1` | `(2·1 − 1)·1 = 1`, window `{0}` | Check |
| 2.8(b) `g = 0` | empty `I` | `L` cross-equal to `1`, score `0` | Check |
| 2.8(b) matching range | `H ≥ 2(c + 1)` | `⌊Hm²/2⌋ ≥ (c + 1)m² > c m²` | recomputed |
| 3.9(a) | exponent | `4(c + 2t) ≤ 12t < m` | Check |
| 3.9(b) | `m = 1`, `m = 2` | vacuous (`1 < m` fails; no `t` with `12t < 2 ≤ ...`) | Check |
| 3.9(d) | `r = 1`, `n = 25` | `12·50 = 600 < 625` | Check |
| 3.9(e) | `X = Y = S = 0`; `⊕_ℓ ℤ/ℓ` | `a = dν`; no `q` with `v_ℓ(q) = 1` for all `ℓ` | Checks |
| 3.10 exponent | `ℓ = p`, `ℓ ≠ p` | `(2Hm² − 1)g` cancels at `p`, absent elsewhere | Check |
| 3.10 constant curve | `E × 𝕋_p`; `y² = x³ − x` over `𝔽_3` | rank `0`, `d = 1`, `Ш = 0`, `vol = #E²/p` (`16/3`), torsion `#E` twice: value `1/p` = lead of `(1 − (a/p)X + X²/p, 1 − aX + pX²)` | Check; consistent with FunctionFieldLeadingTerms §1.5 |
| 3.10 zero family | `A = 0` | lead `(0, 1)`, `vol = 1`, formula `1 = 1` | Example |
| 3.12(a) sign | `a`, `−a` | `v_ℓ|a| = v_ℓ a`; readouts identical | Check |
| 3.12(b) homes | each class | the theorem cited at its home exists and is stated with no class argument (CrystalsAndSyntomicWindowsPartIII §1.1, PartIV §3.4(h), PartVI §3.7(g), PartVII §3.7(e), AbelianDualityAndLiftingPartII §§1.2(e), 3.9, FunctionFieldLeadingTermsPartII §§3.12(b), 4.21(b), FunctionFieldLeadingTerms §§2.7(e), 4.23(d), 5.20(c), DivisorClassesOnSurfacesOverFiniteFieldsPartIII §2.3(a)); CrystalsAndSyntomicWindowsPartV §2.2(e) keeps six inputs, so it stays a hypothesis | as stated |

Context and generality: no statement here has a Lean signature yet; the README's generality follows the
filed statements (abelian groups in Layer 1, `ℚ_p` and `ℤ_p` in Layer 2, the torus over `𝔽_p` in 3.10).
2.4–2.5 stay over `ℚ_p` (the integration step uses `v(j) ≤ j`, false over a ramified extension of large
absolute ramification).

## Notions moved down

None.

## Proposed Part IIs

- A general form of the crystalline trace identity in CrystalsAndSyntomicWindowsPartV, discharging its six
  inputs from their homes ((FP) NeronModelsAndHeightsPartII §1.6, (Det) AbelianSchemesAndArithmeticModuli
  §§A6.1, A6.10, A6.11 read on the family's groups, (Isog) AbelianDualityAndLifting §2.3, (AS)
  CrystalsAndSyntomicWindows §3.4, (UV) AbelianDualityAndLiftingPartII §1.2(e), (Mod)
  AbelianDualityAndLiftingPartII §3.9). With it, 3.12(b) would need no class.

## Gaps (planned additions)

| Slug | Supplier | Section | Needed by |
|---|---|---|---|
| `dwork-trace-laurent-windows` | PadicDifferentialEquationsAndRigidCohomology | Layer RD.6: Traces, conductors, Fourier transform and weights (a new section at its end; the filing names §RD.6.6, which defines Dwork operators, as its home) | 2.6(a), 2.6(c) |

On the Needs line of 2.6 it is cited as `PadicDifferentialEquationsAndRigidCohomology Layer RD.6 (its
section on Dwork's trace formula for Laurent polynomials, which this roadmap adds at the end of that
layer)`, which the section check accepts.

## Ownership and overlaps

- `roadmaps overlaps FunctionFieldLeadingTermsPartIII`: "No roadmap FunctionFieldLeadingTermsPartIII on main
  or in an open roadmap pull request" (nothing changes this roadmap; no second copy).
- `roadmaps grep -i --readme-only` over main and the open heads: "Dwork's trace formula|Dwork trace
  formula" and "inversion cost|inverse cost" have no match; "window matri|probe pair|Gauss bound" and
  "Teichmüller (sum|moment|trace)" match only unrelated text (Gauss boundaries of Berkovich discs, Gauss
  bounds of restricted series, Teichmüller sums of inertial types). The finite trace formula on windows has
  no owner, so the filed addition to PadicDifferentialEquationsAndRigidCohomology stands.
- Within the family: inversion cost and the square lemma are FunctionFieldLeadingTerms §3.10's; fibres,
  frames and cups CrystalsAndSyntomicWindowsPartVI's (§§0.8, 1.1); the window set and its multiplication
  rule CrystalsAndSyntomicWindows §1.1(k) (2.5 cites it and owns only window matrices of coefficient
  families and their Fredholm polynomials). Tau Ceti's `CochainComplex.bockstein` is the quotient model for
  torsion-free complexes, cited for comparison only.
- Consumers: FunctionFieldLeadingTermsPartIV's triage maps "Part III §10" to 3.10 (prose); TransferToTheTorus
  names this part in prose.

## Sources

- Read: OAI26lib (the cached files of LeadingCoefficient, DworkTrace, LFunctions/KT and L,
  CompactSupportDuality/Splits, Heights/Reg and RegAPI, SelmerComplexes/Frame, Assembly, at commit 25d68c0;
  every declaration named in the README was opened there, e.g. `OAI26lib` extraction lines 63–73 of
  Probe.lean for Probes.length, 170–198 of Level.lean for level, 82–103 of ReadScore.lean, 28–69 of
  BirchSwinnertonDyer.lean, 89–133 of KatoTrihan.lean, 120–125 of Horizon.lean, 42–49 of
  Determinants.lean, 97–134 of Window.lean); OAI26TCD (p. 2, p. 63, pp. 69–70 checked); Dwo62 (Numdam,
  certified, §2, pp. 19–20, added to `sources.toml`).
- Settled, not requested: KT03 (uncertified, cited by the manuscript's locator).
- Could not read: B. Dwork, *On the rationality of the zeta function of an algebraic variety*, Amer. J.
  Math. 82 (1960), the classical source of the trace formula for Laurent polynomials; the service found no
  legal copy (JSTOR landing page in no licence class). The fact is left with the citation it has (the
  planned section with its full route, and PadicDifferentialEquationsAndRigidCohomology §§RD.6.23 and
  RD.6.26 as counterparts); no request was written. Kedlaya's *Fourier transforms and p-adic "Weil II"*
  (arXiv) and Serre's 1962 paper (Numdam) were opened and do not state the finite identity, so neither is
  cited.
- `needs-references.toml`: not written. `sources check`: 0 problems.
- The statements new with the formal library (and so with this roadmap) are the finite-level calculus of
  Layers 1–3: probe pairs, Kummer-level probes, scores, the window bounds, matching and the readouts; the
  classical inputs are cited to Mathlib, to the family's roadmaps and to Dwo62.

## Dependency check output

    candidate: FunctionFieldLeadingTermsPartIII is not in the merge order yet; checked as if placed after AbelianDualityOnTori (the intake inserts it when its design is accepted)
    depcheck: 169 roadmaps, 1038 edges, 0 problem(s)

No UPWARD or CYCLE line. (The counts drift between runs with the open-head index; an earlier run read
179 roadmaps and 1076 edges, also 0 problems.) The family suppliers that are not in the merge order
(FunctionFieldLeadingTerms, FunctionFieldLeadingTermsPartII, TransferToTheTorus,
CrystalsAndSyntomicWindowsPartV, CrystalsAndSyntomicWindowsPartVII) must be admitted before this roadmap.

## Section check output

On the content checkout: 63 findings, all `UNRESOLVED: … <Supplier> §<id>: no roadmap has that name` for
the family's board-only suppliers: FunctionFieldLeadingTerms 17, CrystalsAndSyntomicWindowsPartVI 14,
TransferToTheTorus 5, CrystalsAndSyntomicWindows 5, AbelianDualityAndLiftingPartII 4,
FunctionFieldLeadingTermsPartII 4, CrystalsAndSyntomicWindowsPartVII 3, NeronModelsAndHeightsPartII 3,
CrystalsAndSyntomicWindowsPartIV 2, CrystalsAndSyntomicWindowsPartV 2, AbelianDualityOnTori 2,
CrystalsAndSyntomicWindowsPartIII 1, NeronModelsAndHeights 1. Every citation of a roadmap on main resolves
(PadicDifferentialEquationsAndRigidCohomology §§RD.6.5, RD.6.6 and the Layer RD.6 form of the planned
section), and DivisorClassesOnSurfacesOverFiniteFieldsPartIII resolves at its head (#8864 at f01f9a3).
No CYCLE, HELD, NO-NEEDS or UNSECTIONED line.

    sections: 63 finding(s) against eb0509922b87 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Sequencing proof: on a `git clone --shared` of the content checkout with the READMEs of the twelve family
designs committed beside this one (CrystalsAndSyntomicWindows, PartIII, PartIV, PartV, PartVI (package),
PartVII, AbelianDualityAndLiftingPartII, NeronModelsAndHeights, NeronModelsAndHeightsPartII,
AbelianDualityOnTori, FunctionFieldLeadingTerms, FunctionFieldLeadingTermsPartII), the check gives 5
findings, all the TransferToTheTorus citations of 3.10 (§§1.1–1.5), and still no CYCLE:

    sections: 5 finding(s) against f9aaf00e2389 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

These are sequencing findings: they clear as the designs are admitted to the merge order; the
TransferToTheTorus ones wait for its design, held by the operator.

## Other checks

- Design-lane README scans (`scan_latex`, `scan_tex_residue`, `scan_pr_numbers`, `scan_process_residue`,
  `scan_private_paths`, `scan_layer_ids`, `scan_target_ids`, `scan_long_fences`): 0 hits each. No code span
  is split across lines.
- `roadmaps resolve`: cross-roadmap citations found nowhere are exactly the board-only family suppliers;
  Lean names found nowhere: none. Every backticked Mathlib and Tau Ceti name was checked at the pins
  (Mathlib 9a422c5, Tau Ceti f98bd9c), e.g. `Module.Basis.det` (not `Basis.det`),
  `AddCommGroup.primaryComponent` and `AddCommGroup.torsion` (additive forms in GroupTheory/Torsion.lean),
  `Submodule.natAbs_det_basis_change` (LinearAlgebra/FreeModule/Finite/CardQuotient.lean),
  `Polynomial.gaussNorm` with `Polynomial.gaussNorm_mul` (RingTheory/Polynomial/GaussNorm.lean),
  `Padic.valuation_ratCast`, `HomotopyCategory.mappingConeCompTriangleh_distinguished`, and the Tau Ceti
  `CochainComplex.mappingCocone.relativeCoordinates`, `.mapOfHomotopy`, `.acyclic_mappingCocone_id`.
- `design.validate_plan`: `[]`.

## Suspicious passages

None found in the filed text, the triage, the supplier READMEs or the fetched sources.
