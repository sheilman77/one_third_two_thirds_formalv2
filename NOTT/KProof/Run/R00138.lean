import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00138
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,0,7,7,31],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10007178536498,[],[[131288779240800000,4,1,2],[43435561037960000,7,2,3],[23309096429810000000,1,6],[2013671966029000000000,5,3,6],[10255052140000000,1,0],[10255052140000000,1,1],[10255052140000000,1,2],[10255052140000000,1,3],[10255052140000000,1,4],[10255052140000000,1,5]]⟩
def wire : List Int := (([7,3,-16653907842501,20,0,0,0,5525903741178,0,0,1,1,1,5620456467252,0,1,0,-94552726074,2,1,1,4116412212269,0,1,0,1409491528909,3,2,1,4210964938343,0,2,2,-189105452148,1,2818983057818,5,2,1,1413593549765,0,1,1,8413725834974,7,3,1,4102020856] ++ [0,2,5,4228474586727,3,12620588752461,8,1,1,5841090407702,0,1,0,-315186666524,9,2,1,5935643133776,0,2,8,-189105452148,1,-630373333048,10,2,1,4431598878793,0,2,8,2818983057818,2,-630373333048,11,3,1,4526151604867,0,3,10,-283658178222,9,4228474586727,3,-945559999572,13,3]) ++ ([1,1728780216289,0,2,9,12620588752461,5,-945559999572,15,4,1,319288687380,0,3,13,5637966115636,11,16827451669948,7,-1260746666096,23,4,1,3076515642,0,1,7,4102020856,31,5,1,318263182166,0,2,23,-1575933332620,15,5127526070,39,4,1,3076515642,0,1,7,4102020856,47,5] ++ [1,318263182166,0,2,39,-1575933332620,15,5127526070,55,5,1,2051010428,0,2,39,5127526070,23,5127526070,63,6,1,317237676952,0,3,55,-1891119999144,47,6153031284,31,6153031284,95,6,1,1025505214,0,1,31,1903426061712,127,7,1,0,0,2,95,7178536498,63,2220663738664]))
def view : Image := ⟨[0,1,2,3,5,7,8,9,10,11,13,15,23,31,39,47,55,63,95,127],20,127,-16653907842501,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5525903741178,0,12886420982073,[],[0,1,2,3,5,7,8,9,10,11,13,15,23,31,39,47,55,63,95,127]⟩] [⟨1,5620456467252,0,12980973708147,[(0, -94552726074)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127]⟩]) (HAppend.hAppend [⟨2,4116412212269,0,12770256586759,[(0, 1409491528909)],[2,3,7,10,11,15,23,31,39,47,55,63,95,127]⟩] [⟨3,4210964938343,0,12959362038907,[(2, -189105452148),(1, 2818983057818)],[3,7,11,15,23,31,39,47,55,63,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1413593549765,0,4567247873173,[(1, 8413725834974)],[5,7,13,15,23,31,39,47,55,63,95,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,4102020856,0,338773286446,[(5, 4228474586727),(3, 12620588752461)],[7,15,23,31,39,47,55,63,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,5841090407702,0,19985181540229,[(0, -315186666524)],[8,9,10,11,13,15,31,47,63,95,127]⟩] [⟨7,5935643133776,0,20174286992377,[(8, -189105452148),(1, -630373333048)],[9,11,13,15,31,47,63,95,127]⟩]) (HAppend.hAppend [⟨8,4431598878793,0,18459525616006,[(8, 2818983057818),(2, -630373333048)],[10,11,15,31,47,63,95,127]⟩] [⟨9,4526151604867,0,18743183794228,[(10, -283658178222),(9, 4228474586727),(3, -945559999572)],[11,15,31,47,63,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨10,1728780216289,0,7553698239916,[(9, 12620588752461),(5, -945559999572)],[13,15,31,47,63,95,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨11,319288687380,0,1915732124280,[(13, 5637966115636),(11, 16827451669948),(7, -1260746666096)],[15,31,47,63,95,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,3076515642,0,334671265590,[(7, 4102020856)],[23,31,55,63,95,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,318263182166,0,1910604598210,[(23, -1575933332620),(15, 5127526070)],[31,63,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,3076515642,0,334671265590,[(7, 4102020856)],[39,47,55,63,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,318263182166,0,2226816769948,[(39, -1575933332620),(15, 5127526070)],[47,63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,2051010428,0,329543739520,[(39, 5127526070),(23, 5127526070)],[55,63,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,317237676952,0,2220663738664,[(55, -1891119999144),(47, 6153031284),(31, 6153031284)],[63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨18,1025505214,0,7178536498,[(31, 1903426061712)],[95,127]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,0,0,0,[(95, 7178536498),(63, 2220663738664)],[127]⟩])))))).toArray,[1,2,3,5,7,8,9,10,11,13,15,23,31,39,47,55,63,95]⟩
def initial : Sparse.Cells := [(19, 51, 40491053149279),(18, 15, 15035059324317),(17, 36, -54595578814412),(16, 6, -16400786555342),(15, 15, -13516331601363),(14, 3, -8215775855881),(13, 15, -13516331601363),(12, 3, -8215775855881),(11, 12, -634286060462),(10, 3, -18576151091047),(9, 6, -87926421419274),(8, 2, -30024901097847),(7, 2, -34537033862796),(6, 1, -16969094509025),(5, 3, -8228081918449),(4, 1, -8334734733601),(3, 2, -29362999276497),(2, 1, -15244416313592),(1, 1, -16748460568575),(0, 1, -16653907842501)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,20,[]⟩,⟨2,22,[]⟩,⟨3,21,[]⟩]
def batchB003 : List Choice := [⟨5,54,[42]⟩,⟨7,27,[15]⟩,⟨8,0,[]⟩,⟨9,0,[]⟩,⟨10,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩]
def batchB011 : List Choice := [⟨23,9,[1]⟩,⟨31,0,[]⟩,⟨39,7,[]⟩,⟨47,0,[]⟩,⟨55,3,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB003 batchB011))⟩
end NOTTKernel.R00138

namespace NOTTKernel.R00138
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00138

namespace NOTTKernel.R00138
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00138

namespace NOTTKernel.R00138
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00138

namespace NOTTKernel.R00138
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00138

namespace NOTTKernel.R00138
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00138

namespace NOTTKernel.R00138
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB011 : batchB011.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00138

namespace NOTTKernel.R00138
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB003 passB011))
end NOTTKernel.R00138

namespace NOTTKernel.R00138
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,0,7,7,31],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00138
