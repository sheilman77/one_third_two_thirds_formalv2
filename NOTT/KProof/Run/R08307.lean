import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08307
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,15,55],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003961866880,[],[[358623788210100000,0,3,4],[599908057032400000,0,4,5],[4151767809350000000,1,7],[4952333600000000,1,0],[4952333600000000,1,1],[4952333600000000,1,2],[4952333600000000,1,3],[4952333600000000,1,4],[4952333600000000,1,5],[4952333600000000,1,6]]⟩
def wire : List Int := (([8,7,-7103256602797,24,0,0,0,418643414455,0,0,1,1,0,418148181095,0,1,0,495233360,2,1,0,418148181095,0,1,0,495233360,3,2,1,417652947735,0,2,2,990466720,1,990466720,5,2,1,417652947735,0,1,1,990466720,7,3,1,417157714375] ++ [0,2,5,1485700080,3,1485700080,11,3,1,417157714375,0,1,3,1485700080,15,4,1,416662481015,0,2,11,1980933440,7,1980933440,21,3,1,417157714375,0,1,5,3587723582181,23,4,1,416662481015,0,2,21,1980933440,7,3588218815541,31,5,1,416167247655,0,2]) ++ ([23,2476166800,15,2476166800,37,3,1,417157714375,0,1,5,6000566270404,39,4,1,416662481015,0,2,37,1980933440,7,6001061503764,47,5,1,416167247655,0,2,39,2476166800,15,6001556737124,53,4,1,416662481015,0,2,37,3588218815541,21,1980933440,55,5,1,416167247655,0,3] ++ ([53,2476166800,39,3588714048901,23,2476166800,63,6,1,415672014295,0,3,55,2971400160,47,2971400160,31,2971400160,79,5,1,416167247655,0,1,15,2476166800,95,6,1,415672014295,0,2,79,2971400160,31,2971400160,111,6,1,415672014295,0,2,79,6002051970484,47,2971400160,127,7] ++ [1,415176780935,0,3,111,3466633520,95,3466633520,63,3466633520,183,6,1,990466720,0,1,55,2491060685610,191,7,1,495233360,0,2,183,3466633520,63,2906237466545,255,8,1,0,0,2,191,3961866880,127,3321414247480])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,183,191,255],24,255,-7103256602797,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,418643414455,0,2920599233985,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,183,191,255]⟩] [⟨1,418148181095,0,2920104000625,[(0, 495233360)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,183,191,255]⟩]) (HAppend.hAppend [⟨2,418148181095,0,2920104000625,[(0, 495233360)],[2,3,7,11,15,23,31,39,47,55,63,79,95,111,127,183,191,255]⟩] (HAppend.hAppend [⟨3,417652947735,0,2919113533905,[(2, 990466720),(1, 990466720)],[3,7,11,15,23,31,39,47,55,63,79,95,111,127,183,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,417652947735,0,2919113533905,[(1, 990466720)],[5,7,15,21,23,31,37,39,47,53,55,63,79,95,111,127,183,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,417157714375,0,2917627833825,[(5, 1485700080),(3, 1485700080)],[7,15,23,31,39,47,55,63,79,95,111,127,183,191,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨6,417157714375,0,2917627833825,[(3, 1485700080)],[11,15,31,47,63,79,95,111,127,191,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,416662481015,0,2915646900385,[(11, 1980933440),(7, 1980933440)],[15,31,47,63,79,95,111,127,191,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨8,417157714375,0,2502946286250,[(5, 3587723582181)],[21,23,31,53,55,63,95,127,183,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,416662481015,0,2500965352810,[(21, 1980933440),(7, 3588218815541)],[23,31,55,63,95,127,183,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,416167247655,0,2913170733585,[(23, 2476166800),(15, 2476166800)],[31,63,95,127,191,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend [⟨11,417157714375,0,2917627833825,[(5, 6000566270404)],[37,39,47,53,55,63,111,127,183,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨12,416662481015,0,2915646900385,[(37, 1980933440),(7, 6001061503764)],[39,47,55,63,111,127,183,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,416167247655,0,2913170733585,[(39, 2476166800),(15, 6001556737124)],[47,63,111,127,191,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨14,416662481015,0,2500965352810,[(37, 3588218815541),(21, 1980933440)],[53,55,63,127,183,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,416167247655,0,2498489186010,[(53, 2476166800),(39, 3588714048901),(23, 2476166800)],[55,63,127,183,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,415672014295,0,2910199333425,[(55, 2971400160),(47, 2971400160),(31, 2971400160)],[63,127,191,255]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨17,416167247655,0,3327852281160,[(15, 2476166800)],[79,95,111,127,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,415672014295,0,3324880881000,[(79, 2971400160),(31, 2971400160)],[95,127,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨19,415672014295,0,3324880881000,[(79, 6002051970484),(47, 2971400160)],[111,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,415176780935,0,3321414247480,[(111, 3466633520),(95, 3466633520),(63, 3466633520)],[127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 55 (default : Site)) (HAppend.hAppend [⟨21,990466720,0,7428500400,[(55, 2491060685610)],[183,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨22,495233360,0,3961866880,[(183, 3466633520),(63, 2906237466545)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨23,0,0,0,[(191, 3961866880),(127, 3321414247480)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,183,191]⟩
def initial : Sparse.Cells := [(23, 94, 58484336373592),(22, 38, 36813893574534),(21, 10, 19810107504760),(20, 56, -164479306001262),(19, 14, -15312865846782),(18, 14, -84955042302914),(17, 5, -35479140511985),(16, 28, -64405529328686),(15, 10, -5100499351340),(14, 2, -1025052203868),(13, 9, -9870727788657),(12, 4, -4396894795492),(11, 1, -1101204632313),(10, 9, -49517501393169),(9, 4, -14048265548384),(8, 1, -3514047320536),(7, 5, -35491521345985),(6, 2, -14200570405274),(5, 3, -21300855607911),(4, 1, -7101770902717),(3, 2, -14203541805434),(2, 1, -7102761369437),(1, 1, -7102761369437),(0, 1, -7103256602797)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,91,[]⟩]
def batchB001 : List Choice := [⟨5,55,[]⟩,⟨7,27,[]⟩]
def batchB003 : List Choice := [⟨11,36,[25]⟩,⟨15,14,[6]⟩,⟨21,4,[]⟩,⟨23,3,[]⟩,⟨31,5,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨79,6,[]⟩,⟨95,1,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB003))⟩
end NOTTKernel.R08307

namespace NOTTKernel.R08307
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08307

namespace NOTTKernel.R08307
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08307

namespace NOTTKernel.R08307
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08307

namespace NOTTKernel.R08307
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08307

namespace NOTTKernel.R08307
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08307

namespace NOTTKernel.R08307
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08307

namespace NOTTKernel.R08307
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB003))
end NOTTKernel.R08307

namespace NOTTKernel.R08307
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,15,55],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08307
