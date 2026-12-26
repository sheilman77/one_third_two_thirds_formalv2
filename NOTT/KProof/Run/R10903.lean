import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10903
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,1,1,3,3,15,3],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1220219918399922506094066,[],[[15667745005490483964174300000,3,4,5,4],[5290171595576083157675870000,7,5,6],[435508383951100000,24,6,1214711769170000,8602688867880647],[7868784614001478453070000000,1,0],[7868784614001478453070000000,1,1],[7868784614001478453070000000,1,2],[7868784614001478453070000000,1,3],[7868784614001478453070000000,1,4],[7868784614001478453070000000,1,5],[7868784614001478453070000000,1,6]]⟩
def wire : List Int := (([7,0,-28158463525280,23,0,0,1,4400429158206,0,0,1,1,1,4393951255535,0,1,0,6477902671,3,2,1,5589883847027,0,1,1,-2391865182984,5,2,1,4387473352864,0,1,1,12955805342,7,3,1,5583405944356,0,2,5,-3587797774476,3,19433708013,11,3,1,5583405944356] ++ [0,1,3,19433708013,15,4,1,5576928041685,0,2,11,25911610684,7,25911610684,19,3,1,4173619217526,0,1,3,4248793888503,23,4,1,4167141314855,0,2,19,25911610684,7,5665058518004,27,4,1,4167141314855,0,2,19,25911610684,11,5665058518004,31,5,1,4160663412184,0,3]) ++ ([27,32389513355,23,32389513355,15,7081323147505,47,5,1,1422742532172,0,1,15,20770927547565,63,6,1,6477902671,0,2,47,8497587777006,31,24925113057078,67,3,1,5583405944356,0,1,3,19433708013,71,4,1,5576928041685,0,2,67,25911610684,7,25911610684,75,4,1,5576928041685,0,2] ++ ([67,25911610684,11,25911610684,79,5,1,5570450139014,0,3,75,32389513355,71,32389513355,15,32389513355,83,4,1,4167141314855,0,2,67,5665058518004,19,25911610684,87,5,1,4160663412184,0,3,83,32389513355,71,7081323147505,23,32389513355,91,5,1,4160663412184,0,3,83,32389513355,75,7081323147505] ++ [27,32389513355,95,6,1,4154185509513,0,4,91,38867416026,87,38867416026,79,8497587777006,31,38867416026,111,6,1,1416264629501,0,2,79,24925113057078,47,38867416026,127,7,1,0,0,3,111,9913852406507,95,29079298566591,63,45345318697])))
def view : Image := ⟨[0,1,3,5,7,11,15,19,23,27,31,47,63,67,71,75,79,83,87,91,95,111,127],23,127,-28158463525280,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4400429158206,0,25771408187489,[],[0,1,3,5,7,11,15,19,23,27,31,47,63,67,71,75,79,83,87,91,95,111,127]⟩] [⟨1,4393951255535,0,25764930284818,[(0, 6477902671)],[1,3,5,7,11,15,19,23,27,31,47,63,67,71,75,79,83,87,91,95,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨2,5589883847027,0,29277553388317,[(1, -2391865182984)],[3,7,11,15,19,23,27,31,47,63,67,71,75,79,83,87,91,95,111,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨3,4387473352864,0,25751974479476,[(1, 12955805342)],[5,7,15,23,31,47,63,71,79,87,95,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5583405944356,0,29339772253952,[(5, -3587797774476),(3, 19433708013)],[7,15,23,31,47,63,71,79,87,95,111,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨5,5583405944356,0,29339772253952,[(3, 19433708013)],[11,15,27,31,47,63,75,79,91,95,111,127]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,5576928041685,0,29313860643268,[(11, 25911610684),(7, 25911610684)],[15,31,47,63,79,95,111,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,4173619217526,0,25028759499814,[(3, 4248793888503)],[19,23,27,31,63,83,87,91,95,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨8,4167141314855,0,25002847889130,[(19, 25911610684),(7, 5665058518004)],[23,31,63,87,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨9,4167141314855,0,25002847889130,[(19, 25911610684),(11, 5665058518004)],[27,31,63,91,95,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨10,4160663412184,0,24970458375775,[(27, 32389513355),(23, 32389513355),(15, 7081323147505)],[31,63,95,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,1422742532172,0,8542933095703,[(15, 20770927547565)],[47,63,111,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,6477902671,0,45345318697,[(47, 8497587777006),(31, 24925113057078)],[63,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨13,5583405944356,0,34815614013976,[(3, 19433708013)],[67,71,75,79,83,87,91,95,111,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,5576928041685,0,34871354976940,[(67, 25911610684),(7, 25911610684)],[71,79,87,95,111,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,5576928041685,0,34871354976940,[(67, 25911610684),(11, 25911610684)],[75,79,91,95,111,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨16,5570450139014,0,34838965463585,[(75, 32389513355),(71, 32389513355),(15, 32389513355)],[79,95,111,127]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,4167141314855,0,29150555495972,[(67, 5665058518004),(19, 25911610684)],[83,87,91,95,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨18,4160663412184,0,29118165982617,[(83, 32389513355),(71, 7081323147505),(23, 32389513355)],[87,95,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨19,4160663412184,0,29118165982617,[(83, 32389513355),(75, 7081323147505),(27, 32389513355)],[91,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨20,4154185509513,0,29079298566591,[(91, 38867416026),(87, 38867416026),(79, 8497587777006),(31, 38867416026)],[95,127]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨21,1416264629501,0,9913852406507,[(79, 24925113057078),(47, 38867416026)],[111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,0,0,0,[(111, 9913852406507),(95, 29079298566591),(63, 45345318697)],[127]⟩]))))))).toArray,[0,1,3,5,7,11,15,19,23,27,31,47,63,67,71,75,79,83,87,91,95,111]⟩
def initial : Sparse.Cells := [(22, 52, 174345130887200),(21, 11, -77001386384108),(20, 30, -725481351387888),(19, 6, -148961814397326),(18, 8, -199610786791264),(17, 2, -51128503885982),(16, 8, -246133748776654),(15, 2, -60997010973792),(14, 3, -92697926954851),(13, 1, -30524417097580),(12, 11, -5102263315778),(11, 3, -30385144312156),(10, 8, -199610786791264),(9, 2, -51128503885982),(8, 3, -77190272959721),(7, 1, -26295056917090),(6, 3, -92697926954851),(5, 1, -30524417097580),(4, 2, -62251244689323),(3, 1, -28139029817267),(2, 1, -30543850805593),(1, 1, -28151985622609),(0, 1, -28158463525280)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨47,57,(steps [(4,55,0,432691404877902302377541360768342)])⟩]
def batchB012 : List Choice := [⟨63,64,(steps [(2,63,0,9223372036854775807)])⟩,⟨67,0,[]⟩,⟨71,0,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨83,0,[]⟩,⟨87,0,[]⟩,⟨91,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB012)⟩
end NOTTKernel.R10903

namespace NOTTKernel.R10903
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10903

namespace NOTTKernel.R10903
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10903

namespace NOTTKernel.R10903
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10903

namespace NOTTKernel.R10903
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10903

namespace NOTTKernel.R10903
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB012 : batchB012.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10903

namespace NOTTKernel.R10903
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB012)
end NOTTKernel.R10903

namespace NOTTKernel.R10903
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,1,1,3,3,15,3],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10903
