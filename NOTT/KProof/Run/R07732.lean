import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07732
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,15,31,79],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10052737763743,[],[[41178060811300000,7,5,6],[1656460953635000000000,5,6,8],[88219391887000000,26,7,20000,163707],[123067256374750000000,26,8,20,177],[58597515270000000,1,0],[58597515270000000,1,1],[58597515270000000,1,2],[58597515270000000,1,3],[58597515270000000,1,4],[58597515270000000,1,5],[58597515270000000,1,6],[58597515270000000,1,7],[58597515270000000,1,8]]⟩
def wire : List Int := (([9,1,-35188601457506,25,0,0,0,4278470728977,0,0,1,1,1,4272610977450,0,1,0,5859751527,2,1,1,4272610977450,0,1,0,5859751527,3,2,1,4266751225923,0,2,2,11719503054,1,11719503054,5,2,1,4266751225923,0,1,1,11719503054,7,3,1,4260891474396] ++ [0,2,5,17579254581,3,17579254581,15,4,1,6934973377969,0,1,7,-10696327614292,23,4,1,4255031722869,0,1,7,23439006108,31,5,1,6929113626442,0,2,23,-13370409517865,15,29298757635,47,5,1,1787826843848,0,1,15,25735732670605,63,6,1,1781967092321,0,2,47,35158509162]) ++ ([31,30882879204726,79,5,1,7733997800302,0,1,15,-3995122111665,95,6,1,7728138048775,0,2,79,35158509162,31,-4794146533998,111,6,1,2586851266181,0,2,79,30882879204726,47,-4794146533998,127,7,1,2580991514654,0,3,111,41018260689,95,36030025738847,63,-5593170956331,159,6,1,5158866037175,0,1] ++ ([31,10621485535602,191,7,1,11719503054,0,2,159,36030025738847,63,12391733124869,223,7,1,5957890459508,0,2,159,-5593170956331,95,12391733124869,255,8,1,810743925387,0,3,223,41177172272968,191,-6392195378664,127,14161980714136,335,6,1,6923253874915,0,1,79,4864463552322,351,7,1,6917394123388,0,2] ++ [335,41018260689,95,5675207477709,367,7,1,1776107340794,0,2,335,36030025738847,111,5675207477709,383,8,1,1770247589267,0,3,367,46878012216,351,41177172272968,127,6485951403096,479,8,1,5147146534121,0,2,351,14161980714136,223,6485951403096,511,9,1,0,0,3,479,46324318807089,383,15932228303403,255,7296695328483])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,159,191,223,255,335,351,367,383,479,511],25,511,-35188601457506,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4278470728977,0,28405955149325,[],[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,159,191,223,255,335,351,367,383,479,511]⟩] [⟨1,4272610977450,0,28400095397798,[(0, 5859751527)],[1,3,5,7,15,23,31,47,63,79,95,111,127,159,191,223,255,335,351,367,383,479,511]⟩]) (HAppend.hAppend [⟨2,4272610977450,0,28400095397798,[(0, 5859751527)],[2,3,7,15,23,31,47,63,79,95,111,127,159,191,223,255,335,351,367,383,479,511]⟩] (HAppend.hAppend [⟨3,4266751225923,0,28388375894744,[(2, 11719503054),(1, 11719503054)],[3,7,15,23,31,47,63,79,95,111,127,159,191,223,255,335,351,367,383,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,4266751225923,0,28388375894744,[(1, 11719503054)],[5,7,15,23,31,47,63,79,95,111,127,159,191,223,255,335,351,367,383,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,4260891474396,0,28370796640163,[(5, 17579254581),(3, 17579254581)],[7,15,23,31,47,63,79,95,111,127,159,191,223,255,335,351,367,383,479,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨6,6934973377969,0,39067124254455,[(7, -10696327614292)],[15,31,47,63,79,95,111,127,159,191,223,255,335,351,367,383,479,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,4255031722869,0,30808702761549,[(7, 23439006108)],[23,31,63,95,127,159,191,223,255,351,383,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,6929113626442,0,44179112279414,[(23, -13370409517865),(15, 29298757635)],[31,63,95,127,159,191,223,255,351,383,479,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,1787826843848,0,13331391583850,[(15, 25735732670605)],[47,63,111,127,191,255,367,383,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,1781967092321,0,13296233074688,[(47, 35158509162),(31, 30882879204726)],[63,127,191,255,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,7733997800302,0,52382573508034,[(15, -3995122111665)],[79,95,111,127,223,255,335,351,367,383,479,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨12,7728138048775,0,57488701781466,[(79, 35158509162),(31, -4794146533998)],[95,127,223,255,351,383,479,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,2586851266181,0,21499694303308,[(79, 30882879204726),(47, -4794146533998)],[111,127,255,367,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨14,2580991514654,0,21458676042619,[(111, 41018260689),(95, 36030025738847),(63, -5593170956331)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,5158866037175,0,36934525688666,[(31, 10621485535602)],[159,191,223,255,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨16,11719503054,0,904499949819,[(159, 36030025738847),(63, 12391733124869)],[191,255,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨17,5957890459508,0,48473867601451,[(159, -5593170956331),(95, 12391733124869)],[223,255,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨18,810743925387,0,7296695328483,[(223, 41177172272968),(191, -6392195378664),(127, 14161980714136)],[255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 79 (default : Site)) (HAppend.hAppend [⟨19,6923253874915,0,52009132054466,[(79, 4864463552322)],[335,351,367,383,479,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨20,6917394123388,0,57109400576371,[(335, 41018260689),(95, 5675207477709)],[351,383,479,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,1776107340794,0,15979106315619,[(335, 36030025738847),(111, 5675207477709)],[367,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,1770247589267,0,15932228303403,[(367, 46878012216),(351, 41177172272968),(127, 6485951403096)],[383,511]⟩] (List.replicate 95 (default : Site)))) (HAppend.hAppend [⟨23,5147146534121,0,46324318807089,[(351, 14161980714136),(223, 6485951403096)],[479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨24,0,0,0,[(479, 46324318807089),(383, 15932228303403),(255, 7296695328483)],[511]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,47,63,79,95,111,127,159,191,223,255,335,351,367,383,479]⟩
def initial : Sparse.Cells := [(24, 126, 719366779181934),(23, 27, -880088970853698),(22, 45, -495589405979592),(21, 9, -124410558969954),(20, 12, -544898102779200),(19, 3, -134941287365937),(18, 54, -266683273167396),(17, 15, -602423907690570),(16, 15, -49430008740348),(15, 6, -219233742581694),(14, 24, -476491547290302),(13, 6, -131610593686812),(12, 9, -461156737494711),(11, 3, -149534678022903),(10, 9, -157902018715557),(9, 3, -60342113676093),(8, 6, -282962655795306),(7, 3, -105390011826708),(6, 3, -137549311687908),(5, 3, -105460328845032),(4, 1, -35171022202925),(3, 2, -70342044405850),(2, 1, -35182741705979),(1, 1, -35182741705979),(0, 1, -35188601457506)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,7,[]⟩,⟨2,6,[]⟩,⟨3,5,[]⟩,⟨5,5,[]⟩,⟨7,4,[]⟩,⟨15,2,[]⟩,⟨23,1,[]⟩,⟨31,0,[]⟩,⟨47,8,[]⟩,⟨63,4,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨159,2,[]⟩,⟨191,1,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨335,0,[]⟩,⟨351,0,[]⟩,⟨367,0,[]⟩,⟨383,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07732

namespace NOTTKernel.R07732
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07732

namespace NOTTKernel.R07732
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07732

namespace NOTTKernel.R07732
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07732

namespace NOTTKernel.R07732
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07732

namespace NOTTKernel.R07732
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07732

namespace NOTTKernel.R07732
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,15,31,79],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07732
