module

public meta import Lean.Elab.Command
public meta import Lean.Parser.Module

/-!
# Reading compressed NOTT certificates

The surrounding Lean module supplies the ordinary import graph. The companion
file stores the remaining UTF-8 command text, compressed without loss. Lean
parses and elaborates the commands in sequence, including every kernel
calculation. Python only decompresses bytes. No proof objects are imported.
-/

public meta section

namespace NOTT.Certificates

open Lean Elab Command

/-- Bound the memory and text size, disallow links, and read a single XZ stream.
Use an isolated Python process with its standard library and no shell. -/
private def reader : String := r#"
import lzma, pathlib, re, sys
p = pathlib.Path(sys.argv[1])
if p.is_absolute() or p.resolve(strict=True) != pathlib.Path.cwd() / p or not p.is_file():
    raise ValueError("Expected a regular local certificate file without symbolic links")
limit = 4 * 1024 * 1024
if p.stat().st_size > limit:
    raise ValueError("Compressed certificate too large")
stream = lzma.LZMADecompressor(format=lzma.FORMAT_XZ, memlimit=128 * 1024 * 1024)
raw = stream.decompress(p.read_bytes(), max_length=limit + 1)
if len(raw) > limit or not stream.eof or stream.unused_data:
    raise ValueError("Oversized, truncated or concatenated certificate")
if raw.count(b'\n') + int(not raw.endswith(b'\n')) > 10000 or b'\0' in raw:
    raise ValueError("Invalid certificate text or over 10000 lines")
if re.search(r"\b(?:admit|sorry|sorryAx|axiom|native_decide|implemented_by|unsafe)\b", raw.decode("utf-8")):
    raise ValueError("Unexpected placeholder or trust annotation in certificate")
sys.stdout.buffer.write(raw)
"#

private def readCertificate (file : String) : CommandElabM String := do
  let expected := (← getEnv).mainModule.toString.replace "." "/" ++ ".lean.xz"
  unless file == expected &&
      (file.startsWith "NOTT/KProof/Paged/" || file.startsWith "NOTT/KProof/Run/") &&
      file.toList.all (fun c => c.isAlphanum || "_./".toList.contains c) &&
      !(file.contains "..") do
    throwError "expected the module's own NOTT certificate, got {file}"
  let exe := if System.Platform.isWindows then "python" else "python3"
  let out ← IO.Process.output {
    cmd := exe
    args := #["-I", "-S", "-B", "-c", reader, file]
  }
  unless out.exitCode == 0 do
    throwError "cannot unpack {file}: {out.stderr}"
  return out.stdout

private def allowed (cmd : Syntax) : Bool :=
  if cmd.isOfKind ``Parser.Command.declaration then
    cmd[1].isOfKind ``Parser.Command.definition || cmd[1].isOfKind ``Parser.Command.theorem
  else [``Parser.Command.namespace,
   ``Parser.Command.section, ``Parser.Command.end, ``Parser.Command.open,
   ``Parser.Command.set_option, ``Parser.Command.printAxioms].contains cmd.getKind

/-- Elaborate the generated commands for this module with its current imports. -/
elab "nott_certificates " path:str : command => do
  let file := path.getString
  let input := Parser.mkInputContext (← readCertificate file) file
  let initialScopes := (← get).scopes.length
  let mut pos : Parser.ModuleParserState := {}
  let mut count := 0
  repeat
    let scope ← getScope
    let ctx := { env := ← getEnv, options := scope.opts,
                 currNamespace := scope.currNamespace, openDecls := scope.openDecls }
    let (cmd, next, msgs) := Parser.parseCommand input ctx pos {}
    modify fun s => { s with messages := s.messages ++ msgs }
    if msgs.hasErrors then return
    if cmd.isOfKind ``Parser.Command.eoi then break
    unless allowed cmd do
      throwError "unexpected command {cmd.getKind} in {file}"
    withReader (fun c => { c with fileName := file, fileMap := input.fileMap,
                                    cmdPos := pos.pos, snap? := none }) do
      elabCommand cmd
    if (← get).messages.hasErrors then return
    if (← get).scopes.length < initialScopes then
      throwError "certificate closed an enclosing section in {file}"
    count := count + 1
    pos := next
  unless count > 0 && (← get).scopes.length == initialScopes do
    throwError "empty or unbalanced certificate {file}"

end NOTT.Certificates
