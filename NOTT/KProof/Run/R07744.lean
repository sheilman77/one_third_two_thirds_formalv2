import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07744
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,15,47,7],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10072294839540,[],[[384596449121500000,4,4,5],[30770177543920000,7,7,8],[153850887719600000000,26,8,20,177],[80327599490000000,1,0],[80327599490000000,1,1],[80327599490000000,1,2],[80327599490000000,1,3],[80327599490000000,1,4],[80327599490000000,1,5],[80327599490000000,1,6],[80327599490000000,1,7],[80327599490000000,1,8]]⟩
def wire : List Int := (([9,1,-23888712663934,33,0,0,0,3149312593930,0,0,1,1,1,3141279833981,0,1,0,8032759949,2,1,1,3141279833981,0,1,0,8032759949,3,2,1,3133247074032,0,2,2,16065519898,1,16065519898,5,2,1,3133247074032,0,1,1,16065519898,7,3,1,4169993291899] ++ ([0,2,5,-3110238653601,3,-3110238653601,15,4,1,4441946746911,0,1,7,-1087813820048,23,4,1,36009825775,0,1,7,16535933864496,31,5,1,307963280787,0,2,23,-1359767275060,15,20669917330620,47,5,1,7999892263217,0,1,15,-17789727581530,63,6,1,3865908797093,0,2,47,24803900796744] ++ [31,-21347673097836,79,5,1,4433913986962,0,1,15,40163799745,95,6,1,299930520838,0,2,79,24803900796744,31,48196559694,111,6,1,7991859503268,0,2,79,-21347673097836,47,48196559694,127,7,1,3857876037144,0,3,111,28937884262868,95,-24905618614142,63,56229319643,175,6,1,4150048986022,0,1])) ++ (([47,23099059663170,191,7,1,16065519898,0,2,175,28937884262868,63,26948902940365,239,7,1,4142016226073,0,2,175,56229319643,111,26948902940365,255,8,1,8032759949,0,3,239,33071867728992,191,64262079592,127,30798746217560,263,4,1,4161960531950,0,1,7,32131039796,271,5,1,4433913986962,0,2] ++ [263,-1359767275060,15,40163799745,279,5,1,27977065826,0,2,263,20669917330620,23,40163799745,287,6,1,299930520838,0,3,279,-1631720730072,271,24803900796744,31,48196559694,303,6,1,7991859503268,0,2,271,-21347673097836,47,48196559694,319,7,1,3857876037144,0,3,303,28937884262868,287,-24905618614142,63,56229319643]) ++ ([335,6,1,4425881227013,0,2,271,48196559694,79,48196559694,351,7,1,291897760889,0,3,335,28937884262868,287,56229319643,95,56229319643,367,7,1,7983826743319,0,3,335,-24905618614142,303,56229319643,111,56229319643,383,8,1,3849843277195,0,4,367,33071867728992,351,-28463564130448,319,64262079592,127,64262079592] ++ [431,7,1,4142016226073,0,2,303,26948902940365,175,56229319643,447,8,1,8032759949,0,3,431,33071867728992,319,30798746217560,191,64262079592,495,8,1,4133983466124,0,3,431,64262079592,367,30798746217560,239,64262079592,511,9,1,0,0,4,495,37205851195116,447,72294839541,383,34648589494755,255,72294839541])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,263,271,279,287,303,319,335,351,367,383,431,447,495,511],33,511,-23888712663934,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3149312593930,0,17823659003374,[],[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,263,271,279,287,303,319,335,351,367,383,431,447,495,511]⟩] (HAppend.hAppend [⟨1,3141279833981,0,17815626243425,[(0, 8032759949)],[1,3,5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,263,271,279,287,303,319,335,351,367,383,431,447,495,511]⟩] [⟨2,3141279833981,0,17815626243425,[(0, 8032759949)],[2,3,7,15,23,31,47,63,79,95,111,127,175,191,239,255,263,271,279,287,303,319,335,351,367,383,431,447,495,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,3133247074032,0,17799560723527,[(2, 16065519898),(1, 16065519898)],[3,7,15,23,31,47,63,79,95,111,127,175,191,239,255,263,271,279,287,303,319,335,351,367,383,431,447,495,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,3133247074032,0,17799560723527,[(1, 16065519898)],[5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,263,271,279,287,303,319,335,351,367,383,431,447,495,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,4169993291899,0,20909799377128,[(5, -3110238653601),(3, -3110238653601)],[7,15,23,31,47,63,79,95,111,127,175,191,239,255,263,271,279,287,303,319,335,351,367,383,431,447,495,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨6,4441946746911,0,26407704092282,[(7, -1087813820048)],[15,31,47,63,79,95,111,127,175,191,239,255,271,287,303,319,335,351,367,383,431,447,495,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,36009825775,0,4373865512632,[(7, 16535933864496)],[23,31,63,95,127,191,255,279,287,319,351,383,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨8,307963280787,0,5737786761662,[(23, -1359767275060),(15, 20669917330620)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,7999892263217,0,51889360656242,[(15, -17789727581530)],[47,63,111,127,175,191,239,255,303,319,367,383,431,447,495,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨10,3865908797093,0,27085459859498,[(47, 24803900796744),(31, -21347673097836)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨11,4433913986962,0,30769323239703,[(15, 40163799745)],[79,95,111,127,239,255,335,351,367,383,495,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨12,299930520838,0,5965422442959,[(79, 24803900796744),(31, 48196559694)],[95,127,255,351,383,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,7991859503268,0,59808925319969,[(79, -21347673097836),(47, 48196559694)],[111,127,239,255,367,383,495,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨14,3857876037144,0,30871041057101,[(111, 28937884262868),(95, -24905618614142),(63, 56229319643)],[127,255,383,511]⟩] (List.replicate 47 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨15,4150048986022,0,29074441182001,[(47, 23099059663170)],[175,191,239,255,431,447,495,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨16,16065519898,0,136556919133,[(175, 28937884262868),(63, 26948902940365)],[191,255,447,511]⟩] (List.replicate 47 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,4142016226073,0,33144162568533,[(175, 56229319643),(111, 26948902940365)],[239,255,495,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,8032759949,0,72294839541,[(239, 33071867728992),(191, 64262079592),(127, 30798746217560)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,4161960531950,0,25003619043507,[(7, 32131039796)],[263,271,279,287,303,319,335,351,367,383,431,447,495,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨20,4433913986962,0,30769323239703,[(263, -1359767275060),(15, 40163799745)],[271,287,303,319,335,351,367,383,431,447,495,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,27977065826,0,4333701712887,[(263, 20669917330620),(23, 40163799745)],[279,287,319,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,299930520838,0,5965422442959,[(279, -1631720730072),(271, 24803900796744),(31, 48196559694)],[287,319,351,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨23,7991859503268,0,59808925319969,[(271, -21347673097836),(47, 48196559694)],[303,319,367,383,431,447,495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,3857876037144,0,30871041057101,[(303, 28937884262868),(287, -24905618614142),(63, 56229319643)],[319,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,4425881227013,0,35122909627175,[(271, 48196559694),(79, 48196559694)],[335,351,367,383,495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,291897760889,0,6185025364307,[(335, 28937884262868),(287, 56229319643),(95, 56229319643)],[351,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,7983826743319,0,67720457223747,[(335, -24905618614142),(303, 56229319643),(111, 56229319643)],[367,383,495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,3849843277195,0,34648589494755,[(367, 33071867728992),(351, -28463564130448),(319, 64262079592),(127, 64262079592)],[383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨29,4142016226073,0,33144162568533,[(303, 26948902940365),(175, 56229319643)],[431,447,495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨30,8032759949,0,72294839541,[(431, 33071867728992),(319, 30798746217560),(191, 64262079592)],[447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨31,4133983466124,0,37205851195116,[(431, 64262079592),(367, 30798746217560),(239, 64262079592)],[495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨32,0,0,0,[(495, 37205851195116),(447, 72294839541),(383, 34648589494755),(255, 72294839541)],[511]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,263,271,279,287,303,319,335,351,367,383,431,447,495]⟩
def initial : Sparse.Cells := [(32, 270, 2112775160499423),(31, 45, -907338983252076),(30, 60, 250776315139350),(29, 12, -260024799124635),(28, 120, -3277014880105650),(27, 24, -1195912576186947),(26, 36, -194832207767958),(25, 9, -252608717129556),(24, 36, -1007875254754098),(23, 9, -434473609218561),(22, 18, -137241705282894),(21, 6, -50014680122157),(20, 6, -168974976992829),(19, 3, -80828165993676),(18, 45, 206667707415174),(17, 9, -191921020833366),(16, 12, 12287947482915),(15, 3, -68260004328288),(14, 24, -651287082971847),(13, 6, -285523122106197),(12, 9, -66940935351681),(11, 3, -84067509173973),(10, 9, -248805827440686),(9, 3, -137557183317798),(8, 6, -57574307926104),(7, 3, -31316757519576),(6, 3, -84188000573208),(5, 3, -80924559113064),(4, 1, -23864614384087),(3, 2, -47729228768174),(2, 1, -23880679903985),(1, 1, -23880679903985),(0, 1, -23888712663934)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,31,[]⟩,⟨2,30,[]⟩,⟨3,29,[]⟩]
def batchB003 : List Choice := [⟨5,29,[]⟩,⟨7,28,[]⟩,⟨15,4,[]⟩]
def batchB006 : List Choice := [⟨23,72,[]⟩,⟨31,10,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨79,0,[]⟩,⟨95,1,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩,⟨255,0,[]⟩]
def batchB018 : List Choice := [⟨263,4,[]⟩,⟨271,0,[]⟩,⟨279,13,[]⟩,⟨287,1,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨335,0,[]⟩,⟨351,0,[]⟩,⟨367,0,[]⟩,⟨383,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩,⟨495,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB003) (HAppend.hAppend batchB006 batchB018))⟩
end NOTTKernel.R07744

namespace NOTTKernel.R07744
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07744

namespace NOTTKernel.R07744
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07744

namespace NOTTKernel.R07744
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07744

namespace NOTTKernel.R07744
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07744

namespace NOTTKernel.R07744
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07744

namespace NOTTKernel.R07744
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07744

namespace NOTTKernel.R07744
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB018 : batchB018.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07744

namespace NOTTKernel.R07744
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB003) (Sparse.both passB006 passB018))
end NOTTKernel.R07744

namespace NOTTKernel.R07744
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,15,47,7],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07744
