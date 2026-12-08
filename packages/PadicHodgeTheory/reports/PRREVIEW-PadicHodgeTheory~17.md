# Review of PadicHodgeTheory (pull request #4656 at 2a76a4a)

**Verdict:** needs changes

**Summary.** An incremental re-review of the 6 lines changed since `5ae1938`. The cycle of the previous R02 is repaired: PadicPeriodRings §5.5 now states and proves the injectivity of `K⊗_(K₀)B_st→B_dR` with its transcendence argument, and §0.5 here imports it; the two rewritten passages agree with the supplier and with Brinon–Conrad at their locators. One finding remains, untouched by this change: §2.5 still defines the relative crystalline localization by inverting "all nonzero" local Tate periods, which is not the same as inverting a basis period on a cover with a profinite factor. Two small corrections (one carried, one new) and one format note do not block; nothing new is left for a human to decide.

## R01 (P2) — In §2.5, inverting every nonzero local Tate period is not equivalent to inverting a local basis period

The paragraph of §2.5 (README line 475) says: "On a pro-étale cover trivializing it, invert all nonzero local Tate periods, equivalently any local basis period." Over a field this is right, because every nonzero rational period is `a·t` with `a∈ℚ_pˣ`. On the pro-étale site it is not, and an implementer who follows the first clause builds a different sheaf from `𝔹_cris⁺[1/t]`, which the next paragraph of the same section uses.

Take a trivializing object `Ũ` with basis `ε`, the profinite set `S={0}∪{1/n}` and `U=Ũ×S`. Sections of the Tate module over `U` include `a·ε` for continuous `a:S→ℤ_p`; take `a(1/n)=pⁿ`, `a(0)=0` (continuous, since `pⁿ→0`). The period `a·t` is a nonzero section. Its restriction to the fibre `Ũ×{0}` is `0`, and `𝔹_cris⁺(Ũ)[1/t]` is not the zero ring, so `a·t` is not a unit of `𝔹_cris⁺(U)[1/t]`, nor of its restriction to any cover of `U` (some member meets that fibre). Inverting `a·t` therefore kills the sections over `Ũ×{0}`, while inverting `t` does not. With `a` nowhere zero, `a:S→ℚ_pˣ` is continuous with continuous inverse, `a·t` is a unit multiple of `t`, and the equivalence holds.

The smallest change: "invert the local periods that are nowhere zero, that is, local generators of the rational Tate local system; equivalently any local basis period." PadicPeriodRings §5.1's relative sentence gives no wording of its own to import, so the condition has to be stated here, where the sheaf is owned.

## C01 — Four citations still describe the supplier's old split between a finite-`K` core and a general-base extension

§0.1 (line 39) reads "Import Ax–Sen, almost descent, the cyclotomic normalized traces `R_n` and Tate–Sen cohomology from PadicPeriodRings §§1.1–1.9, 3.1–3.3; use its §§2.1–2.8 for the general-perfect-residue and character extensions"; lines 97, 257 and 1527 say the same of §§2.1–2.8. At this head the supplier's Layer 1 is already over an arbitrary perfect residue field, its Layer 2 holds the comparison with Mathlib's `ℂ_p` (§2.1), completed unramified descent (§2.5) and the character criterion (§2.8), and §§3.1–3.3 are the de Rham rings, which supply none of Ax–Sen, traces or Tate–Sen. The supplier-contract paragraph of this README (line 1515) already has it right. Text that would be right for line 39: "from PadicPeriodRings §§1.1–1.9, at its general perfect-residue base; use its §2.8 for the character criterion and §2.1 for the comparison with Mathlib's `ℂ_p`".

## C02 — The "supplied branch interface" that §0.5 now compares with is written in the supplier with the `log_K` that only §0.5 constructs

The rewritten paragraph of §0.5 (line 215) constructs `log_K:K̄ˣ→K̄` and then says "Compare the logarithm extension just constructed with that supplied branch interface." PadicPeriodRings §5.5 names its branches only through that same symbol ("For the branch `log_K(p)=0`", "`u_π↦log_dR([π^♭]/π)+log_K(π)`") and constructs `log_K` nowhere, so a reader cannot tell what the supplied interface is independently of this section. No cycle of substance results: a branch there needs only the constant `c=log_K(p)∈K`, and `log_K(π)` for `π∈K` is determined by `c` and the unit logarithm of `K` (`π^e=p·v` with `v` a unit gives `log_K(π)=(c+log v)/e`). A clause here would settle it: "the supplied branch is the constant `c=log_K(p)∈K`; the comparison is that the supplier's image of `u_π` equals `log_dR([π^♭]/π)+log_K(π)` for the extension with `log_K(p)=c`".

## N01 — Two slips of form

In §3.3 (line 608) "BC §§6.1, Example 6.3.1" has a doubled section sign before a single section. In §0.4 (line 114) `ACris` and `BCrisPlus` are in code font, but neither is declared in the pinned Tau Ceti or in this folder's `Suggested.lean`: they are names PadicPeriodRings §§4.3 and 5.1 propose, and saying so lets a reader tell a proposal from a declaration.

## Questions for the author

- §3.1 (line 577) imports "the stable-line invertibility criterion from PadicPeriodRings §7.2" and keeps the classification of stable period lines (`P×t^i`, and `P₀×t^i` inside `B_st`) as a target here. In Brinon–Conrad the unit statement for `B_cris` is proved by exactly that classification (Prop. 9.1.6, pp. 131–132). PadicPeriodRings §7.2 names no route for the unit statement, so I could not tell whether the supplier proves the classification on the way, in which case the target here is a second statement of it. Which is intended?

## Previous findings

- R01 — not repaired: line 475 unchanged, "invert all nonzero local Tate periods, equivalently any local basis period". Raised again as R01.
- R02 — repaired: line 223 now reads "Import the transcendence … the injectivity of `K⊗_{K₀}B_st→B_dR` and its associated-graded map from PadicPeriodRings §5.5"; the supplier's §5.5 states and proves them, needing only its §§1.9, 2.8, 3.1–3.3, 5.1–5.4. The repair leaves C02.
- C01 — not repaired: lines 39, 97, 257, 1527 unchanged. Carried as C01.
- N01 — not repaired: lines 608 and 114 unchanged. Carried as N01.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| §0.5 (line 223): import of `K⊗_(K₀)B_st→B_dR` injective, transcendence over `Frac(K⊗B_cris)`, graded map | supplier §5.5 at this head; BC Thm 9.2.10; `K=K₀`; `K/K₀` ramified | §5.5 states plus and rational maps, transcendence, graded injection; BC proves over `Frac(B_cris)`; `K/K₀` finite ⇒ algebraic, transcendence persists | holds; owner is the supplier |
| §0.5 (line 215): formula `u↦log_dR([p^♭]/p)`, sign | first two terms of `log(1+ξ/p)`, `ξ=[p^♭]−p` | `ξ/p−ξ²/(2p²)`; mod `Fil²` it is `+ξ/p`; agrees with Check line 219, line 253 and supplier's Check | consistent |
| §0.5 (line 215): branch change and image independence | `x=q=p`; `c'−c∈K₀`; `c'−c∈K∖K₀` | shift `v_p(x)(c'−c)/v_p(q)=c'−c`; `B_cris[ℓ+c]=B_cris[ℓ]` iff `c∈K∩B_cris=K₀`; `K⊗B_st` image always equal | holds as stated (BC p.143) |
| §0.5: monodromy against the supplier's `u_π` | `π^e=p·v`, `u=e·u_π+λ(v^♭)` | `N(u)=−1` ⇒ `N(u_π)=−1/e`; supplier §5.5 and line 207 both give `−1/e_K` | consistent |
| Supply direction of the new import | supplier §5.5 route and its Needs; supplier §7.1, §7.3 | §5.5 uses §§1.9, 2.8, 3.3 only, not Layer 7 nor this roadmap; §7.3 consumes §5.5 | no cycle |
| §2.5 (line 475): invert all nonzero local Tate periods ⇔ invert a basis period | `U=Ũ×S`, `S={0}∪{1/n}`, `a(1/n)=pⁿ`, `a(0)=0`; `a` nowhere zero | `a·t≠0`, restricts to `0` on `Ũ×{0}`, not a unit of `𝔹_cris⁺(U)[1/t]`; nowhere-zero `a` gives a unit | fails as written: R01 |

The rows for untouched statements stand as in the previous review, of `5ae1938`.

Overlap check: read FiniteFlatGroupsAndIntegralPadicHodgeTheory, PhiGammaModulesAndIwasawaCohomology, CohomologyComparisons; the rational predicates and implications are owned by PadicPeriodRings §7.3; the tensor injectivity `K⊗_(K₀)B_st→B_dR` is now owned by PadicPeriodRings §5.5 alone and imported here (§0.5) and by BreuilKisinModules (its citations of §§5.4–5.5); the associated-graded comparison for `B_max`/`B_cris` stays with §0.5 here, as the supplier's §5.2 says; nothing else shared.

Dependency check output: `depcheck: 47 roadmaps, 222 edges, 0 problem(s)`; no UPWARD or CYCLE line.

Source independence: changed passages only; 2 passages compared with 1 source (Brinon–Conrad, Lemma 9.2.6 and Theorem 9.2.10 with the text before it), none shared; largest share BC, about 33 of the README's locators, FO next with about 30 and not readable; contents not compared, since no layer is added, removed or reordered.

Research link: The README's summary and sources place the roadmap in Fontaine's period-ring theory and the comparison theorems: Scholze's de Rham comparison for rigid spaces, the crystalline and semistable comparisons (Tsuji; Colmez–Nizioł), Colmez–Fontaine's weakly admissible ⇒ admissible, and Coleman–Iovita's criterion for good reduction of abelian varieties. Rests on the README.

- Source locators checked against the text: 3, all in the changed passages (BC Lemma 9.2.6, printed pp. 139–140, `Ano` lines 5882–5898; BC Theorem 9.2.10, p. 143, line 6044; the image-independence remark, p. 143, lines 6036–6043); all support the text. The seeded sample falls in no changed passage.
- Library declarations opened: none new; no Lean changed.
- Cross-roadmap citations resolved: PadicPeriodRings §§5.2, 5.4, 5.5, 7.1, 7.3 and its scope paragraph reread at this head; BreuilKisinModules' citations of the embedding point at PadicPeriodRings §§5.4–5.5.
- Merge base against head: 10 layers at both, no heading removed or added, no Lean declaration changed.
- Automatic checks: all passed on this head; elaboration of `Suggested.lean` exits 0 with `sorry` (line 70) the only warning.
- Changes outside the folder since `5ae1938`: PadicPeriodRings only (§5.5, one sentence of §7.1, the scope paragraph), a folder this pull request itself revises.
- Pull request text: read against this head; its last two paragraphs state the change of owner and the import in §0.5; no sentence contradicted.

## Not verifiable

- Fontaine–Ouyang, *Theory of p-adic Galois representations* (Prop. 6.11, Lemma 6.12, Thm. 6.14, equation (6.9) in the changed passages): no legal copy found through the sources service; its locators were not checked.
- Fontaine, *Le corps des périodes p-adiques*, §§4.3.2–4.3.3, which the supplier's new §5.5 cites for the transcendence argument: not read; it is that folder's review.

## Source issues

- **Misprint** in BC at the proof of Lemma 9.2.13, printed p. 145: the source says the filtration structure is on `K⊗_{K₀}B_st)` with an unmatched closing bracket; it should be `K⊗_{K₀}B_st`; affects nothing.

## For the human reviewers

- **Scope of the record.** At the merge base §3.5 proved semistable ⇒ de Rham and §0.5 proved the tensor injectivity; at this head (README lines 656, 223) both are imported from PadicPeriodRings §§7.3, 5.5, which this pull request also writes. The statements stay; their routes moved.
- **Not tested.** Fontaine–Ouyang, the second most cited source (about 30 locators against Brinon–Conrad's 33), could not be read legally; wording was compared with Brinon–Conrad only.
