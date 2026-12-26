import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01847
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,2,31],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003169965154,[],[[40220146673500000,0,2,3],[733790100211200000,0,3,4],[101909269847800000,0,5,6],[6204024163370000,7,2,3],[6208552685020000000,1,6],[4528521650000000,1,0],[4528521650000000,1,1],[4528521650000000,1,2],[4528521650000000,1,3],[4528521650000000,1,4],[4528521650000000,1,5]]⟩
def wire : List Int := (([7,2,-7919811586145,27,0,0,0,623572381491,0,0,1,1,0,777320549907,0,1,0,-153748168416,2,1,1,623119529326,0,1,0,452852165,3,2,1,776867697742,0,2,2,-307496336832,1,905704330,5,2,1,2264260825,0,1,1,1550112578164,7,3,1,1811408660] ++ ([0,2,5,1358556495,3,2325168867246,9,2,1,1397270114079,0,1,1,-837697661609,11,3,1,1396817261914,0,2,9,1358556495,3,-1457647225781,13,3,1,622213824997,0,2,9,2325168867246,5,-1859848692516,15,4,1,621760972832,0,3,13,1811408660,11,3100225156328,7,-2479798256688,18,2] ++ [1,622666677161,0,1,2,7338806706442,19,3,1,776414845577,0,2,18,-461244505248,3,7339259558607,23,4,1,1358556495,0,2,19,3100225156328,7,7339712410772,27,4,1,1396364409749,0,2,19,-2077596789953,11,1811408660,31,5,1,621308120667,0,3,27,3875281445410,23,-3099747820860,15,2264260825])) ++ ([34,2,1,622666677161,0,1,2,905704330,35,3,1,776414845577,0,2,34,-461244505248,3,1358556495,39,4,1,1358556495,0,2,35,3100225156328,7,1811408660,43,4,1,1396364409749,0,2,35,-2077596789953,11,1811408660,47,5,1,621308120667,0,3,43,3875281445410,39,-3099747820860] ++ ([15,2264260825,50,3,1,622213824996,0,2,34,7339259558607,18,1358556495,51,4,1,775961993412,0,3,50,-614992673664,35,7339712410772,19,1811408660,55,5,1,905704330,0,3,51,3875281445410,39,7340165262937,23,2264260825,59,5,1,1395911557584,0,3,51,-2697546354125,43,2264260825,27,2264260825] ++ [63,6,1,620855268502,0,4,59,4650337734492,55,-3719697385032,47,2717112990,31,2717112990,95,6,1,452852165,0,1,31,4744224309490,127,7,1,0,0,2,95,3169965155,63,4345986879514])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,34,35,39,43,47,50,51,55,59,63,95,127],27,127,-7919811586145,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,623572381491,0,2648490546547,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,34,35,39,43,47,50,51,55,59,63,95,127]⟩] [⟨1,777320549907,0,2802238714963,[(0, -153748168416)],[1,3,5,7,9,11,13,15,19,23,27,31,35,39,43,47,51,55,59,63,95,127]⟩]) (HAppend.hAppend [⟨2,623119529326,0,3268440110718,[(0, 452852165)],[2,3,7,11,15,18,19,23,27,31,34,35,39,43,47,50,51,55,59,63,95,127]⟩] (HAppend.hAppend [⟨3,776867697742,0,3575936447550,[(2, -307496336832),(1, 905704330)],[3,7,11,15,19,23,27,31,35,39,43,47,51,55,59,63,95,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2264260825,0,1252126136799,[(1, 1550112578164)],[5,7,13,15,23,31,39,47,55,63,95,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,1811408660,0,1250767580304,[(5, 1358556495),(3, 2325168867246)],[7,15,23,31,39,47,55,63,95,127]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,1397270114079,0,6677948529235,[(1, -837697661609)],[9,11,13,15,27,31,43,47,59,63,95,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,1396817261914,0,7451193409657,[(9, 1358556495),(3, -1457647225781)],[11,15,27,31,43,47,59,63,95,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,622213824997,0,4352779661989,[(9, 2325168867246),(5, -1859848692516)],[13,15,31,47,63,95,127]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,621760972832,0,4350968253329,[(13, 1811408660),(11, 3100225156328),(7, -2479798256688)],[15,31,47,63,95,127]⟩] (List.replicate 2 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,622666677161,0,3267534406387,[(2, 7338806706442)],[18,19,23,27,31,50,51,55,59,63,95,127]⟩] (HAppend.hAppend [⟨11,776414845577,0,3728778911635,[(18, -461244505248),(3, 7339259558607)],[19,23,27,31,51,55,59,63,95,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨12,1358556495,0,628553755307,[(19, 3100225156328),(7, 7339712410772)],[23,31,55,63,95,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,1396364409749,0,8223985437914,[(19, -2077596789953),(11, 1811408660)],[27,31,59,63,95,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨14,621308120667,0,4348703992504,[(27, 3875281445410),(23, -3099747820860),(15, 2264260825)],[31,63,95,127]⟩] (List.replicate 2 (default : Site)))) (HAppend.hAppend [⟨15,622666677161,0,3887936822724,[(2, 905704330)],[34,35,39,43,47,50,51,55,59,63,127]⟩] (HAppend.hAppend [⟨16,776414845577,0,4349181327972,[(34, -461244505248),(3, 1358556495)],[35,39,43,47,51,55,59,63,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,1358556495,0,1248956171644,[(35, 3100225156328),(7, 1811408660)],[39,47,55,63,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨18,1396364409749,0,8223985437914,[(35, -2077596789953),(11, 1811408660)],[43,47,59,63,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨19,621308120667,0,4348703992504,[(43, 3875281445410),(39, -3099747820860),(15, 2264260825)],[47,63,127]⟩] (List.replicate 2 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,622213824996,0,3886578266228,[(34, 7339259558607),(18, 1358556495)],[50,51,55,59,63,127]⟩] (HAppend.hAppend [⟨21,775961993412,0,4501570939892,[(50, -614992673664),(35, 7339712410772),(19, 1811408660)],[51,55,59,63,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨22,905704330,0,626289494482,[(51, 3875281445410),(39, 7340165262937),(23, 2264260825)],[55,63,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨23,1395911557584,0,8996324614006,[(51, -2697546354125),(43, 2264260825),(27, 2264260825)],[59,63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨24,620855268502,0,4345986879514,[(59, 4650337734492),(55, -3719697385032),(47, 2717112990),(31, 2717112990)],[63,127]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨25,452852165,0,3169965155,[(31, 4744224309490)],[95,127]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,0,0,0,[(95, 3169965155),(63, 4345986879514)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,18,19,23,27,31,34,35,39,43,47,50,51,55,59,63,95]⟩
def initial : Sparse.Cells := [(26, 100, 70530807214188),(25, 20, 13626279728828),(24, 80, -290837822178860),(23, 20, -125299669845668),(22, 20, 44297878098960),(21, 8, -7703076910684),(20, 2, -1158386942086),(19, 20, -147299315479980),(18, 6, -59028548119110),(17, 6, -33541639854440),(16, 3, -24676489542951),(15, 1, -7918453029650),(14, 20, -81258206460972),(13, 6, -37014845112774),(12, 6, 10485766158232),(11, 3, -2662786536615),(10, 1, -580552027538),(9, 8, -59400443340330),(8, 2, -14969384417837),(7, 3, -28124702432280),(6, 1, -8911257416170),(5, 3, -18171260006453),(4, 1, -6523447176397),(3, 2, -16299509121043),(2, 1, -7919358733980),(1, 1, -8073559754561),(0, 1, -7919811586145)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,72,[]⟩]
def batchB001 : List Choice := [⟨3,32,[]⟩,⟨5,47,[]⟩]
def batchB003 : List Choice := [⟨7,17,[]⟩,⟨9,6,[]⟩,⟨11,4,[]⟩,⟨13,8,[]⟩,⟨15,3,[]⟩,⟨18,0,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨34,16,[]⟩,⟨35,10,[]⟩,⟨39,4,[]⟩,⟨43,2,[]⟩,⟨47,1,[]⟩,⟨50,0,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨59,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB003))⟩
end NOTTKernel.R01847

namespace NOTTKernel.R01847
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01847

namespace NOTTKernel.R01847
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01847

namespace NOTTKernel.R01847
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01847

namespace NOTTKernel.R01847
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01847

namespace NOTTKernel.R01847
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01847

namespace NOTTKernel.R01847
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01847

namespace NOTTKernel.R01847
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB003))
end NOTTKernel.R01847

namespace NOTTKernel.R01847
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,2,31],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01847
