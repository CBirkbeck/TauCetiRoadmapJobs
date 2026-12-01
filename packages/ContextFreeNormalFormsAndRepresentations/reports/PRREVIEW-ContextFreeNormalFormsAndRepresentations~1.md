# Review of ContextFreeNormalFormsAndRepresentations (pull request #3379 at 477160f)

**Verdict:** accepted

**Summary.** Accepted: no finding. Every statement, route and Check was recomputed by hand and none failed; the eleven Lean statements agree with the README, elaborate with `sorry` as the only warning, and none closes with one tactic; the Autebert–Berstel–Boasson locators were read in the text and support the statements as written, including the three corrections the roadmap makes to that source. There are no small corrections and two format notes, none blocking. Left for a human: the Koch–Blum report could not be read legally, and four questions of scope, arrangement and reuse are listed at the end.

## N01 — 3.1 cites Theorem 4.1 of Autebert–Berstel–Boasson without saying that it departs from the printed statement

The source states Shamir's theorem for every context-free language (ABB1997 line 970), while 3.1 states it for `L - 1` (README line 289). Section 4.3 explains its own departure from the printed Theorem 4.3; one clause in 3.1 would do the same ("stated there for every context-free language; the start bracket alone is not a Dyck word, so the empty word is never represented").

## N02 — "nor `{a} - 1`" in the second Check of 4.3 names the same set twice

`{a} - 1 = {a}` (README line 510). What the argument shows is that with `x₀` empty the represented set contains the empty word and is closed under concatenation; "no `φ` represents `{a}`, nor any nonempty language without the empty word" would say it.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 `exists_isGreibachNormalForm` | `L = 0`, `L = 1`, `{aⁿbⁿ}`, balanced parentheses, `S → SS \| SB \| a`, palindromes | `L = 1`: `L - 1 = ∅`, grammar without rules. Word counts to length 7: 3; 1+2+5 = 8; Σ 2^(k−1) = 127; 2+2+4+4+8+8+16 = 44 | agrees with the Check | none |
| 1.1 route, left-corner rules | chain cases (i), (ii), extension, each of the six rule shapes | (ii): `A ⇒ P v₂ ⇒ X C v₂ ⇒ X v₁ v₂`; extension from (i): `Chain A B u` then (ii) gives `Chain A X (v' u)` | each step holds | none |
| 2.1 `dyckLanguage`, cancellation | `ā a`; `a ā a ā`; `x ȳ`, `x ≠ y` | `ā a`: no deletion applies, not Dyck. `a ā a ā`: both deletions give `a ā`, so `w₁ = w₂`. `x ȳ`: irreducible | both directions hold; order of brackets pinned | none |
| 2.1 `isContextFree_dyckLanguage` | two pairs, lengths 0–8; `α = ℕ` | `2ⁿ·Cₙ` = 1, 2, 8, 40, 224; over `ℕ` all `n n̄` are Dyck words, infinitely many letters | Check true; `Finite` needed | none |
| 2.2 `isContextFree_substitution` | `σ a = {h a}`; `a ↦ cc`, `b ↦ ε` on `{aⁿbⁿ}`; `L = 0`; `L = 1` | image `{c²ⁿ}`; `L = 1` gives `{[]}` (`ws = []`); Lean set equals README's `v₁⋯vₙ` | holds, universes `u`, `v` free | none |
| 2.3 `isContextFree_preimage_flatMap` | `h a = aa`, `h b = b` on `{aⁿbⁿ}`; `β = ℕ`, `h = ε`, `L = 1`; empty images at the end of a word | preimage `{aᵐb²ᵐ}`; all words over `ℕ` (not context-free); trailing `b'` absorbed by `B'∗` in `M₁` | holds; `Finite β` needed | none |
| 3.1 `exists_shamir` | `S → aB \| aSB`, `B → b`; `u = []`; `L = 0`; `Y ≠ Y₁` | `φ a = {S̄B, S̄BS}`, `φ b = {B̄}`; `S·S̄BS·S̄B·B̄·B̄ → BSS̄BB̄B̄ → BBB̄B̄ → ε`; `u = []`: `X` not Dyck and `[] ∉ L - 1` | iff holds both ways | none |
| 3.2 `isContextFree_iff_chomskySchutzenberger` | `{aⁿbⁿ}`; `L ∋ ε` via `K + 1`; `L = 0` with `R = 0`; one pair with `R = ⊤` | Check word reduces to `ε`, image `aabb`; whole Dyck image contains `abab`, `c∗c̄∗` cuts it to `cⁿc̄ⁿ` | both directions hold; `α` unrestricted | none |
| 4.1 `ndVersion`, `isContextFree_ndVersion` | no block; `[]`; `[+]`; `[n+]` over `ℕ`; block list `[]` versus `[[]]` | `[] ∈ ndVersion L ↔ [] ∈ L`; block `[]` prints `[]` but has no choice, `[[]]` has the choice `ε`; `[P τ(U) Q] + E` decomposes as stated | definition is the source's `ND(L)` (ABB1997 lines 1020–1027) | none |
| 4.2 `exists_ndVersion_dyckLanguage_eq_preimage` | junction `a bⁱ⁺¹ a ā b̄ʲ⁺¹ ā`, `i < j`, `i > j`, `i = j`; index-forgetting coding; uncountable `α` | `i < j`: leaves `a b̄`; `i > j`: leaves `b ā`; `i = j`: reduces to `ε`; forgetting sends `0 1̄` to `a ā`; uncountable: `[x ȳ]`, `[x x̄]` same image | holds; `Countable` needed | none |
| 4.3 `exists_hardestLanguage` | `L = {a}`; `ε ∈ L` with `x₀ = [X + ]`; letter with `φ a = ∅`; `x₀` empty | `[S][S̄][S][S̄] → S S̄ S S̄` Dyck although `$a$a ∉ $L`; second choice `w₁⋯wₙ` starts with a closing letter; dead closing letter never deleted | stated form holds; printed form fails | none |
| 4.3 `isContextFree_of_hardestLanguage` | `α = ℕ`, `x₀ = []`, `φ = ε` | every word maps to `[] ∈ hardestLanguage` (proved in a probe by the anonymous constructor), so `L = ⊤`, not context-free | `Finite α` needed | none |
| N01 | Theorem 4.1 of the source at `u = ε` | `XΦ(ε) = {X}`, not a Dyck word, so `ε` is never represented | README's `L - 1` right | format note |
| N02 | `{a} - 1` | equals `{a}` | redundant | format note |

- Source locators checked against the text: 11 in ABB1997 (§1.2 at lines 159–175, pp. 4–5; Theorem 3.2 at line 612, p. 16; Theorem 4.1 at line 970, p. 25; Theorem 4.2 at line 996, p. 26; Fact 4.1 at line 1033 and Lemma 4.1 at line 1043, pp. 27–28; Theorem 4.3 at line 1054, p. 28; the proofs at lines 976–984, 1000–1016, 1047–1052, 1057–1073); 2 in Koch–Blum not readable.
- Library declarations opened at the pin: `ContextFreeGrammar` (`Mathlib/Computability/ContextFreeGrammar.lean` line 45, `NT : Type`), `Derives.eq_or_head` (174), `Rewrites.exists_parts` (68), `rewrites_of_exists_parts` (83), `Derives.append_left` (203), `Derives.append_right` (211), `Language.IsContextFree` (239), `Language.IsContextFree.reverse` (342), `Language.IsRegular` (`Mathlib/Computability/DFA.lean` line 347), `Language.sub_def` (`Mathlib/Computability/Language.lean` line 109), `RegularExpression.matches'`, `Fintype.equivFin`, `Countable.exists_injective_nat`, `List.flatMap_append`, `List.append_eq_append_iff`, `List.Forall₂` (Batteries); all exist with the stated meaning.
- Duplication by object: the pinned Mathlib and Tau Ceti have no Greibach form, no Dyck language over an alphabet, no substitution or inverse-homomorphism closure; `DyckWord` (Mathlib, and its use in Tau Ceti's planar matchings) is the one-pair step encoding, as the scope section says.
- Cross-roadmap citations resolved: 6 of 6 in FormalLanguagesAndAutomata at its open head (1.2 `isRegular_matches'`, 3.1 `exists_isChomskyNormalForm`, 4.1 `isContextFree_add` and `isContextFree_mul`, 4.2 `isContextFree_of_isRegular` with `Finite`, 4.3 `isContextFree_inf` over any alphabet); that roadmap places the Chomsky–Schützenberger theorem and homomorphisms outside its scope.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line. The only roadmap supplier is an open pull request that adds a new roadmap, named in the description.
- Elaboration: `Suggested.lean` elaborates with 11 `sorry` warnings and nothing else; single `import Mathlib`, no `set_option`, no sorry'd data. `#check @name` for the 15 declarations: every binder of the README statements is present (`Finite α`, `Finite β`, `Countable α`, `hL`), nothing changed.
- One-tactic probe on a copy: `simp`, `rfl`, `infer_instance`, `simp` with the four definitions unfolded, `aesop`: none of the 11 theorems closes.
- Pull request text read against the head: 11 theorems and 4 definitions, the supplier, the sections and the source issues are as described; no sentence contradicted.

Overlap check: read FormalLanguagesAndAutomata, OmegaAutomataAndParityGames (no roadmap on main is close); nothing shared: FormalLanguagesAndAutomata owns Chomsky normal form and the closure properties cited from it and excludes the objects stated here.

Source independence: 11 passages compared with 1 source (ABB1997), none shared beyond formulas and standard names; largest share ABB1997, 13 of 15 locators; contents compared with ABB1997: 1.1, 3.1, 3.2 and Layer 4 correspond to its §3.2, §4.1, §4.2, §4.3 in that order, Layer 2 has no counterpart, §3.3 and §4.4 are absent, and the order is forced by the Needs lines of 3.1 (1.1), 3.2 (3.1) and 4.3 (3.1, 4.1, 4.2): not one to one. The Koch–Blum report could not be read.

Research link: The headline targets are the representation theorems of Chomsky–Schützenberger, Shamir and Greibach (1973) as Autebert, Berstel and Boasson (1997) attribute them; that source observes that the hardest language bounds the complexity of membership for all context-free languages (ABB1997 lines 1074–1080). Rests on the source read.

## Not verifiable

- Koch and Blum, Theorem 1 and §2 (cited in 1.1): the sources service has no licence class for the host the README names (the technical-report archive of the authors' institute), so the text was not read; a request for it is recorded. The statement of 1.1 was checked against ABB1997 Theorem 3.2 and the route was checked step by step on its own.
- The claims about lean-pool, cslib-frontier, P. Niedzielski's FormalLanguages and the Isabelle entry under Prior formalization: not opened. For atlas-lean, `IsContextFree.substitution` and `IsContextFree.preimage_hom` were read on its main branch (not at the commit the README names): both exist, with no `sorry` in their files.

## Source issues

- **Error** in ABB1997 at Theorem 4.3, printed p. 28: the source says a language `L` is context-free exactly when `$L` equals the inverse image of `H` under a morphism; it should be `$L = φ⁻¹(H) ∩ $A∗`, since the inverse image contains the empty word and is closed under concatenation; affects a stated result.
- **Gap** in ABB1997 at the proof of Theorem 4.3, printed p. 28: the source builds the block of a letter from an enumeration of its Shamir set and does not treat an empty set; it should give such a letter a block no choice can complete, as `[]` has the empty choice; affects the proof.
- **Error** in ABB1997 at Theorem 4.1, printed p. 25: the source says the representation holds for every context-free language; it should be for languages without the empty word, since the start bracket alone is not a Dyck word and the proof takes a Greibach grammar; affects a stated result.

## For the human reviewers

- Scope: the subject is formal language theory, filed under `math.LO` (`metadata.toml`); its sources are a 1997 handbook chapter (ABB1997) and a 1996 technical report; the headline theorems date from 1963–1973 by ABB1997's attributions.
- Arrangement: 13 of 15 locators go to ABB1997, and 1.1, 3.1, 3.2, Layer 4 match its §3.2, §4.1, §4.2, §4.3 in order; I judged the order forced by the Needs lines and the mapping not one to one.
- Reuse: 2.2 and 2.3 are the theorems atlas-lean proves (`IsContextFree.substitution`, `IsContextFree.preimage_hom`; its README gives Apache-2.0 for work outside `v1/`); the statements here differ in shape and binder names. README lines 217, 243, 575–580.
- Reuse: the route of 1.1 uses the same left-corner rules as `LeanPool/FormalLinguistics/GNF.lean` (README lines 557–572, Apache-2.0 by the README); that file was not opened.
- Not tested: the Koch–Blum report (2 of 15 locators) could not be read; the largest-share source was read in an OCR text of the preprint on J. Berstel's page.
