import Geomlib

/-! Lists the axioms that the declarations of the library use, and fails if there are others than
the three standard ones. Run it with `lake env lean scripts/axioms.lean` after `lake build`. -/

open Lean Elab Command

run_cmd do
  let env ← getEnv
  let mut n : Nat := 0
  let mut bad : Array Name := #[]
  let mut used : NameSet := {}
  for (m, d) in env.header.moduleNames.zip env.header.moduleData do
    unless (`Geomlib).isPrefixOf m do continue
    for info in d.constants do
      n := n + 1
      for a in ← liftCoreM (collectAxioms info.name) do
        used := used.insert a
        unless #[``propext, ``Classical.choice, ``Quot.sound].contains a do
          bad := bad.push info.name
  if n == 0 then throwError "nothing found"
  if bad.isEmpty then logInfo m!"{n} declarations, axioms used: {used.toList}"
  else logError m!"other axioms in {bad}"
