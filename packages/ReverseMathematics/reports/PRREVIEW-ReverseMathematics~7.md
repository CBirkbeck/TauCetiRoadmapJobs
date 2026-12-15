# Review of ReverseMathematics (pull request #6049 at aae2978)

**Verdict:** accepted

**Summary.** Accepted: no finding remains. The build failure of the previous three reviews is gone, because SecondOrderArithmetic is now on main and the branch is rebased on it: `lake build TauCetiRoadmap.ReverseMathematics.Suggested` succeeds with `sorry` as the only warning. Both small corrections of the previous review (the ambiguous formula in 1.4 and the credit in the scope section) are repaired, and the repairs introduce nothing new. One format note remains, on the import of another roadmap's module, and it is also put to the human reviewers; the locators into the two books are still unread, which is theirs to weigh as well.

## N01 — `Suggested.lean` still imports another roadmap's module

Line 9 of `TauCetiRoadmap/ReverseMathematics/Suggested.lean` is `public import TauCetiRoadmap.SecondOrderArithmetic.Suggested`. The project's form for these files is imports of Mathlib modules and of individual `TauCeti.*` modules only. With the supplier on main the file builds, and the module docstring now says why the import is there (the carriers `SecondOrder.Model`, `CodedSet`, `CodedReal`, `RCA0`/`WKL0`/`ACA0`, `IsTuringIdeal` are not in Tau Ceti at the pin, which I confirmed: no file of the pinned Tau Ceti declares any of them). The alternative within the form is the one given in the earlier reviews: keep only what is statable from Mathlib and `TauCeti.Computability.*`, and name the other headlines in the docstring as not statable. Whether the file may stay as it is is left to the human reviewers; line 3 is also still a bare `import Mathlib`.

## Previous findings

- R01 — partly repaired: line 9 is still `public import TauCetiRoadmap.SecondOrderArithmetic.Suggested`, but that module is now on main and the targeted build succeeds; what remains is form (N01).
- C01 — repaired: 1.4 now reads "`RCA₀ ⊢ SRT²_k → BΣ⁰₂` for arbitrary internal `k ≥ 2` (through `SRT²_k → RT¹` and Hirst's theorem of 1.2; …)", which is the Lean statement.
- C02 — repaired: the scope bullet lists "Cholak–Jockusch–Slaman `SRT²_k → BΣ⁰₂`, Chong–Lempp–Yang `D²₂ → BΣ⁰₂` / `SRT²_k ↔ D²_k`", as the summary, 1.4, 4.2 and the Lean docstring do.

The question of the previous review (whether [DM, Thm. 8.5.1] is stated for internal `k`) stands as asked; the change does not bear on it and the book is still unread.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.4 `SRT²_k → BΣ⁰₂` (changed) against `models_BSigma02_of_modelsSRT2` | `k = 2`; internal `k > 2`; `k = 1` | README: `SRT²_k → BΣ⁰₂`, `k ≥ 2`; Lean: `L2.lt L2.one k → ModelsSRT2 M k → M ⊨ sigma0kBound 2`. Same statement; `k = 1` excluded on both sides | agree | none |
| 1.4 the stated route `SRT²_k → RT¹` | `f : N → j` with every colour class bounded; `c(x,y) = [f(x) = f(y)]` | `c` is stable with limit 0; a limit-0 homogeneous set is `f`-injective into `j` (impossible), limit-1 is an unbounded class: `RT¹` holds. A 2-colouring is a `k`-colouring for `k ≥ 2` | route sound | none |
| 1.2 Hirst's theorem (cited by the changed sentence) | the item of 1.2 | 1.2 states `∀ k, RT¹_k ↔ BΣ⁰₂` over `RCA₀` (`modelsRT1_iff_models_BSigma02 : ModelsRT1 M ↔ M ⊨ sigma0kBound 2`): the step the route uses | present | none |
| Scope bullet, credits (changed) | the five places naming the implication | summary, 1.4, 4.2, scope, Lean docstring: all CJS for `SRT²_k → BΣ⁰₂`, CLY for `D²₂ → BΣ⁰₂`, `PART ↔ BΣ⁰₂`, `SRT²_k ↔ D²_k` | consistent | none |
| Docstring: "Tau Ceti does not implement them at the pin" (added) | search of the pinned Tau Ceti for `IsTuringIdeal`, `CodedSet`, `CodedReal`, `RCA0`, `WKL0`, `ACA0`, `SecondOrder` | 0 files; all are declared in `TauCetiRoadmap/SecondOrderArithmetic/Suggested.lean` (`Model`, `CodedSet`, `IsTuringIdeal`, `sigma0kBound`) | true | none |

The rows for the untouched statements stand as in the previous review, of `82755bc`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.4 | SecondOrderArithmetic §3.1 | yes (main) | yes | ω-model characterisations |
| 1.4 | SecondOrderArithmetic §3.2 | yes (main) | yes | relativised cone avoidance basis theorem, `cone_avoidance_basis_theorem` |
| 1.4 | SecondOrderArithmetic §3.3 | yes (main) | yes | separations |
| 1.4 | ComputabilityTheory §3.2 | yes (main) | yes | arithmetical hierarchy |
| 1.4 | ComputabilityTheory §4.3 | yes (main) | yes | Limit Lemma |

- Source locators checked against the text: 0; [S] and [DM] are unreadable (below). The changed sentence keeps its locators [DM, Rem. 8.4.10, Ex. 8.10.3] and adds none.
- Library declarations opened: the pinned Tau Ceti searched for the seven carriers of the new docstring paragraph (none found); `sigma0kBound`, `Model`, `CodedSet`, `IsTuringIdeal` opened in `TauCetiRoadmap/SecondOrderArithmetic/Suggested.lean`.
- Cross-roadmap citations resolved: 5 (the rows above), against main; SecondOrderArithmetic at this head is identical to main's.
- Dependency check: `depcheck: 32 roadmaps, 121 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake build TauCetiRoadmap.ReverseMathematics.Suggested` completes (18402 jobs); the file has 29 `sorry`, all in theorems, and no other warning; no `set_option`, no `lemma`, no pull-request number in the folder.
- Automatic checks: everything passes except the import rule (line 9, and the note on line 3), which is N01.
- Pull request text: read against this head; nothing contradicted (rebased onto main with the supplier merged, 29 `sorry` warnings, 84 declarations, the CJS/CLY credits). No file outside the folder differs from main.
- README and Lean: the 9 changed lines add no declared name and remove none.

Overlap check: read SecondOrderArithmetic, ComputabilityTheory, HigherRecursionTheory (and TypeTwoComputability); nothing shared. SecondOrderArithmetic's scope hands problems, reducibilities and the reversals to this roadmap.

Source independence: changed passages only; 3 changed passages (the 1.4 bullet, the scope bullet, the docstring paragraph), 0 compared with [S] or [DM] (neither readable); largest share DM, 64 of 103 bracketed citations; contents not compared again (the change adds, removes and reorders no layer).

Research link: the headline targets are the equivalences with `WKL₀` and `ACA₀` of Simpson (2009) and the analysis of Ramsey's theorem for pairs (Seetapun; Cholak–Jockusch–Slaman; Chong–Lempp–Yang) as presented in Dzhafarov–Mummert (2022); Monin–Patey (arXiv:1905.08427, read) build on exactly this decomposition. Rests on the README's references and that text.

## Not verifiable

- [S] Simpson, *Subsystems of Second Order Arithmetic*: the publisher's page only; no legal copy. All [S] locators of the sample are unchecked.
- [DM] Dzhafarov–Mummert, *Reverse Mathematics*: paywalled; no legal copy. All [DM] locators of the sample are unchecked, among them Thm. 6.5.8, Thm. 8.4.9, Rem. 8.4.10 and Ex. 8.10.3 of the changed sentence.
- Cholak–Jockusch–Slaman (2001) and Chong–Lempp–Yang (2010): publishers' pages only; the credit of `SRT²₂ → BΣ⁰₂` to the former is unchecked against the papers.

## Source issues

- none

## For the human reviewers

- Not tested: [DM] has the largest share of the locators (64 of 103) and neither its text nor [S] could be read; wording and arrangement were not compared with either book.
- Import: `TauCetiRoadmap/ReverseMathematics/Suggested.lean` line 9 imports `TauCetiRoadmap.SecondOrderArithmetic.Suggested` (now on main); every internal statement uses its carriers. 23 roadmaps on main import a roadmap module likewise. Whether to keep it is yours (N01).
- Licence: the description states that the README and `Suggested.lean` were drafted with an AI assistant against the two books; no passage could be compared with them.
