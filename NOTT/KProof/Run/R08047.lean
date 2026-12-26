import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08047
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,3,21],7)
def packet : Insertion.Rows.Replay.Packet := ⟨30240000000000,302469168518485920,[1,1,1,2,1,3,2,5,1,4,9,2,5,4,14,9,32,1,5,14,14,60],[[8858364643101456000000,0,3,4],[7394765615247024000000,0,4,5],[4034474952274368000000,0,5,6],[3114156357425232000000,15],[42575473989216000000,4,3,4],[3328409339136000000000,1,5],[53604239310619200000000,1,6],[98812169265600000000,1,0],[98812169265600000000,1,1],[98812169265600000000,1,2],[98812169265600000000,1,3],[98812169265600000000,1,4],[1,33,5,0,93424690722756960000000000],[1,34,5,1,93424690722756960000000000],[1,33,7,0,93424690722756960000000000],[1,34,7,1,31141563574252320000000000],[1,33,15,0,93424690722756960000000000],[1,34,15,1,18684938144551392000000000],[1,33,21,0,93424690722756960000000000],[1,34,21,1,93424690722756960000000000],[1,33,23,0,186849381445513920000000000],[1,34,23,1,46712345361378480000000000],[1,33,31,0,280274072168270880000000000],[1,34,31,1,31141563574252320000000000],[1,33,39,0,93424690722756960000000000],[1,34,39,1,18684938144551392000000000],[1,33,47,0,186849381445513920000000000],[1,34,47,1,13346384388965280000000000],[1,33,55,0,280274072168270880000000000],[1,34,55,1,31141563574252320000000000],[1,33,63,0,747397525782055680000000000],[1,34,63,1,23356172680689240000000000],[1,33,85,0,93424690722756960000000000],[1,34,85,1,93424690722756960000000000],[1,33,87,0,280274072168270880000000000],[1,34,87,1,56054814433654176000000000],[1,33,95,0,560548144336541760000000000],[1,34,95,1,40039153166895840000000000],[1,33,119,0,560548144336541760000000000],[1,34,119,1,40039153166895840000000000],[1,33,127,0,1868493814455139200000000000],[1,34,127,1,31141563574252320000000000]]⟩
def wire : List Int := (([7,7,-2775772969705,22,0,0,0,189903139866,0,0,1,1,0,189576380047,0,1,0,326759819,2,1,0,189576380047,0,1,0,326759819,3,2,1,190274585343,0,2,2,-1396410592,1,-1396410592,5,2,1,190274585343,-3089440830779,1,1,-1396410592,7,3,1,190972790639] ++ [-1029813610260,2,5,-2094615888,3,-2094615888,11,3,1,174843669276,0,1,3,46292748201,15,4,1,175541874572,-617888166156,2,11,-2792821184,7,61723664268,21,3,1,203002051544,-3089440830779,1,5,2891170988666,23,4,1,203700256840,-1544720415390,2,21,-2792821184,7,2878443522465,31,5,1,188269340773,-1029813610260,2]) ++ ([23,77154580335,15,-63637331005,35,3,1,179267940703,0,1,3,2478378933671,39,4,1,179966145999,-617888166156,2,35,-2792821184,7,2489385578311,43,4,1,163837024636,0,2,35,61723664268,11,2489385578311,47,5,1,164535229932,-441348690112,3,43,-3491026480,39,77154580335,15,2500392222951,55,5,1,192693612200] ++ ([-1029813610260,2,39,2865716056264,23,55033223200,63,6,1,177262696133,-772360207695,3,55,92585496402,47,-76364797206,31,66039867840,85,4,1,25739355411,-3089440830779,1,21,2043202554464,87,5,1,26437560707,-1853664498468,2,85,-3491026480,23,2220465250597,95,6,1,11006644640,-1324046070334,2,87,92585496402,31,2397727946730,119,6] ++ [1,15430916067,-1324046070334,2,87,66039867840,55,1063576176798,127,7,1,0,-1029813610260,3,119,108016412469,95,77046512480,63,1240838872931])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,35,39,43,47,55,63,85,87,95,119,127],22,127,-2775772969705,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,189903139866,0,1285671686010,[],[0,1,2,3,5,7,11,15,21,23,31,35,39,43,47,55,63,85,87,95,119,127]⟩] [⟨1,189576380047,0,1285344926191,[(0, 326759819)],[1,3,5,7,11,15,21,23,31,35,39,43,47,55,63,85,87,95,119,127]⟩]) (HAppend.hAppend [⟨2,189576380047,0,1285344926191,[(0, 326759819)],[2,3,7,11,15,23,31,35,39,43,47,55,63,87,95,119,127]⟩] (HAppend.hAppend [⟨3,190274585343,0,1286741336783,[(2, -1396410592),(1, -1396410592)],[3,7,11,15,23,31,35,39,43,47,55,63,87,95,119,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,190274585343,-3089440830779,1302870458146,[(1, -1396410592)],[5,7,15,21,23,31,39,47,55,63,85,87,95,119,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,190972790639,-1029813610260,1304965074034,[(5, -2094615888),(3, -2094615888)],[7,15,23,31,39,47,55,63,87,95,119,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,174843669276,0,1240448588582,[(3, 46292748201)],[11,15,31,43,47,63,95,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,175541874572,-617888166156,1243241409766,[(11, -2792821184),(7, 61723664268)],[15,31,47,63,95,127]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,203002051544,-3089440830779,1223832991283,[(5, 2891170988666)],[21,23,31,55,63,85,87,95,119,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,203700256840,-1544720415390,1226625812467,[(21, -2792821184),(7, 2878443522465)],[23,31,55,63,87,95,119,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,188269340773,-1029813610260,1306878740771,[(23, 77154580335),(15, -63637331005)],[31,63,95,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨11,179267940703,0,1222706713513,[(3, 2478378933671)],[35,39,43,47,55,63,119,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,179966145999,-617888166156,1241628656060,[(35, -2792821184),(7, 2489385578311)],[39,47,55,63,119,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨13,163837024636,0,1160983049245,[(35, 61723664268),(11, 2489385578311)],[43,47,63,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,164535229932,-441348690112,1164474075725,[(43, -3491026480),(39, 77154580335),(15, 2500392222951)],[47,63,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,192693612200,-1029813610260,1171592589267,[(39, 2865716056264),(23, 55033223200)],[55,63,119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,177262696133,-772360207695,1240838872931,[(55, 92585496402),(47, -76364797206),(31, 66039867840)],[63,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 21 (default : Site)) [⟨17,25739355411,-3089440830779,166140982402,[(21, 2043202554464)],[85,87,95,119,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨18,26437560707,-1853664498468,169632008882,[(85, -3491026480),(23, 2220465250597)],[87,95,119,127]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,11006644640,-1324046070334,77046512480,[(87, 92585496402),(31, 2397727946730)],[95,127]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨20,15430916067,-1324046070334,108016412469,[(87, 66039867840),(55, 1063576176798)],[119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,0,-1029813610260,0,[(119, 108016412469),(95, 77046512480),(63, 1240838872931)],[127]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,35,39,43,47,55,63,85,87,95,119]⟩
def initial : Sparse.Cells := [(21, 60, 33072190224941),(20, 14, 16299294838841),(19, 14, 1733949290165),(18, 5, 2177632811521),(17, 1, -931909908127),(16, 32, -27258778787135),(15, 9, 4219277096934),(14, 14, -9350414477431),(13, 4, -955808633010),(12, 5, -4560608820927),(11, 2, -596927373614),(10, 9, -22486162523940),(9, 4, -5768827256259),(8, 1, -2975112462591),(7, 5, -16707766933996),(6, 2, -5461099744554),(5, 3, -11426252539878),(4, 1, -5866283451257),(3, 2, -5553685240956),(2, 1, -2775446209886),(1, 1, -2775446209886),(0, 1, -2775772969705)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,26,[]⟩,⟨5,57,[31,32,47,49,50,51,52,53,54]⟩]
def batchB002 : List Choice := [⟨7,12,[]⟩,⟨11,26,[1,12,13,15,22,23,25]⟩,⟨15,18,[1,2,7,8,13,14,15,17]⟩,⟨21,17,[9,10,11,12,13,14]⟩,⟨23,2,[]⟩,⟨31,3,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩]
def batchB014 : List Choice := [⟨85,14,[1,2,3,4,5,6,7]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB014))⟩
end NOTTKernel.R08047

namespace NOTTKernel.R08047
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08047

namespace NOTTKernel.R08047
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08047

namespace NOTTKernel.R08047
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08047

namespace NOTTKernel.R08047
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08047

namespace NOTTKernel.R08047
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08047

namespace NOTTKernel.R08047
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB014 : batchB014.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08047

namespace NOTTKernel.R08047
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB014))
end NOTTKernel.R08047

namespace NOTTKernel.R08047
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,3,21],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08047
