import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01062
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,13,5],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10006687408167,[],[[525314994768200000,0,1,2],[114817138889100000,4,1,2],[6047997031040000,7,4,5],[86342419577000000,4,5,6],[9822833756610000,7,6,7],[57408569444550000000,25,7,20,173],[8359260210000000,1,0],[8359260210000000,1,1],[8359260210000000,1,2],[8359260210000000,1,3],[8359260210000000,1,4],[8359260210000000,1,5],[8359260210000000,1,6],[8359260210000000,1,7]]⟩
def wire : List Int := ((([8,4,-10412800622755,36,0,0,0,1238445674166,0,0,1,1,1,1321196625257,0,1,0,-82750951091,2,1,1,5851482143,0,1,0,1232594192023,3,2,1,88602433234,0,2,2,-165501902182,1,2465188384046,5,2,1,2629091744037,0,1,1,2637359710122,7,3,1,1609677799673] ++ [0,2,5,3058241833092,3,-4563226099317,9,2,1,1320360699236,0,1,1,1671852042,11,3,1,87766507213,0,2,9,3697782576069,3,2507778063,13,3,1,2691113099469,0,2,9,1140892746983,5,-186064066296,15,4,1,1671699155105,0,3,13,4077655777456,11,-6335730591568,7,-248085421728,23,4]) ++ ([1,853719204342,0,1,7,3023834381324,31,5,1,915740559774,0,2,23,-310106777160,15,3779792976655,39,4,1,1287360099534,0,1,7,1289270800556,47,5,1,1349381454966,0,2,39,-310106777160,15,1611588500695,55,5,1,531401504203,0,2,39,3779792976655,23,1611588500695,63,6,1,593422859635] ++ [0,3,55,-372128132592,47,4535751571986,31,1933906200834,77,4,1,2264414179085,0,1,13,1706795681536,79,5,1,1245000234721,0,2,77,5097069721820,15,2133494601920,95,6,1,489041639390,0,2,79,4535751571986,31,2560193522304,111,6,1,922682534582,0,2,79,1933906200834,47,2560193522304,127,7])) ++ (([1,166723939251,0,3,111,5291710167317,95,2256223900973,63,2986892442688,133,3,1,2462367804786,0,1,5,500171817753,135,4,1,1442953860422,0,2,133,4077655777456,7,666895757004,141,4,1,2524389160218,0,2,133,-248085421728,13,666895757004,143,5,1,1504975215854,0,3,141,5097069721820,135,-310106777160] ++ [15,833619696255,151,5,1,686995265091,0,2,135,3779792976655,23,833619696255,159,6,1,749016620523,0,3,151,-372128132592,143,4535751571986,31,1000343635506,167,5,1,1120636160283,0,2,135,1611588500695,39,833619696255,175,6,1,1182657515715,0,3,167,-372128132592,143,1933906200834,47,1000343635506,183,6]) ++ ([1,364677564952,0,3,167,4535751571986,151,1933906200834,55,1000343635506,191,7,1,426698920384,0,4,183,-434149488024,175,5291710167317,159,2256223900973,63,1167067574757,205,5,1,2097690239834,0,2,141,2133494601920,77,833619696255,207,6,1,1078276295470,0,3,205,6116483666184,143,2560193522304,79,1000343635506,223,7] ++ [1,322317700139,0,3,207,5291710167317,159,2986892442688,95,1167067574757,239,7,1,755958595331,0,3,207,2256223900973,175,2986892442688,111,1167067574757,255,8,1,0,0,4,239,6047668762648,223,2578541601112,191,3413591363072,127,1333791514008])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,77,79,95,111,127,133,135,141,143,151,159,167,175,183,191,205,207,223,239,255],36,255,-10412800622755,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1238445674166,0,4663871390276,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,77,79,95,111,127,133,135,141,143,151,159,167,175,183,191,205,207,223,239,255]⟩] [⟨1,1321196625257,0,6061967484481,[(0, -82750951091)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,77,79,95,111,127,133,135,141,143,151,159,167,175,183,191,205,207,223,239,255]⟩]) (HAppend.hAppend [⟨2,5851482143,0,3431277198253,[(0, 1232594192023)],[2,3,7,11,15,23,31,39,47,55,63,79,95,111,127,135,143,151,159,167,175,183,191,207,223,239,255]⟩] [⟨3,88602433234,0,3596779100435,[(2, -165501902182),(1, 2465188384046)],[3,7,11,15,23,31,39,47,55,63,79,95,111,127,135,143,151,159,167,175,183,191,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2629091744037,0,11642220539215,[(1, 2637359710122)],[5,7,13,15,23,31,39,47,55,63,77,79,95,111,127,133,135,141,143,151,159,167,175,183,191,205,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,1609677799673,0,8583978706123,[(5, 3058241833092),(3, -4563226099317)],[7,15,23,31,39,47,55,63,79,95,111,127,135,143,151,159,167,175,183,191,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,1320360699236,0,7292053898441,[(1, 1671852042)],[9,11,13,15,31,47,63,77,79,95,111,127,141,143,159,175,191,205,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,87766507213,0,3594271322372,[(9, 3697782576069),(3, 2507778063)],[11,15,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,2691113099469,0,14007657691396,[(9, 1140892746983),(5, -186064066296)],[13,15,31,47,63,77,79,95,111,127,141,143,159,175,191,205,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,1671699155105,0,9930001913940,[(13, 4077655777456),(11, -6335730591568),(7, -248085421728)],[15,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,853719204342,0,5560144324799,[(7, 3023834381324)],[23,31,55,63,95,127,151,159,183,191,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,915740559774,0,6150208937285,[(23, -310106777160),(15, 3779792976655)],[31,63,95,127,159,191,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,1287360099534,0,7728348800759,[(7, 1289270800556)],[39,47,55,63,111,127,167,175,183,191,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,1349381454966,0,8856435528682,[(39, -310106777160),(15, 1611588500695)],[47,63,111,127,175,191,239,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,531401504203,0,3948555824104,[(39, 3779792976655),(23, 1611588500695)],[55,63,127,183,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,593422859635,0,4320683956696,[(55, -372128132592),(47, 4535751571986),(31, 1933906200834)],[63,127,191,255]⟩] (List.replicate 13 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,2264414179085,0,13222836708787,[(13, 1706795681536)],[77,79,95,111,127,205,207,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨17,1245000234721,0,8125766986967,[(77, 5097069721820),(15, 2133494601920)],[79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,489041639390,0,3590015414981,[(79, 4535751571986),(31, 2560193522304)],[95,127,223,255]⟩])))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,922682534582,0,6625501681325,[(79, 1933906200834),(47, 2560193522304)],[111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,166723939251,0,1333791514008,[(111, 5291710167317),(95, 2256223900973),(63, 2986892442688)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨21,2462367804786,0,12770796829993,[(5, 500171817753)],[133,135,141,143,151,159,167,175,183,191,205,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨22,1442953860422,0,8693141052537,[(133, 4077655777456),(7, 666895757004)],[135,143,151,159,167,175,183,191,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨23,2524389160218,0,15198255337606,[(133, -248085421728),(13, 666895757004)],[141,143,159,175,191,205,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨24,1504975215854,0,10101185615786,[(141, 5097069721820),(135, -310106777160),(15, 833619696255)],[143,159,175,191,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,686995265091,0,4913348075882,[(135, 3779792976655),(23, 833619696255)],[151,159,183,191,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨26,749016620523,0,5565434043800,[(151, -372128132592),(143, 4535751571986),(31, 1000343635506)],[159,191,223,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨27,1120636160283,0,7515193447034,[(135, 1611588500695),(39, 833619696255)],[167,175,183,191,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨28,1182657515715,0,8705301530389,[(167, -372128132592),(143, 1933906200834),(47, 1000343635506)],[175,191,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨29,364677564952,0,2979441875048,[(167, 4535751571986),(151, 1933906200834),(55, 1000343635506)],[183,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨30,426698920384,0,3413591363072,[(183, -434149488024),(175, 5291710167317),(159, 2256223900973),(63, 1167067574757)],[191,255]⟩] (List.replicate 13 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨31,2097690239834,0,13986735434613,[(141, 2133494601920),(77, 833619696255)],[205,207,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨32,1078276295470,0,7870251768429,[(205, 6116483666184),(143, 2560193522304),(79, 1000343635506)],[207,223,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨33,322317700139,0,2578541601112,[(207, 5291710167317),(159, 2986892442688),(95, 1167067574757)],[223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨34,755958595331,0,6047668762648,[(207, 2256223900973),(175, 2986892442688),(111, 1167067574757)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨35,0,0,0,[(239, 6047668762648),(223, 2578541601112),(191, 3413591363072),(127, 1333791514008)],[255]⟩])))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,77,79,95,111,127,133,135,141,143,151,159,167,175,183,191,205,207,223,239]⟩
def initial : Sparse.Cells := [(35, 352, 376345518703762),(34, 84, -308224704558366),(33, 84, -93138820543134),(32, 30, -141776263453655),(31, 5, -29585485202031),(30, 114, -330998276653568),(29, 20, -70464510673850),(28, 33, -233592377098945),(27, 7, -51069599008250),(26, 33, -158138861335537),(25, 7, -37193090362106),(24, 15, -119994974235275),(23, 3, -23669556858532),(22, 4, -32582150749483),(21, 1, -7358020045971),(20, 70, -98409171467778),(19, 21, -123618650713557),(18, 21, -75050870452053),(17, 10, -71184561536889),(16, 2, -13983651541769),(15, 28, -141879254131522),(14, 6, -33491487526270),(13, 11, -99935279930352),(12, 3, -27434661350312),(11, 11, -77385953380368),(10, 3, -22230970608008),(9, 8, -84463006254120),(8, 2, -17397242904841),(7, 3, -24167153112323),(6, 1, -10493879721804),(5, 3, -31302473751980),(4, 1, -7858191863724),(3, 2, -17376071522714),(2, 1, -9180206430732),(1, 1, -10495551573846),(0, 1, -10412800622755)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,19,[]⟩,⟨2,72,[67]⟩]
def batchB002 : List Choice := [⟨3,24,[]⟩,⟨5,0,[]⟩,⟨7,4,[]⟩,⟨9,4,[]⟩,⟨11,3,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,6,[]⟩,⟨31,2,[]⟩,⟨39,2,[]⟩,⟨47,0,[]⟩,⟨55,4,[]⟩,⟨63,1,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨133,0,[]⟩,⟨135,0,[]⟩,⟨141,0,[]⟩,⟨143,0,[]⟩,⟨151,2,[]⟩,⟨159,0,[]⟩,⟨167,0,[]⟩,⟨175,0,[]⟩,⟨183,1,[]⟩,⟨191,0,[]⟩,⟨205,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB002)⟩
end NOTTKernel.R01062

namespace NOTTKernel.R01062
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01062

namespace NOTTKernel.R01062
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01062

namespace NOTTKernel.R01062
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01062

namespace NOTTKernel.R01062
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01062

namespace NOTTKernel.R01062
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01062

namespace NOTTKernel.R01062
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB002)
end NOTTKernel.R01062

namespace NOTTKernel.R01062
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,13,5],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01062
