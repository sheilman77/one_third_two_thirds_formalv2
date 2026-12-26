import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09038
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,5,23,223],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10090909090909,[],[[202632244141400000,4,5,6],[30482462244300000,7,5,6],[33585293782150000000,1,8],[1577002966042000000000,5,6,8],[101010101010000000,1,0],[101010101010000000,1,1],[101010101010000000,1,2],[101010101010000000,1,3],[101010101010000000,1,4],[101010101010000000,1,5],[101010101010000000,1,6],[101010101010000000,1,7]]⟩
def wire : List Int := (([9,7,-33464339694799,29,0,0,0,3439337459021,0,0,1,1,0,3429236448920,0,1,0,10101010101,2,1,0,3429236448920,0,1,0,10101010101,3,2,1,3419135438819,0,2,2,20202020202,1,20202020202,5,2,1,5901296277679,0,1,1,-4944119657518,7,3,1,5891195267578] ++ ([0,2,5,30303030303,3,-7416179486277,11,3,1,3409034428718,0,1,3,30303030303,15,4,1,6028610531212,0,2,11,-10478304409976,7,-549661054536,21,3,1,5891195267578,0,1,5,30303030303,23,4,1,5881094257477,0,2,21,40404040404,7,40404040404,31,5,1,6018509521111,0,2] ++ [23,-687076318170,15,50505050505,47,5,1,38782982450,0,1,15,29949137743810,63,6,1,28681972349,0,2,47,60606060606,31,35938965292572,69,3,1,7664241727604,0,1,5,-5288836349775,71,4,1,7654140717503,0,2,69,40404040404,7,-7051781799700,79,5,1,7791555981137,0,2,71,-687076318170])) ++ ([15,-8814727249625,85,4,1,7654140717503,0,2,69,40404040404,21,-7051781799700,87,5,1,7644039707402,0,3,85,50505050505,71,50505050505,23,-8814727249625,95,6,1,7781454971036,0,3,87,-824491581804,79,60606060606,31,-10577672699550,111,6,1,1801728432375,0,2,79,35938965292572,47,-10577672699550,127,7] ++ ([1,1791627422274,0,3,111,70707070707,95,41928792841334,63,-12340618149475,151,5,1,5870993247376,0,1,23,50505050505,159,6,1,6008408511010,0,2,151,-824491581804,31,60606060606,191,7,1,18580962248,0,2,159,41928792841334,63,70707070707,215,6,1,7633938697301,0,2,151,-10577672699550,87,60606060606] ++ [223,7,1,7771353960935,0,3,215,-961906845438,159,-12340618149475,95,70707070707,255,8,1,1781526412173,0,3,223,47918620390096,191,-14103563599400,127,80808080808,479,8,1,5989827548762,0,1,223,14252211297384,511,9,1,0,0,2,479,53908447938858,255,16033737709557])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,151,159,191,215,223,255,479,511],29,511,-33464339694799,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3439337459021,0,21592926635910,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,151,159,191,215,223,255,479,511]⟩] (HAppend.hAppend [⟨1,3429236448920,0,21582825625809,[(0, 10101010101)],[1,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,151,159,191,215,223,255,479,511]⟩] [⟨2,3429236448920,0,21582825625809,[(0, 10101010101)],[2,3,7,11,15,23,31,47,63,71,79,87,95,111,127,151,159,191,215,223,255,479,511]⟩])) (HAppend.hAppend [⟨3,3419135438819,0,21562623605607,[(2, 20202020202),(1, 20202020202)],[3,7,11,15,23,31,47,63,71,79,87,95,111,127,151,159,191,215,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5901296277679,0,31491266961047,[(1, -4944119657518)],[5,7,15,21,23,31,47,63,69,71,79,85,87,95,111,127,151,159,191,215,223,255,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5891195267578,0,31460963930744,[(5, 30303030303),(3, -7416179486277)],[7,15,23,31,47,63,71,79,87,95,111,127,151,159,191,215,223,255,479,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,3409034428718,0,21532320575304,[(3, 30303030303)],[11,15,31,47,63,79,95,111,127,159,191,223,255,479,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,6028610531212,0,32010624985280,[(11, -10478304409976),(7, -549661054536)],[15,31,47,63,79,95,111,127,159,191,223,255,479,511]⟩] (List.replicate 5 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,5891195267578,0,37293174195670,[(5, 30303030303)],[21,23,31,63,85,87,95,127,151,159,191,215,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,5881094257477,0,37252770155266,[(21, 40404040404),(7, 40404040404)],[23,31,63,87,95,127,151,159,191,215,223,255,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,6018509521111,0,37939846473436,[(23, -687076318170),(15, 50505050505)],[31,63,95,127,159,191,223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,38782982450,0,2061487241470,[(15, 29949137743810)],[47,63,111,127,191,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨12,28681972349,0,2000881180864,[(47, 60606060606),(31, 35938965292572)],[63,127,191,255,511]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,7664241727604,0,51477545875878,[(5, -5288836349775)],[69,71,79,85,87,95,111,127,215,223,255,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨14,7654140717503,0,51437141835474,[(69, 40404040404),(7, -7051781799700)],[71,79,87,95,111,127,215,223,255,479,511]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,7791555981137,0,52124218153644,[(71, -687076318170),(15, -8814727249625)],[79,95,111,127,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨16,7654140717503,0,57269352100400,[(69, 40404040404),(21, -7051781799700)],[85,87,95,127,215,223,255,479,511]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨17,7644039707402,0,57218847049895,[(85, 50505050505),(71, 50505050505),(23, -8814727249625)],[87,95,127,215,223,255,479,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,7781454971036,0,58043338631699,[(87, -824491581804),(79, 60606060606),(31, -10577672699550)],[95,127,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,1801728432375,0,16185252861072,[(79, 35938965292572),(47, -10577672699550)],[111,127,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,1791627422274,0,16114545790365,[(111, 70707070707),(95, 41928792841334),(63, -12340618149475)],[127,255,511]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨21,5870993247376,0,43034475369687,[(23, 50505050505)],[151,159,191,215,223,255,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨22,6008408511010,0,43858966951491,[(151, -824491581804),(31, 60606060606)],[159,191,223,255,479,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,18580962248,0,1930174110157,[(159, 41928792841334),(63, 70707070707)],[191,255,511]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨24,7633938697301,0,62990451254215,[(151, -10577672699550),(87, 60606060606)],[215,223,255,479,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,7771353960935,0,63952358099653,[(215, -961906845438),(159, -12340618149475),(95, 70707070707)],[223,255,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,1781526412173,0,16033737709557,[(223, 47918620390096),(191, -14103563599400),(127, 80808080808)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 223 (default : Site)) [⟨27,5989827548762,0,53908447938858,[(223, 14252211297384)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨28,0,0,0,[(479, 53908447938858),(255, 16033737709557)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,151,159,191,215,223,255,479]⟩
def initial : Sparse.Cells := [(28, 193, 1910787549987745),(27, 55, -1967559516231433),(26, 138, -1299273374336878),(25, 55, -2751431137587553),(24, 14, -666945593640448),(23, 27, -91247859925067),(22, 13, -531077671992814),(21, 4, -158072906561736),(20, 56, -715847533620986),(19, 14, -230347646061313),(18, 28, -1381492938154780),(17, 10, -467168056886572),(16, 2, -89066627763200),(15, 9, -441174112050356),(14, 4, -184870623664146),(13, 1, -43687194691991),(12, 14, -106234393859493),(11, 5, -59735858146355),(10, 9, -370252253649316),(9, 4, -158274926763756),(8, 1, -38368055311913),(7, 5, -209481546865405),(6, 2, -66807467268386),(5, 3, -120068487613459),(4, 1, -38398358342216),(3, 2, -66868073328992),(2, 1, -33454238684698),(1, 1, -33454238684698),(0, 1, -33464339694799)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,40,[]⟩,⟨5,18,[]⟩,⟨7,16,[]⟩]
def batchB003 : List Choice := [⟨11,25,[]⟩,⟨15,14,[]⟩,⟨21,6,[]⟩,⟨23,5,[]⟩,⟨31,4,[]⟩,⟨47,14,[]⟩,⟨63,4,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨191,1,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB003)⟩
end NOTTKernel.R09038

namespace NOTTKernel.R09038
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09038

namespace NOTTKernel.R09038
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09038

namespace NOTTKernel.R09038
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09038

namespace NOTTKernel.R09038
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09038

namespace NOTTKernel.R09038
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09038

namespace NOTTKernel.R09038
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB003)
end NOTTKernel.R09038

namespace NOTTKernel.R09038
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,5,23,223],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09038
