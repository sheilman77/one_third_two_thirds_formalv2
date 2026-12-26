import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07123
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,11,3],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10019987742728,[],[[108581925492600000,4,4,5],[27926242235350000,7,5,6],[30044703853200000,7,6,7],[155854306810950000000,25,7,20,173],[24984678410000000,1,0],[24984678410000000,1,1],[24984678410000000,1,2],[24984678410000000,1,3],[24984678410000000,1,4],[24984678410000000,1,5],[24984678410000000,1,6],[24984678410000000,1,7]]⟩
def wire : List Int := (([8,1,-24100514902258,31,0,0,0,3137073878944,0,0,1,1,1,3134575411103,0,1,0,2498467841,2,1,1,3134575411103,0,1,0,2498467841,3,2,1,3878838057534,0,2,2,-1488525292862,1,-1488525292862,5,2,1,3211124585021,0,1,1,-153098347836,7,3,1,3955387231452] ++ ([0,2,5,-2232787939293,3,-229647521754,11,3,1,4570446340453,0,1,3,-2074824848757,15,4,1,4726043156130,0,2,11,-622387262708,7,-3082623698712,21,3,1,2043759220496,0,1,5,3502096093575,23,4,1,2788021866927,0,2,21,-2977050585724,7,4669461458100,31,5,1,3558677791605,0,2] ++ [23,-3853279623390,15,5836826822625,47,5,1,2243585327162,0,1,15,12412289144840,63,6,1,1076219962637,0,2,47,7004192187150,31,14894746973808,75,4,1,3609340596556,0,1,11,3844422975588,79,5,1,3764937412233,0,2,75,-777984078385,15,4805528719485,95,6,1,2597572047708,0,2,79,7004192187150])) ++ (([31,5766634463382,111,6,1,1282479583265,0,2,79,14894746973808,47,5766634463382,127,7,1,115114218740,0,3,111,8171557551675,95,17377204802776,63,6727740207279,131,3,1,3763723838794,0,1,3,345342656220,135,4,1,3840273012712,0,2,131,-306196695672,7,460456874960,139,4,1,4455332121713,0,2] ++ [131,-2766433131676,11,460456874960,143,5,1,4610928937390,0,3,139,-777984078385,135,-3853279623390,15,575571093700,151,5,1,2672907648187,0,2,135,5836826822625,23,575571093700,159,6,1,3443563572865,0,3,151,-4623935548068,143,7004192187150,31,690685312440,175,6,1,2128471108422,0,2,143,14894746973808,47,690685312440]) ++ ([191,7,1,961105743897,0,3,175,8171557551675,159,17377204802776,63,805799531180,203,5,1,3494226377816,0,2,139,4805528719485,75,575571093700,207,6,1,3649823193493,0,3,203,-933580894062,143,5766634463382,79,690685312440,223,7,1,2482457828968,0,3,207,8171557551675,159,6727740207279,95,805799531180,239,7] ++ [1,1167365364525,0,3,207,17377204802776,175,6727740207279,111,805799531180,255,8,1,0,0,4,239,9338922916200,223,19859662631744,191,7688845951176,127,920913749920])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,75,79,95,111,127,131,135,139,143,151,159,175,191,203,207,223,239,255],31,255,-24100514902258,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3137073878944,0,19064566935473,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,75,79,95,111,127,131,135,139,143,151,159,175,191,203,207,223,239,255]⟩] (HAppend.hAppend [⟨1,3134575411103,0,19062068467632,[(0, 2498467841)],[1,3,5,7,11,15,21,23,31,47,63,75,79,95,111,127,131,135,139,143,151,159,175,191,203,207,223,239,255]⟩] [⟨2,3134575411103,0,21641409951101,[(0, 2498467841)],[2,3,7,11,15,23,31,47,63,75,79,95,111,127,131,135,139,143,151,159,175,191,203,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,3878838057534,0,23129935243963,[(2, -1488525292862),(1, -1488525292862)],[3,7,11,15,23,31,47,63,75,79,95,111,127,131,135,139,143,151,159,175,191,203,207,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,3211124585021,0,19215166815468,[(1, -153098347836)],[5,7,15,21,23,31,47,63,79,95,111,127,135,143,151,159,175,191,207,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,3955387231452,0,23359582765717,[(5, -2232787939293),(3, -229647521754)],[7,15,23,31,47,63,79,95,111,127,135,143,151,159,175,191,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,4570446340453,0,26442748026481,[(3, -2074824848757)],[11,15,31,47,63,75,79,95,111,127,139,143,159,175,191,203,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,4726043156130,0,27065135289189,[(11, -622387262708),(7, -3082623698712)],[15,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,2043759220496,0,15713070721893,[(5, 3502096093575)],[21,23,31,63,95,127,151,159,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,2788021866927,0,18690121307617,[(21, -2977050585724),(7, 4669461458100)],[23,31,63,95,127,151,159,191,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,3558677791605,0,22543400931007,[(23, -3853279623390),(15, 5836826822625)],[31,63,95,127,159,191,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨11,2243585327162,0,14652846144349,[(15, 12412289144840)],[47,63,111,127,175,191,239,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,1076219962637,0,7648653957199,[(47, 7004192187150),(31, 14894746973808)],[63,127,191,255]⟩] (List.replicate 11 (default : Site))) (HAppend.hAppend [⟨13,3609340596556,0,23209234197018,[(11, 3844422975588)],[75,79,95,111,127,203,207,223,239,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨14,3764937412233,0,23987218275403,[(75, -777984078385),(15, 4805528719485)],[79,95,111,127,207,223,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨15,2597572047708,0,18298118552696,[(79, 7004192187150),(31, 5766634463382)],[95,127,223,255]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨16,1282479583265,0,9092471301595,[(79, 14894746973808),(47, 5766634463382)],[111,127,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨17,115114218740,0,920913749920,[(111, 8171557551675),(95, 17377204802776),(63, 6727740207279)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨18,3763723838794,0,25972745332837,[(3, 345342656220)],[131,135,139,143,151,159,175,191,203,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨19,3840273012712,0,26278942028509,[(131, -306196695672),(7, 460456874960)],[135,143,151,159,175,191,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨20,4455332121713,0,29977166398274,[(131, -2766433131676),(11, 460456874960)],[139,143,159,175,191,203,207,223,239,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨21,4610928937390,0,30755150476659,[(139, -777984078385),(135, -3853279623390),(15, 575571093700)],[143,159,175,191,207,223,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨22,2672907648187,0,20442115205884,[(135, 5836826822625),(23, 575571093700)],[151,159,191,223,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨23,3443563572865,0,25066050753952,[(151, -4623935548068),(143, 7004192187150),(31, 690685312440)],[159,191,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,2128471108422,0,15860403502851,[(143, 14894746973808),(47, 690685312440)],[175,191,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,961105743897,0,7688845951176,[(175, 8171557551675),(159, 17377204802776),(63, 805799531180)],[191,255]⟩]) (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨26,3494226377816,0,25782546824914,[(139, 4805528719485),(75, 575571093700)],[203,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨27,3649823193493,0,26716127718976,[(203, -933580894062),(143, 5766634463382),(79, 690685312440)],[207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,2482457828968,0,19859662631744,[(207, 8171557551675),(159, 6727740207279),(95, 805799531180)],[223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,1167365364525,0,9338922916200,[(207, 17377204802776),(175, 6727740207279),(111, 805799531180)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨30,0,0,0,[(239, 9338922916200),(223, 19859662631744),(191, 7688845951176),(127, 920913749920)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,75,79,95,111,127,131,135,139,143,151,159,175,191,203,207,223,239]⟩
def initial : Sparse.Cells := [(30, 240, 465846641621747),(29, 58, -411240068143741),(28, 75, -1207022556661944),(27, 27, -628484316277641),(26, 6, -137677713943178),(25, 65, -420940402064750),(24, 19, -271569254964566),(23, 32, -741191346644962),(22, 9, -184177249759983),(21, 14, -401678924891042),(20, 4, -110417083807622),(19, 5, -127829702128194),(18, 2, -50482398142118),(17, 42, -64535922351298),(16, 12, -117867684888947),(15, 16, -286159426766374),(14, 7, -169093871753477),(13, 2, -47633887200896),(12, 14, -130791141062399),(11, 5, -81870214269036),(10, 9, -217994610493385),(9, 4, -87833966119714),(8, 1, -20749018688678),(7, 5, -143931659993236),(6, 2, -55322733152072),(5, 3, -78116281219612),(4, 1, -24251114782253),(3, 2, -51173083454558),(2, 1, -24098016434417),(1, 1, -24098016434417),(0, 1, -24100514902258)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,6,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,4,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,2,[]⟩,⟨23,1,[]⟩,⟨31,0,[]⟩,⟨47,5,[4]⟩,⟨63,6,[2,3,4,5]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,4,[2,3]⟩,⟨127,5,[1,2,3,4]⟩,⟨131,0,[]⟩,⟨135,0,[]⟩,⟨139,0,[]⟩,⟨143,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨203,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07123

namespace NOTTKernel.R07123
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07123

namespace NOTTKernel.R07123
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07123

namespace NOTTKernel.R07123
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07123

namespace NOTTKernel.R07123
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07123

namespace NOTTKernel.R07123
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07123

namespace NOTTKernel.R07123
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,11,3],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07123
