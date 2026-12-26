import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08048
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,3,23],7)
def packet : Insertion.Rows.Replay.Packet := ⟨11400480000000000,114032921960695701600,[1,1,1,2,1,3,2,5,1,4,9,2,5,4,14,9,32,4,13,13,58],[[3676861752472241424000000,0,3,4],[2325691530884855952000000,0,4,5],[1287961457041795536000000,0,5,6],[1297363133176896240000000,15],[898825994173598400000000,1,5],[20969108471998814400000000,1,6],[40174229565288000000000,1,0],[40174229565288000000000,1,1],[40174229565288000000000,1,2],[40174229565288000000000,1,3],[40174229565288000000000,1,4],[1,33,5,0,38920893995306887200000000000],[1,34,5,1,38920893995306887200000000000],[1,33,7,0,38920893995306887200000000000],[1,34,7,1,12973631331768962400000000000],[1,33,15,0,38920893995306887200000000000],[1,34,15,1,7784178799061377440000000000],[1,33,21,0,38920893995306887200000000000],[1,34,21,1,38920893995306887200000000000],[1,33,23,0,77841787990613774400000000000],[1,34,23,1,19460446997653443600000000000],[1,33,31,0,116762681985920661600000000000],[1,34,31,1,12973631331768962400000000000],[1,33,39,0,38920893995306887200000000000],[1,34,39,1,7784178799061377440000000000],[1,33,47,0,77841787990613774400000000000],[1,34,47,1,5560127713615269600000000000],[1,33,55,0,116762681985920661600000000000],[1,34,55,1,12973631331768962400000000000],[1,33,63,0,311367151962455097600000000000],[1,34,63,1,9730223498826721800000000000],[1,33,87,0,77841787990613774400000000000],[1,34,87,1,19460446997653443600000000000],[1,33,95,0,194604469976534436000000000000],[1,34,95,1,14969574613579572000000000000],[1,33,119,0,194604469976534436000000000000],[1,34,119,1,14969574613579572000000000000],[1,33,127,0,700576091915523969600000000000],[1,34,127,1,12078898136474551200000000000]]⟩
def wire : List Int := (([7,7,-2601877192422,21,0,0,0,193577863511,0,0,1,1,0,193225472826,0,1,0,352390685,2,1,0,193225472826,0,1,0,352390685,3,2,1,192873082141,0,2,2,704781370,1,704781370,5,2,1,192873082141,-3413969762265,1,1,704781370,7,3,1,192520691456] ++ [-1137989920755,2,5,1057172055,3,1057172055,11,3,1,192520691456,0,1,3,1057172055,15,4,1,192168300771,-682793952453,2,11,1409562740,7,1409562740,21,3,1,192520691456,-3413969762265,1,5,3226238701668,23,4,1,192168300771,-1706984881133,2,21,1409562740,7,3226591092353,31,5,1,191815910086,-1137989920755,2]) ++ ([23,1761953425,15,1761953425,35,3,1,184988975558,0,1,3,2063646715498,39,4,1,184636584873,-682793952453,2,35,1409562740,7,2071530822081,43,4,1,184636584873,0,2,35,1409562740,11,2071530822081,47,5,1,184284194188,-487709966038,3,43,1761953425,39,1761953425,15,2079414928664,55,5,1,184284194188] ++ ([-1137989920755,2,39,3226943483038,23,39420532915,63,6,1,183931803503,-853492440567,3,55,2114344110,47,2114344110,31,47304639498,87,5,1,8236497268,-1706984881133,1,23,2049402201172,95,6,1,7884106583,-1313065293179,2,87,2114344110,31,2233334004675,119,6,1,352390685,-1313065293179,2,87,47304639498,55,1103590821018,127,7] ++ [1,0,-1059507857255,3,119,2466734795,95,55188746081,63,1287522624521])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,35,39,43,47,55,63,87,95,119,127],21,127,-2601877192422,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,193577863511,0,1340113124294,[],[0,1,2,3,5,7,11,15,21,23,31,35,39,43,47,55,63,87,95,119,127]⟩] [⟨1,193225472826,0,1339760733609,[(0, 352390685)],[1,3,5,7,11,15,21,23,31,35,39,43,47,55,63,87,95,119,127]⟩]) (HAppend.hAppend [⟨2,193225472826,0,1339760733609,[(0, 352390685)],[2,3,7,11,15,23,31,35,39,43,47,55,63,87,95,119,127]⟩] [⟨3,192873082141,0,1339055952239,[(2, 704781370),(1, 704781370)],[3,7,11,15,23,31,35,39,43,47,55,63,87,95,119,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,192873082141,-3413969762265,1339055952239,[(1, 704781370)],[5,7,15,21,23,31,39,47,55,63,87,95,119,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,192520691456,-1137989920755,1337998780184,[(5, 1057172055),(3, 1057172055)],[7,15,23,31,39,47,55,63,87,95,119,127]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,192520691456,0,1337998780184,[(3, 1057172055)],[11,15,31,43,47,63,95,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,192168300771,-682793952453,1336589217444,[(11, 1409562740),(7, 1409562740)],[15,31,47,63,95,127]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,192520691456,-3413969762265,1146887651468,[(5, 3226238701668)],[21,23,31,55,63,87,95,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,192168300771,-1706984881133,1145478088728,[(21, 1409562740),(7, 3226591092353)],[23,31,55,63,87,95,119,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,191815910086,-1137989920755,1334827264019,[(23, 1761953425),(15, 1761953425)],[31,63,95,127]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,184988975558,0,1292808484796,[(3, 2063646715498)],[35,39,43,47,55,63,119,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨12,184636584873,-682793952453,1291398922056,[(35, 1409562740),(7, 2071530822081)],[39,47,55,63,119,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,184636584873,0,1291398922056,[(35, 1409562740),(11, 2071530822081)],[43,47,63,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,184284194188,-487709966038,1289636968631,[(43, 1761953425),(39, 1761953425),(15, 2079414928664)],[47,63,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,184284194188,-1137989920755,1106057555813,[(39, 3226943483038),(23, 39420532915)],[55,63,119,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,183931803503,-853492440567,1287522624521,[(55, 2114344110),(47, 2114344110),(31, 47304639498)],[63,127]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨17,8236497268,-1706984881133,49771374293,[(23, 2049402201172)],[87,95,119,127]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,7884106583,-1313065293179,55188746081,[(87, 2114344110),(31, 2233334004675)],[95,127]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨19,352390685,-1313065293179,2466734795,[(87, 47304639498),(55, 1103590821018)],[119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨20,0,-1059507857255,0,[(119, 2466734795),(95, 55188746081),(63, 1287522624521)],[127]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,35,39,43,47,55,63,87,95,119]⟩
def initial : Sparse.Cells := [(20, 58, 36599740987653),(19, 13, 19900097876742),(18, 13, 3274940517169),(17, 4, 3876982256320),(16, 32, -28525542642326),(15, 9, 5901579673268),(14, 14, -14190988827918),(13, 4, -2127991536720),(12, 5, -6070193325216),(11, 2, -1074346609738),(10, 9, -20710505157666),(9, 4, -4320626548368),(8, 1, -2788551080964),(7, 5, -16405736190125),(6, 2, -5199525696624),(5, 3, -11213258307201),(4, 1, -6014789782632),(3, 2, -5201640040734),(2, 1, -2601524801737),(1, 1, -2601524801737),(0, 1, -2601877192422)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,26,[]⟩,⟨5,47,[34,35]⟩,⟨7,10,[]⟩]
def batchB003 : List Choice := [⟨11,21,[1,10,12,17]⟩,⟨15,16,[1,2,7,8,11,12]⟩,⟨21,5,[]⟩,⟨23,2,[]⟩,⟨31,1,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB003)⟩
end NOTTKernel.R08048

namespace NOTTKernel.R08048
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08048

namespace NOTTKernel.R08048
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08048

namespace NOTTKernel.R08048
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08048

namespace NOTTKernel.R08048
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08048

namespace NOTTKernel.R08048
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08048

namespace NOTTKernel.R08048
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB003)
end NOTTKernel.R08048

namespace NOTTKernel.R08048
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,3,23],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08048
