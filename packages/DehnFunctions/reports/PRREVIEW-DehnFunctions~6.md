# Review of DehnFunctions (pull request #6801 at acc524a)
**Verdict:** needs changes

**Summary.** Changes are needed: two findings. §2.1 asserts that `≼` is reflexive and that `f ≤ g` pointwise gives `f ≼ g` for arbitrary functions, and both fail for a function that is not monotone. The three needs of §3.3 cite the open roadmap QuasiIsometries for quasi-inverses, change of generators and quasi-isometric groups, which CoarseGeometryOfGroupsDictionary on main already states. Every other statement, Check and worked example was recomputed and is correct. There are four small corrections and two format notes, none blocking, and four points for the human reviewers (reuse of a Mathlib pull request, an unread main source, ownership of area against another open roadmap).

## R01 (P2) — `≼` is not reflexive on arbitrary functions, and `f ≤ g` pointwise does not give `f ≼ g`

The first item of the list under "Prove" in §2.1 (README line 181) reads "`DehnLE` is reflexive; `f ≤ g` pointwise implies `DehnLE f g`", with no hypothesis on `f` or `g`. An implementer cannot prove either half, and a reader takes `≃` to be reflexive on all of `ℕ → ℕ`.

Take `f(n) = n²` for odd `n` and `f(n) = 0` for even `n`. For odd `n` the argument `C·n + C = C(n + 1)` is even for every `C`, so `f(C·n + C) = 0` and the inequality of the definition reads `n² ≤ C(n + 1)`, which fails for odd `n > C + 1`. So `DehnLE f f` is false, and with `g = f` so is the second half. Both halves hold when one of the two functions is monotone: for `f ≤ g` with `g` monotone, `f n ≤ g n ≤ g (n + 1)`; with `f` monotone, `f n ≤ f (n + 1) ≤ g (n + 1)`; `C = 1` in each case.

The smallest change: "`DehnLE f f` for monotone `f`; `f ≤ g` pointwise implies `DehnLE f g` when `f` or `g` is monotone." The later item "hence `DehnEquiv` is an equivalence relation on monotone functions" then follows as written. The function above would serve as a Check.

## R02 (P2) — The needs of §3.3 are supplied on main by CoarseGeometryOfGroupsDictionary, not by QuasiIsometries

The `*Needs:*` line of §3.3 (README line 295), the Dependencies paragraph of Layer 3 (line 306), the supplier contract (line 602) and the scope line "Left to QuasiIsometries" (line 550) take quasi-inverses, change of generators and the relation of being quasi-isometric for groups from QuasiIsometries §§1.4, 3.3 and 5.1. QuasiIsometries is not on main. CoarseGeometryOfGroupsDictionary is, and it states all three: its §1.2 defines a quasi-isometry as a coarse Lipschitz map with a coarse Lipschitz coarse inverse and proves the equivalence with a quasi-isometric embedding of dense image; its §1.4 defines the word metric of a `Group.Generators`, proves the change of generators (`wordLength_le_iSup_mul_wordLength`, bi-Lipschitz identity for two finite families) and defines quasi-isometric finitely generated groups, independently of the families. A roadmap on main is the owner; as written, the three needs of §3.3 resolve to no roadmap on main, and this roadmap waits on an open one for objects main already has.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.3 | QuasiIsometries §1.4 | at the head of its open pull request only | yes | CoarseGeometryOfGroupsDictionary §1.2 on main states it (coarse inverse in the definition) |
| 3.3 | QuasiIsometries §3.3 | at the head of its open pull request only | yes | CoarseGeometryOfGroupsDictionary §1.4 on main states it |
| 3.3 | QuasiIsometries §5.1 | at the head of its open pull request only | yes | CoarseGeometryOfGroupsDictionary §1.4 on main defines quasi-isometric groups |
| 3.3 (Check) | QuasiIsometries §5.2 | at the head of its open pull request only | yes | used by the Check only; not on the needs line |

The smallest change: cite `CoarseGeometryOfGroupsDictionary §§1.2 and 1.4` in the four places, write the hypothesis of §3.3 in the Dictionary's words (finitely generated groups quasi-isometric in the sense of its §1.4) or say that `Group.QuasiIsometric` is a proposed name for that relation, and correct the neighbour line of the summary and the "Not stated here" sentence of the module docstring of `Suggested.lean` to match. The proof sketch needs nothing else: it uses a quasi-isometry `u`, a coarse inverse `v` and the independence of the generating family. The Check on finite-index subgroups may keep its pointer to QuasiIsometries §5.2.

## C01 — `metadata.toml` lacks `core = true`

The roadmap is group theory (topic `math.GR`), which is a core subject; ThompsonGroupF, of the same series and topic, has the line on main. Add `core = true` after the topic.

## C02 — Transitivity of `≼` also holds when the middle function is monotone, so "for monotone `f`" in §3.3 and in the Check of §5.1 is not needed

The Conventions say `≼` "is transitive only when the functions compared are monotone", and §3.3 and the Check of §5.1 restrict to monotone `f`. If `f ≼ g ≼ h` and `g` is monotone, then `g(Cn + C) ≤ g(k(n + 1) − 1)` for `k ≥ C + 1`, and `g(k(n + 1) − 1) ≤ D·h(Dk(n + 1)) + …`, so `f ≼ h` with constant about `Dk`. In §3.3 the chain is `Q.dehn ≼ P.dehn ≼ f` and `f ≼ P.dehn ≼ Q.dehn`, whose middle or last term is a Dehn function; no hypothesis on `f` is used. (Transitivity does fail in general: `f(n) = nⁿ` when `n + 1` is prime, `g(n) = nⁿ` when `n` is prime, `h(n) = nⁿ` when `n − 1` is prime, all `0` otherwise.) Either drop "for monotone `f`" there, or state in §2.1 the second sufficient condition and say in the Conventions that one of the last two functions must be monotone.

## C03 — Seven declarations of `Suggested.lean` are API lemmas or a boundary case rather than headline theorems

`area_ne_top_iff`, `area_mul_le`, `area_conj`, `dehn_le_iff`, `dehn_mono` and `DehnLE.trans` are the API of §§1.1, 1.2 and 2.1, and `dehn_eq_zero_of_rel_eq_empty` is the case of no relators (its `[Finite α]` is not needed: the kernel is trivial). None closes by one tactic, so nothing is wrong with them; as acceptance tests they ask little beside §§3.1, 4.2, 5.3, 5.4 and 6.2. If they are kept as sanity checks of the definitions, a sentence in the module docstring saying so would be enough.

## C04 — The norm `4k + 4` of `wₖ` in §5.4 holds for `k ≥ 1` only

In the second item of the list for `(m, n) = (1, 2)` (README line 445), `w₀ = [a, a] = 1` has norm `0`, not `4`. The bound `2^(k+1) − 2 ≤ area wₖ` is true at `k = 0`. Say "for `k ≥ 1`".

## N01 — Twelve names in code font are declared nowhere

For example `area_eq_zero_iff`, `area_pow_le`, `kerBall_finite`, `IsConjRelDecomp.exists_chain` and `Group.IsDehnFunction.of_quasiIsometric`. The Conventions say that such a name is a proposal or a name of the Mathlib pull request, which a reader of one section does not see. Writing them in prose, or marking them where they occur, would let a reader tell a proposed name from a declaration.

## N02 — The README and the module docstring cite a Mathlib pull request by number

"Mathlib pull request #42005" (README lines 36, 76 and 623; `Suggested.lean` line 13) describes the state of another repository on one day. The file name `Mathlib/Geometry/Group/DehnFunction.lean` and its authors, in the References alone, would say the same without dating the text.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 area, Checks | `⟨a,b∣b⟩`; `⟨a∣a²,a³⟩`; `b⁻¹` | `area(bⁿ)=n` by exponent sum; `1 = 3 − 2` so `area(a)=2`, not 1; exponent sum of `b` is `≥ 0` without inverses | true | none |
| 1.1 API | `k = 0` in `area(wᵏ) ≤ k·area w`; `w` outside kernel | `0·⊤ = 0 = area 1`; inversion reverses the list | true | none |
| 1.2 Dehn function, Checks | `⟨a,b∣b⟩`, `⟨a∣a²⟩`, infinite family `aₖ` | `dehn n = n`; `⌊n/2⌋`; `x(2k+1)+y(2k+3)=1` minimal at `(k+1, −k)`, sum `2k+1`; `⊤.toNat = 0` | true | none |
| 1.2 `dehn_le_iff`, `dehn_mono` | `α` infinite | junk `dehn 1 = 0` with areas unbounded: both need `Finite α`, which Lean has | true | none |
| 1.3 transport | `M = 0`, `P = Q = ⟨a∣⟩`, `w = a`; `a⁵` in `⟨a∣a²,a³⟩` | `⊤ ≤ 0·⊤ = 0` false outside kernel; `area a⁵ = 2`, then `1` | true as stated | none |
| 2.1 `≼`, `≃` | `f = n²` on odd `n`, `0` on even | `n² ≤ C(n+1)` fails: not reflexive | false without monotonicity | R01 |
| 2.1 transitivity | prime-supported triple; middle monotone | fails in general; holds with last or middle monotone | README's sufficient form true | C02 |
| 2.2 polynomials, exponentials | `(a,b) = (1,0), (2,1)`; `3ⁿ` vs `2ⁿ`, `C = 2` | `n ≼ 1` true, so `a,b ≥ 1` needed; `3ⁿ ≤ 2·2^(2n+2)` | true | none |
| 3.1 comparison lemma, independence, retracts | `P.rel = ∅`; `K = 0`; `Q.rel` infinite | `Q.dehn n ≤ M₁·P.dehn(Kn) + M₂·n`; `M₁` needs `P.rel` finite only; README = Lean | true | none |
| 3.1 `IsDehnFunction` | trivial group, `Fin 0` | `f ≃ 0` iff linear growth; holds for every finite presentation without monotone `f` | true | none |
| 3.2 short relators | `ℤ²`, `k = 3, 4` | kernel words have even length, none reduced of length 2; eight of length 4 | true | none |
| 3.3 quasi-isometry invariance | transfer of `x r x⁻¹`; free reduction | `T_h(x r x⁻¹) = T_h x · T_{hx} r · (T_h x)⁻¹` by `γ(g′,g) = γ(g,g′)⁻¹`; area bound `area_P(T₁w) + norm w` | true; agrees with Riley, arXiv:math/0603059, Theorem 2.7.1 | R02 (supplier) |
| 4.1 cocycles, chains | `f(uwu⁻¹)`; `a⁶` in `⟨a∣a²,a³⟩` | `ρ(u)f(u⁻¹) + ρ(u)f(w) + f(u) = ρ(u)f(w)`; chains `3·[a²]` and `2·[a³]` | true | none |
| 4.2 injectivity criterion | `P.rel = ∅`; `⟨a∣a²,a³⟩` | `0 ≤ 0`; non-injective, `3 > area(a⁶) = 2`; Fox value `1 − aba⁻¹` | true; README = Lean after unfolding | none |
| 5.1 no relators | `α` infinite | kernel trivial, `kerBall = {1}`, `dehn = 0` without `Finite α` | true | C03 |
| 5.2 finite groups | trivial group | relator `of 1·of 1·(of 1)⁻¹ = of 1`; count `2n + (n − 1) + 1 = 3n`; `⟨e∣e⟩` has `dehn n = n` | true | none |
| 5.3 `ℤ²` | `n = 0, 1, 2`; `dehn 4` | Fox value `(1 + … + aⁿ⁻¹)(1 − bⁿ) = c(1 − b)`, `‖c‖₁ = n²`; `pq ≤ ⌊n²/4⌋`; `dehn 4 = 1` | true | none |
| 5.4 `BS(1,2)` | matrices; `k = 0, 1, 2, 3`; `BS(1,1)` | `s⁻¹as = [[1,2],[0,1]] = a²`; `e₃` seven distinct terms both ways; `w₁ = r·a r⁻¹a⁻¹`; `BS(1,1)`: area `2k` | true; norm claim fails at `k = 0` | C04 |
| 5.4 relator against Tau Ceti | `t⁻¹(a^m t a^(−n) t⁻¹)t` | equals `t⁻¹a^m t a^(−n)`: conjugate of the inverse | true | none |
| 6.1 bounded conjugators | `N = 0`; `M = 0`; `aᵏba⁻ᵏ` | edges `≤ MN + norm w`, tree paths `≤` edges; `k ≤ 2k + 2` | true | none |
| 6.2 word problem | `k = 0`; `ℤ²` | three items as in Riley, arXiv:math/0603059, Theorem 2.5.8; Lean = README | true | none |

- Downstream use: quasi-isometry invariance of the Dehn function (QuasiIsometries and HyperbolicGroups name it), 4 clauses: quasi-isometric groups → CoarseGeometryOfGroupsDictionary §1.4 (cited here as QuasiIsometries §5.1, R02); finitely presented → Mathlib `Group.IsFinitelyPresented`; `Group.IsDehnFunction` → §3.1; short relators → §3.2. Not statable in Lean: neither pinned library has quasi-isometries (searched both), as the docstring says.
- Downstream use: a hyperbolic group has `Group.IsDehnFunction G 0` and decidable word problem (HyperbolicGroups §5.3), 4 clauses: area → §1.1; `dehn` → §1.2; `presentationOfNormLE` → §3.2; decidability → §6.2.
- Source locators checked against the text: 0 of the cited sources could be read; §§3.3 and 6.2 and the definition of `≼` were compared with Riley, arXiv:math/0603059 (Notation; Theorems 2.5.8 and 2.7.1), by the author of the cited chapter.
- Library declarations opened at the pins: 27, all present where cited (`Group.Presentation` and `ker_lift`, `lift_rel_eq_one`, `presentedGroupEquiv`, `isFinitelyPresented_iff_exists_finite_presentation`; `Group.Generators.wordProd`; `FreeGroup.norm`, `norm_mul_le`, `norm_inv_eq`, `FreeGroup.prod`; `Group.conjugatesOfSet`, `Subgroup.normalClosure`; `cocycles₁`, `mem_cocycles₁_iff`; `Representation.asAlgebraHom`, `leftRegular`; `MonoidAlgebra.coeff`; `Computable`, `ComputablePred`; Tau Ceti `freeCocycle`, `freeCocycle_mul`, `freeCocycle_of`, `isFinitelyNormallyGenerated_ker`, `primrec_reduce`, `primrecPred_mk_eq_one`, `wordsOverOfLengthLE`, `baumslagSolitarRelator`). Neither library has area or a Dehn function.
- Cross-roadmap citations resolved: 4 (table under R02), each at the head of the QuasiIsometries pull request and against CoarseGeometryOfGroupsDictionary on main.
- Dependency check: `depcheck: 51 roadmaps, 174 edges, 0 problem(s)`. Section check: three `UNRESOLVED` lines, for QuasiIsometries §§1.4, 3.3 and 5.1 at README line 295 (R02).
- Elaboration of `Suggested.lean`: 16 `sorry` warnings and nothing else; no `set_option`, no sorried data. One-tactic probe (`rfl`, `simp`, `simp` with the definitions unfolded, `infer_instance`) on a copy: none of the 16 closes. The 25 elaborated signatures were compared with the README: no binder lost.
- No change outside the folder.

Overlap check: read CoarseGeometryOfGroupsDictionary, ThompsonGroupF and FreeGroupsAndLimitGroups (main), and QuasiIsometries, HyperbolicGroups, GromovHyperbolicGroups and RelativelyHyperbolicGroupsAndDehnFilling (open). Quasi-isometries, word metrics and quasi-isometric groups: CoarseGeometryOfGroupsDictionary §§1.2, 1.4 (R02). Area, the Dehn function and their invariance: this roadmap; HyperbolicGroups and ThompsonGroupF cite it. GromovHyperbolicGroups §5.2 also defines area in prose (for the human reviewers). The relative Dehn function of RelativelyHyperbolicGroupsAndDehnFilling §1.2 is another object. The Baumslag–Solitar relator: Tau Ceti, over `Bool`; §5.4 says how its copy relates.

Source independence: 3 passages compared with 1 source (Riley, arXiv:math/0603059, standing in for the unread chapter by the same author), none shared; largest share clayMargalit17, 9 of 14 locators; its text and table of contents could not be read, so wording and arrangement were not compared with it. By the theorem numbers the README cites, the layers do not run in the chapter's order (Theorem 8.2 is Layer 6, Theorems 8.6–8.7 Layer 3), and Layer 4 is not from it.

Research link: Dehn functions as quasi-isometry invariants of finitely presented groups (Alonso 1990; Gersten 1992, 1993), the tool behind the linear isoperimetric characterisation of hyperbolic groups and filling invariants; README references and Riley, arXiv:math/0603059, §§2.5–2.7.

Scope: mainstream mathematics — geometric group theory: Riley's chapter in Clay–Margalit (eds.), Princeton University Press 2017 (text unread; venue from bibliographies citing pp. 146–175), Alonso, C. R. Acad. Sci. Paris 311 (1990), Gersten, MSRI Publ. 23 (1992); the headline theorems confirmed in Riley, arXiv:math/0603059.

## Not verifiable

- clayMargalit17 (Theorems 8.2, 8.6, 8.7, 8.8; Exercises 3, 5, 11; §§8.2, 8.4; Lemmas 8.1, 8.3; Theorems 8.4, 8.5, 8.9–8.11): the publisher's page refuses the request and no copy on an author's page was found; every sampled locator of §§1.2, 2.1, 3.1, 3.3, 5.2, 5.3, 5.4 and 6.2 is unchecked. §§1.1, 1.3, 2.2, 4.1, 5.1 and 6.1 of the sample cite no source at their statements.
- alonso90, gersten92, fox53, lyndonSchupp77: no legal copy found. gersten93: the publisher's host is in no licence class.
- That the lower bound of §4.2 is in gersten92 in the form stated, and that §6.1 is in gersten93: not read; both statements were checked directly instead.

## Source issues

- none

## For the human reviewers

- Reuse: the definitions of §§1.1–1.2 and of `Suggested.lean` (`symmRel`, `IsConjRelDecomp`, `area`, `kerBall`, `dehn`) repeat those of the open draft pull request 42005 of mathlib4, file `Mathlib/Geometry/Group/DehnFunction.lean`, whose GitHub author is this pull request's author; the README credits H. L. Su and J. Springer.
- Not tested: the main source, Office Hour 8 of clayMargalit17 (9 of 14 locators), could not be read, so neither the wording nor the arrangement was compared with it.
- Ownership: GromovHyperbolicGroups (open, another author) defines area in its §5.2 and proves the linear bound and its independence of the presentation there, citing neither roadmap; which of the two owns area is undecided.
- Route: the pull request's description says the proof of §3.3 is not taken from a source and has no machine check; the review followed the sketch and found no gap, and the theorem itself is Alonso's.
