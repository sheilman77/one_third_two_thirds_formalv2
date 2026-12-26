import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01991
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,7,5,77],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10037070763815,[],[[58275737252800000,4,4,5],[38874334482410000,7,5,6],[22297669489940000000,1,7],[1662300344724000000000,5,6,7],[1642375730989000,13,3,5,6],[46338454770000000,1,0],[46338454770000000,1,1],[46338454770000000,1,2],[46338454770000000,1,3],[46338454770000000,1,4],[46338454770000000,1,5],[46338454770000000,1,6]]⟩
def wire : List Int := ((([8,2,-17281561816953,34,0,0,0,2262203867330,0,0,1,1,0,2257570021853,0,1,0,4633845477,2,1,1,2299994758574,0,1,0,-37790891244,3,2,1,2295360913097,0,2,2,9267690954,1,-75581782488,5,2,1,4881458104661,0,1,1,-5247776165616,7,3,1,4961673732626] ++ [0,2,5,-240646883895,3,-7998938458587,9,2,1,610560445387,0,1,1,3294019152932,11,3,1,648351336631,0,2,9,-113372673732,3,4941028729398,13,3,1,3234448528195,0,2,9,-7871664248424,5,4941028729398,15,4,1,3314664156160,0,3,13,-320862511860,11,-10665251278116,7,6588038305864,18,2]) ++ ([1,1670178803849,0,1,2,1259631909450,19,3,1,1665544958372,0,2,18,13901536431,3,1889447864175,23,4,1,4331857777901,0,2,19,-10665251278116,7,2519263818900,27,4,1,18535381906,0,2,19,6588038305864,11,2519263818900,31,5,1,2684848201435,0,3,27,-13331564097645,23,8235047882330,15,3149079773625] ++ [39,4,1,2286093222145,0,1,7,10702322041924,47,5,1,639083645679,0,2,39,8235047882330,15,13377902552405,55,5,1,1656277267420,0,2,39,3149079773625,23,13377902552405,63,6,1,9267690954,0,3,55,9882057458796,47,3778895728350,31,16053483062886,69,3,1,5439657017977,0,1,5,-1674596739948])) ++ (([71,4,1,5519872645942,0,2,69,-320862511860,7,-2232795653264,77,4,1,3792647441511,0,2,69,6588038305864,13,-2232795653264,79,5,1,3872863069476,0,3,77,-401078139825,71,8235047882330,15,-2790994566580,87,5,1,4890056691217,0,2,71,3149079773625,23,-2790994566580,95,6,1,3243047114751,0,3] ++ [87,9882057458796,79,3778895728350,31,-3349193479896,103,5,1,2844292135461,0,2,71,13377902552405,39,-2790994566580,111,6,1,1197282558995,0,3,103,9882057458796,79,16053483062886,47,-3349193479896,119,6,1,2214476180736,0,3,103,3778895728350,87,16053483062886,55,-3349193479896,127,7,1,567466604270,0,4,119,11529067035262]) ++ ([111,4408711683075,95,18729063573367,63,-3907392393212,205,5,1,3225180837241,0,1,77,2837333021350,207,6,1,3305396465206,0,2,205,-481293767790,79,3404799625620,223,7,1,2675580510481,0,2,207,4408711683075,95,3972266229890,239,7,1,629815954725,0,2,207,18729063573367,111,3972266229890,255,8,1,0] ++ [0,3,239,5038527637800,223,21404644083848,127,4539732834160])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,205,207,223,239,255],34,255,-17281561816953,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2262203867330,0,9058803549766,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,205,207,223,239,255]⟩] (HAppend.hAppend [⟨1,2257570021853,0,9054169704289,[(0, 4633845477)],[1,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,205,207,223,239,255]⟩] [⟨2,2299994758574,0,10823819645441,[(0, -37790891244)],[2,3,7,11,15,18,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,2295360913097,0,10814551954487,[(2, 9267690954),(1, -75581782488)],[3,7,11,15,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,4881458104661,0,22409304939241,[(1, -5247776165616)],[5,7,13,15,23,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,205,207,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,4961673732626,0,23348606093552,[(5, -240646883895),(3, -7998938458587)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨6,610560445387,0,5760150551357,[(1, 3294019152932)],[9,11,13,15,27,31,47,63,77,79,95,111,127,205,207,223,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,648351336631,0,5873523225089,[(9, -113372673732),(3, 4941028729398)],[11,15,27,31,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,3234448528195,0,17468276209843,[(9, -7871664248424),(5, 4941028729398)],[13,15,31,47,63,77,79,95,111,127,205,207,223,239,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,3314664156160,0,17789138721703,[(13, -320862511860),(11, -10665251278116),(7, 6588038305864)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 2 (default : Site))) (HAppend.hAppend [⟨10,1670178803849,0,9956199248484,[(2, 1259631909450)],[18,19,23,27,31,55,63,87,95,119,127,223,255]⟩] [⟨11,1665544958372,0,9942297712053,[(18, 13901536431),(3, 1889447864175)],[19,23,27,31,55,63,87,95,119,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,4331857777901,0,23892300452149,[(19, -10665251278116),(7, 2519263818900)],[23,31,55,63,87,95,119,127,223,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,18535381906,0,3354259406189,[(19, 6588038305864),(11, 2519263818900)],[27,31,63,95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,2684848201435,0,16685823503834,[(27, -13331564097645),(23, 8235047882330),(15, 3149079773625)],[31,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,2286093222145,0,12646284051628,[(7, 10702322041924)],[39,47,55,63,103,111,119,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,639083645679,0,4411236169298,[(39, 8235047882330),(15, 13377902552405)],[47,63,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,1656277267420,0,10514397899744,[(39, 3149079773625),(23, 13377902552405)],[55,63,119,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,9267690954,0,632340440948,[(55, 9882057458796),(47, 3778895728350),(31, 16053483062886)],[63,127,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨19,5439657017977,0,31188887746160,[(5, -1674596739948)],[69,71,77,79,87,95,103,111,119,127,205,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨20,5519872645942,0,32208404528436,[(69, -320862511860),(7, -2232795653264)],[71,79,87,95,103,111,119,127,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨21,3792647441511,0,24600849440296,[(69, 6588038305864),(13, -2232795653264)],[77,79,95,111,127,205,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨22,3872863069476,0,25001927580121,[(77, -401078139825),(71, 8235047882330),(15, -2790994566580)],[79,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨23,4890056691217,0,32122282932308,[(71, 3149079773625),(23, -2790994566580)],[87,95,119,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,3243047114751,0,23268796407527,[(87, 9882057458796),(79, 3778895728350),(31, -3349193479896)],[95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,2844292135461,0,18830501976031,[(71, 13377902552405),(39, -2790994566580)],[103,111,119,127,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,1197282558995,0,8948444517235,[(103, 9882057458796),(79, 16053483062886),(47, -3349193479896)],[111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,2214476180736,0,16068799869422,[(103, 3778895728350),(87, 16053483062886),(55, -3349193479896)],[119,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨28,567466604270,0,4539732834160,[(119, 11529067035262),(111, 4408711683075),(95, 18729063573367),(63, -3907392393212)],[127,255]⟩]) (HAppend.hAppend (List.replicate 77 (default : Site)) [⟨29,3225180837241,0,23286297443377,[(77, 2837333021350)],[205,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨30,3305396465206,0,23767591211167,[(205, -481293767790),(79, 3404799625620)],[207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨31,2675580510481,0,21404644083848,[(207, 4408711683075),(95, 3972266229890)],[223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨32,629815954725,0,5038527637800,[(207, 18729063573367),(111, 3972266229890)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨33,0,0,0,[(239, 5038527637800),(223, 21404644083848),(127, 4539732834160)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,205,207,223,239]⟩
def initial : Sparse.Cells := [(33, 258, 915564113247106),(32, 51, -79790347527567),(31, 63, -926341288091593),(30, 18, -324739718969800),(29, 3, -53003103288316),(28, 144, -337483266062998),(27, 26, -293965073819239),(26, 33, -223258558464743),(25, 7, -100824603131776),(24, 45, -859710359762193),(23, 10, -253587324755229),(22, 15, -321364728762414),(21, 3, -61515102352366),(20, 4, -104644373058060),(19, 1, -24199300877040),(18, 40, -92304667548145),(17, 9, -96397505340480),(16, 11, -74204746446559),(15, 3, -41318856583596),(14, 20, -373278447159840),(13, 6, -58484430735568),(12, 6, -144793303392189),(11, 3, -46929518305173),(10, 1, -16059720798747),(9, 8, -164614253929193),(8, 2, -39438248474662),(7, 3, -38876818804687),(6, 1, -13982908818544),(5, 3, -73425822709368),(4, 1, -22524704137092),(3, 2, -34662594771207),(2, 1, -17319352708197),(1, 1, -17276927971476),(0, 1, -17281561816953)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,29,[]⟩,⟨3,16,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,20,[]⟩,⟨11,10,[]⟩,⟨13,5,[]⟩,⟨15,6,[]⟩]
def batchB008 : List Choice := [⟨18,12,[]⟩,⟨19,8,[]⟩,⟨23,0,[]⟩,⟨27,3,[]⟩,⟨31,2,[]⟩,⟨39,6,[]⟩,⟨47,4,[]⟩,⟨55,2,[]⟩,⟨63,1,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨205,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB008)⟩
end NOTTKernel.R01991

namespace NOTTKernel.R01991
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01991

namespace NOTTKernel.R01991
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01991

namespace NOTTKernel.R01991
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01991

namespace NOTTKernel.R01991
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01991

namespace NOTTKernel.R01991
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01991

namespace NOTTKernel.R01991
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB008)
end NOTTKernel.R01991

namespace NOTTKernel.R01991
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,7,5,77],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01991
