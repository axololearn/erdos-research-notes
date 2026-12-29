import Lean
import Erdos

open Lean Elab Command

/-! Audit every declaration in each imported project module, including helpers.
The replay of the compiled proof terms is a separate check. -/

set_option maxHeartbeats 0 in
run_cmd do
  let env ← getEnv
  let allowed := [`propext, `Classical.choice, `Quot.sound]
  let mut mods := 0
  let mut thms := 0
  for modname in env.header.moduleNames, md in env.header.moduleData do
    unless (`Erdos).isPrefixOf modname do continue
    mods := mods + 1
    IO.println s!"MODULE {modname}"
    for ci in md.constants do
      if let .axiomInfo _ := ci then throwError "New axiom {ci.name}"
      let deps ← collectAxioms ci.name
      for ax in deps do
        unless allowed.contains ax do
          throwError "{ci.name} depends on {ax}"
      if ci.isTheorem && !ci.name.isInternal && !isPrivateName ci.name then
        thms := thms + 1
        IO.println s!"THEOREM {modname} {ci.name} {deps}"
  if mods < 2 || thms == 0 then throwError "No project theorems found"
  IO.println s!"AUDITED {thms} named public theorems in {mods} project modules"
