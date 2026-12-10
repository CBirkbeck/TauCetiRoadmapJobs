# Review of LocalGaloisDeformationRings (pull request #5289 at a20f6c9)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 55 changed lines since `e63e000`. I checked the three added sections (6.36, 6.37, 8.20) against LLHLM23, LLHL19, LLHLM18, BHHMS23 and GHLS17 at every locator they give. I also recomputed the transformation law, the Hodge-bound criterion and the Checks, resolved every cited section of FiniteFlatGroupsAndIntegralPadicHodgeTheory on `main` and at this head, checked the added list lines against the consumer, ran the dependency check and elaborated the unchanged `Suggested.lean`. There are two findings. First, 8.20 (Theorem D of Gee–Herzig–Liu–Savitt) has only a global proof. Its inputs (potential diagonalisability, potential automorphy, algebraic modular forms on unitary groups) belong to roadmaps that come after this one and consume it, so 8.20 cannot be supplied here. Second, 6.37 calls itself Kisin's theorem, but its *Needs:* line leaves out the supplier sections that state Kisin's criterion. There are also four small corrections (one on untouched text) and one format note; nothing is left for a human to decide.

## R01 (P2) — 8.20 cannot be proved inside this roadmap: its route rests on global theorems owned only by later roadmaps that consume this one

An implementer of 8.20 has nothing here to build on. Its *Needs:* line (line 4065) lists only 3.1 and 3.4. Its route (line 4063), however, "globalizes `r̄` by potential automorphy and passes between the two weights in spaces of algebraic modular forms on a unitary group", after invoking potential diagonalisability of crystalline representations of extended Fontaine–Laffaille weight. The statement itself also uses `σ(τ)` for `GL_n` in Emerton–Gee's normalisation, and no cited section provides it.

The source confirms that the route cannot be made local. GHLS17 proves Theorem 3.1.5 (p. 21) with the potential diagonalisability theorem of Gao–Liu, the globalisation built before its Lemma 3.1.1 (BLGGT potential automorphy), the non-vanishing of `S_{λ,τ}(U, ℤ̄_p)_𝔪` and local–global compatibility at `p`. GHLS17 itself says (p. 4) that Theorem D seems well beyond anything integral `p`-adic Hodge theory proves directly.

The supply direction rules out citing those inputs here. This roadmap is 94th in the merge order. Potential diagonalisability (Layer 1), definite unitary groups with their algebraic modular forms (Layer 3) and automorphy lifting (Layer 5) belong to PotentialAutomorphyInfrastructurePartII, which is 306th and cites this roadmap more than a hundred times; this README's downstream-consumers line (line 4088) names it as a consumer. This README says the same: Layer 8's preamble (line 3850) and its Dependencies (line 4077) put global lifting and automorphy roadmaps downstream of this layer. On `main`, no roadmap earlier than this one owns potential automorphy for `GL_n`.

Repair: state Theorem D where its inputs can be cited. One home is PotentialAutomorphyInfrastructurePartII, at the end of the layer that applies its Layers 1, 3 and 5; it also uses `HT(ε) = −1`, as GHLS17 does. The other is the consumer, LocalGaloisDeformationRingsPartII §5.6 (387th), which can cite those layers. Then remove from this README §8.20, the §8.20 clause of the downstream-consumers line (line 4090) and the GHLS17 reference entry (line 4194).

## R02 (P2) — 6.37's *Needs:* line omits the supplier sections that state the Kisin criterion it extends

A reader who follows 6.37's dependencies does not reach the theorem the section generalises. Line 3740 calls 6.37 "Kisin's theorem with tame descent data", but its *Needs:* line (line 3746) cites only FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.4.1 and R07.4.6. §R07.4.1 gives `λ` and `N_∇`. §R07.4.6 gives Kisin's equivalence `D ↦ 𝓜(D)` between effective filtered `(φ, N)`-modules and `(φ, N_∇)`-modules over `𝒪`, and says nothing about which Kisin modules come from `G_K`-representations.

Two other sections of that roadmap state what is used. The criterion itself (a Kisin module lies in the essential image iff `N_∇` preserves `𝔐 ⊗ 𝒪`; Kisin 2006, Corollary 1.3.15) is §R07.4.10. The full faithfulness of restriction to `G_{K∞}` (Kisin 2006, Corollary 2.1.14), which makes "is the restriction to `G_{K∞}` of a potentially crystalline representation" a well-posed condition, is §R07.4.14. LLHLM23's proof of Theorem 7.1.1 (p. 97) uses exactly these two results. For the inertial type it also identifies `D_pst` with `(𝔐/u′𝔐)[1/p]`, which is the descent-data dictionary of §R07.4.28.

Repair: add FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.4.10 and R07.4.14 (and §R07.4.28 for the type) to 6.37's *Needs:* line and to the Dependencies sentence at line 3760.

## C01 — 6.36 does not say which convention its `τ(s,μ+η)` uses, and the source it restates uses another product for `s_τ`

Line 3719 sets `s_τ=s₀s_{f−1}⋯s₁`, which is the element of LLHL19 Definition 2.2.1 (p. 10) and BHHMS23 §2.3 (p. 14). LLHLM23, whose §5.1 the section restates (Definitions 5.1.1–5.1.6), labels the embeddings the other way and defines `s_τ = s₀s₁⋯s_{f−1}` for its own `τ(s,μ+η)` (Example 2.4.1, p. 33; Remark 5.1.7, pp. 75–76). The two products can have different orders. For `n = 3`, `f = 3` and `s = ((2 3), (1 2), (1 2 3))`, one is the identity and the other a 3-cycle, so `r` becomes 1 or 3 and `K′`, `L′` and `Δ′` change with it.

One clause would fix this: "with `τ(s,μ+η)` as in BHHMS23 Definition 2.3.1; in LLHLM23's labelling the same element is `s₀s₁⋯s_{f−1}`". It would also choose between BHHMS23's and LLHL19's definitions, which BHHMS23 Remark 2.3.2 says are not literally compatible.

## C02 — 8.20 calls `σ(τ)` "the" representation given by inertial local Langlands; its source says it need not be unique

Line 4061 says "`σ(τ)` is the smooth irreducible representation of `GL_n(𝒪_K)` attached to `τ`". GHLS17 §1.2.1 (p. 5) says such a `σ(τ)` is not necessarily unique and fixes one. Writing "a" and saying that a choice is fixed, as the source does, would make the sentence true; Theorem D is proved for that choice.

## C03 — 8.20 keeps its source's convention `HT(ε) = −1`, against this README's rule for such sources

Conventions (line 35) fix `HT(ε)=+1` and ask that labelled weights taken from `HT(ε)=−1` sources be negated. 8.20 instead switches convention inside the target (line 4061), while its *Needs:* line cites 3.1 and 3.4, which use `+1`. Read against 3.4, the "potentially crystalline lift of type `(λ,τ)`" in 8.20 is a point of the fixed-type ring whose `κ`-labelled weights are `−(λ_{κ,i}+n−i)`. Either restate 8.20 with negated weights, or add one sentence saying which 3.4 ring its lift is a point of. This holds wherever 8.20 ends up after R01.

## C04 — Untouched text: README.md, §§0.2 and 0.4 and Layer 0's Dependencies: the dependency lines do not name the two suppliers of the general-base period sentences

Lines 1187–1189 take the period rings from PadicPeriodRings §§6.1–6.3 and 7.3 and the potentially semistable periods from NoncommutativeAndEquivariantIwasawa §F.6.4. Lines 1260–1261 take field coefficients from NoncommutativeAndEquivariantIwasawa §F.6.1. Neither roadmap appears in the *Needs:* line of 0.2 (line 1202) or of 0.4 (line 1286), or in Layer 0's Dependencies (line 1297). Adding them there would make the dependency lines agree with the text. This is the previous review's small correction, still unrepaired; it lies outside this pull request's change.

## N01 — 6.36 uses `𝔽` for the residue field of `𝒪` and `k` for that of `K`, while Conventions call the residue field of `𝒪` `k`

`𝔽` is defined nowhere in this README, and "an étale `φ`-module over `k((v))⊗𝔽`" (line 3723) reads oddly against Conventions (line 27). A clause in 6.36 naming both fields would fix it; 8.20 has the same clash ("residue field `k`" of `K`, line 4061).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| 6.36 transformation law | `β₁=β₂D` | `φ(φ*β₁)=β₂^{(j′+1)}D^{(j′+1)}C₁=β₂^{(j′+1)}C₂φ(D^{(j′)})`, so `C₂=D^{(j′+1)}C₁φ(D^{(j′)})⁻¹`; README the same; LLHLM23 Prop. 5.1.8 with index shifted by one | Pass |
| 6.36 order of `s_τ` | `n=3,f=3`, `s=((23),(12),(123))` | `s₀s₁s₂=1` (order 1); `s₀s₂s₁` a 3-cycle (order 3); LLHL19, BHHMS23 use the second, LLHLM23 the first | C01 |
| 6.36 criterion at `𝒪′`-points | `λ_j=(1,0)`: `diag(v+p,1)`, `(v+p)·1₂`; `λ=(2,1,0)` | `det=(v+p)`·unit: in; `det=(v+p)²`: out, divisors `(1,1)≰(1,0)`; for `(2,1,0)`: 2×2 minors ⇔ `P²A⁻¹` integral, `det=x*P³` = LLHLM18 Prop. 4.18 | Pass |
| 6.36 reduced-`R` route | `R=𝒪[[x]]` | `(v+p)∣f` ⇔ `f(−p)=0`, detected in `∏𝒪′`; `u` unit ⇔ `u(0)∉𝔪_R` ⇔ unit at a point | Pass |
| 6.36 Check 1 | `n=1`, `(v+p)²` | `|λ|=2`: in; `λ=(1)`: quotient `v+p`, constant term `p`, not a unit: out | Pass |
| 6.36 degenerate cases | `h=0`; `n=1` | `h=0`: `φ` iso, only `λ=0`; `n=1`: no minors with `i<n`, determinant alone | Pass |
| BHHMS23 p. 19 minors-only criterion | `(v+p)²·1₂`, `h=3`, `λ_j=(3,0)` | minors: `(v+p)⁰`, `(v+p)⁴` divisible by `(v+p)³`; Hodge type `(2,2)`, sum 4≠3 | Source error; 6.36 correct |
| 6.37 Frobenius rule | `f(u′)` | `N_∇φf=−pu′^pλf′(u′^p)`, `λ=(E/p)φ(λ)` ⇒ `=E·φ(N_∇f)`; R07.4.6 `(p/c₀)E`, `c₀=p` | Pass |
| 6.37 Check | `h=0,1` | `λ^{1−h}∈{λ,1}⊂𝒪^rig`; LLHLM23 Prop. 7.1.3 gives `λ^{1−h}` bound | Pass |
| 6.37 supplier inputs | R07.4.6 vs R07.4.10, R07.4.14 | R07.4.6: `D↔𝓜(D)`; criterion is R07.4.10; restriction full faithfulness R07.4.14 | R02 |
| 8.20 range of `p, n` | `p=2,3,5`; `n=1,2,p` | extended FL needs `n≤p`; `p≠n` ⇒ `n<p`; `n≥2` ⇒ `p` odd, `p∤2n`; `p=2` ⇒ `n=1` | Pass |
| 8.20 statement vs GHLS17 | Thm D, §1.2.2–1.2.4 | weights `λ_{κ,i}+n−i`, `ε` weight `−1`, lift of `a`, extended FL `≤p−n`: all match | Pass |
| 8.20 `σ(τ)` | GHLS17 §1.2.1 | source: not necessarily unique; README: "the" | C02 |
| 8.20 sign vs Conventions | `n=1`, `λ=(1)` | 8.20: weight `1` (`ε⁻¹`-type); README convention: weight `−1` for the same lift | C03 |
| 8.20 route ownership | merge order | this roadmap 94; PotentialAutomorphyInfrastructurePartII 306, cites this roadmap | R01 |
| Line 3760 | Needs of 6.36, 6.37 | `{R07.4.2,.5,.36,.39}∪{R07.4.1,.6}` = listed set | Pass (R02 adds) |
| Line 4090 | consumer at this head | 6.36 in Layers 1, 2, 4, 5, 7 (lines 112–641); 6.37 in 2.1, 2.2, 5.7; 8.20 in 5.6 | Pass |
| Headlines (unchanged) | elaboration | three `sorry` warnings, lines 64, 103, 124 | Pass |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.36 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.2 | yes (main, head) | yes: Kisin modules of finite `E`-height | |
| 6.36 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.5 | yes | yes: étale `φ`-modules and `G_{K∞}` | |
| 6.36 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.36 | yes | yes: Kisin modules with coefficients | Kisin 2009 hypotheses |
| 6.36 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.39 | yes | yes: finite-coefficient realization | |
| 6.37 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.1 | yes | yes: `λ`, `N_∇`, applied to `L′/K′`, `E(u′)=u′^{e′}+p` | |
| 6.37 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.6 | yes | in part: the equivalence, not the criterion | R02 |
| 8.20 | none outside this roadmap (3.1, 3.4) | — | global inputs unowned | R01 |
| line 4090 | LocalGaloisDeformationRingsPartII Layers 1, 2, 4, 5, 7 | yes | yes | |

- **Previous review.** It read another pull request's text and raised no finding. Its small correction (0.2 and 0.4) is not repaired and lies in untouched text: C04.
- **Source locators checked against the text (18):** LLHLM23 Defs. 5.1.1, 5.1.3, 5.1.6 (pp. 74–75), Prop. 5.1.8 (p. 76), §5.3 (p. 83), §5.5 (p. 88), Thm. 7.1.1 (p. 97), Prop. 7.1.3 (pp. 98–99); LLHL19 Def. 2.2.1 (p. 10); BHHMS23 Defs. 2.3.1, 2.3.3 (pp. 14–15), §3.1.1 (pp. 18–19), §3.1.2 and Prop. 3.1.7 (p. 20); LLHLM18 Prop. 4.18 (p. 41); GHLS17 §1.2 (pp. 4–6), Thm. D (p. 4), Thm. 3.1.5 (p. 21). All are correct. Of the fifteen sampled targets none lies in changed text; 1.2 and 3.1, cited by 6.36, state what is used.
- **Cross-roadmap citations resolved:** FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.4.1, .2, .5, .6, .10, .14, .28, .36, .39 on `main` (45dc7df) and at this head; LocalGaloisDeformationRingsPartII lines 112–774; PotentialAutomorphyInfrastructurePartII Layers 1, 3, 5 on `main`.
- **Record.** The change has 55 insertions and 0 deletions: three sections, one Dependencies sentence, one downstream-consumers sentence and four reference entries. Nothing is removed or renumbered, 6.36–6.37 follow 6.35 and 8.20 follows 8.19, and there is no record line, gap token or HTML comment in the added text.
- **Dependency check:** `depcheck: 28 roadmaps, 135 edges, 0 problem(s)`; no UPWARD or CYCLE line (8.20's global inputs are uncited, which is why the check sees no edge: R01).
- **Automatic checks and elaboration:** all checks passed. `lake env lean` on the unchanged `Suggested.lean` gives three `sorry` warnings and nothing else. The module docstring already lists Kisin modules with tame descent and Layer 8 nonemptiness as not statable at the pins. Nothing has changed outside the pull request's own roadmap folders.
- **The pull request's text:** the table row and the notes on §§6.36, 6.37 and 8.20 (including "whose proof is global" and the determinant remark against LocalGaloisDeformationRingsPartII §1.1) match this head.
- **Not repeated** (incremental review): the one-tactic probe, the signature comparison and the downstream-use check; no declaration changed.

Overlap check: read PotentialAutomorphyInfrastructurePartII, LocalGaloisDeformationRingsPartII, GlobalGaloisDeformations, GL2ModularityLifting, PotentialModularityAndCompatibleSystems. Kisin modules with tame descent in rank `n` and the monodromy criterion belong to this roadmap (6.9, 6.36, 6.37), and LocalGaloisDeformationRingsPartII consumes them. FiniteFlatGroupsAndIntegralPadicHodgeTheory owns only strongly divisible modules with descent (§§R07.4.31–R07.4.35), which are a different object. The global inputs of GHLS17 Theorem D belong to PotentialAutomorphyInfrastructurePartII (R01). No open pull request drops an id cited here; the open pull requests that touch this pull request's folders conflict only in other roadmaps' READMEs. The 30 open roadmap pull requests listed for ownership are on unrelated subjects.

Source independence: changed passages only; 3 passages compared with 5 sources (LLHLM23, BHHMS23, GHLS17, LLHL19, LLHLM18). The longest shared run is 9 words ("is regular of Hodge type … and has inertial type", "the ring of integers of a finite extension"), and 6.37's statement shares the clauses the theorem forces with LLHLM23 Thm. 7.1.1; none copied. The largest share of the added locators is LLHLM23, 8 of 18. No layer is added, removed or reordered, so the contents were not compared.

Research link: the roadmap builds the local deformation rings that modularity lifting and patching use, after Kisin's potentially semistable rings (2008) and Le–Le Hung–Levin–Morra's local models (2023). The added sections supply Breuil–Herzig–Hu–Morra–Schraen's Gelfand–Kirillov dimension work (2023) through LocalGaloisDeformationRingsPartII. This rests on the README's summary and its Sources lines.

## Not verifiable

- none

## Source issues

- **Error** in BHHMS23 at §3.1.1, p. 19: the source characterizes membership of `Y^{≤λ,τ}(R)`, for flat `p`-adically complete Noetherian local `R`, by divisibility of the `i×i` minors of `A^{(j)}` alone; it should also require `det A^{(j)} = (v+p)^{|λ_j|}` times a unit, as LLHLM18 Prop. 4.18 does (`(v+p)²·1₂` passes for `λ_j=(3,0)`); affects a stated result.

## For the human reviewers

- none
