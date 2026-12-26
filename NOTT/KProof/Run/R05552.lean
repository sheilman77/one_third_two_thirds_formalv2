import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05552
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,5,31,7],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005200539431,[],[[569358447132600000,0,1,2],[168638559287600000,0,5,6],[24534055282400000,0,6,7],[81495931489000000,4,1,2],[1639510146100000,3,5,6,5],[7283756517320000,7,6,7],[814959314890000000,27,8688],[6500674290000000,1,0],[6500674290000000,1,1],[6500674290000000,1,2],[6500674290000000,1,3],[6500674290000000,1,4],[6500674290000000,1,5],[6500674290000000,1,6],[6500674290000000,1,7]]⟩
def wire : List Int := (([8,6,-8936851100747,30,0,0,0,879488892442,-4889755889340,0,1,1,0,938167863137,-4889755889340,1,0,-58678970695,2,1,1,4550472000,0,1,0,874938420442,3,2,1,63229442695,0,2,2,-117357941390,1,1749876840884,5,2,1,1694672816911,-4889755889340,1,1,4180574563778,7,3,1,1000772164707] ++ ([0,2,5,2081701956612,3,-2812628166036,9,2,1,937517795708,-4889755889340,1,1,1300134858,11,3,1,62579375266,0,2,9,2624815261326,3,1950202287,13,3,1,1694022749482,-4889755889340,2,9,3424069610004,5,1950202287,15,4,1,1000122097278,0,3,13,2775602608816,11,-3750170888048,7,2600269716,23,4] ++ [1,1000122097278,0,1,7,2600269716,31,5,1,999472029849,0,2,23,3250337145,15,3250337145,37,3,1,1676102903586,-4889755889340,1,5,55709739975,39,4,1,982202251382,0,2,37,2775602608816,7,74279653300,45,4,1,1675452836157,-4889755889340,2,37,2600269716,13,74279653300,47,5,1,981552183953])) ++ (([0,3,45,3469503261020,39,3250337145,15,92849566625,55,5,1,981552183953,0,2,39,3250337145,23,92849566625,63,6,1,980902116524,0,3,55,3900404574,47,3900404574,31,111419479950,95,6,1,105803643912,0,1,31,7048395908498,127,7,1,87233730587,0,2,95,129989393275,63,6255678701559] ++ [135,4,1,913538434120,0,1,7,594275475172,143,5,1,912888366691,0,2,135,3250337145,15,681509205759,151,5,1,912888366691,0,2,135,3250337145,23,681509205759,159,6,1,912238299262,0,3,151,3900404574,143,3900404574,31,768742936346,167,5,1,894968520795,0,2,135,92849566625]) ++ ([39,681509205759,175,6,1,894318453366,0,3,167,3900404574,143,111419479950,47,768742936346,183,6,1,894318453366,0,3,167,3900404574,151,111419479950,55,768742936346,191,7,1,893668385937,0,4,183,4550472003,175,4550472003,159,129989393275,63,855976666933,223,7,1,18569913325,0,2,159,7942064294435] ++ [95,610636114109,255,8,1,0,0,3,223,148559306600,191,7149347087496,127,697869844696])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,95,127,135,143,151,159,167,175,183,191,223,255],30,255,-8936851100747,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,879488892442,-4889755889340,4059658310745,[],[0,1,2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,95,127,135,143,151,159,167,175,183,191,223,255]⟩] (HAppend.hAppend [⟨1,938167863137,-4889755889340,5051954672577,[(0, -58678970695)],[1,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,95,127,135,143,151,159,167,175,183,191,223,255]⟩] [⟨2,4550472000,0,3184719890303,[(0, 874938420442)],[2,3,7,11,15,23,31,39,47,55,63,95,127,135,143,151,159,167,175,183,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,63229442695,0,3302077831693,[(2, -117357941390),(1, 1749876840884)],[3,7,11,15,23,31,39,47,55,63,95,127,135,143,151,159,167,175,183,191,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,1694672816911,-4889755889340,9116680897886,[(1, 4180574563778)],[5,7,13,15,23,31,37,39,45,47,55,63,95,127,135,143,151,159,167,175,183,191,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,1000772164707,0,7034978941274,[(5, 2081701956612),(3, -2812628166036)],[7,15,23,31,39,47,55,63,95,127,135,143,151,159,167,175,183,191,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,937517795708,-4889755889340,5924942890732,[(1, 1300134858)],[9,11,13,15,31,45,47,63,95,127,143,159,175,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,62579375266,0,3300127629406,[(9, 2624815261326),(3, 1950202287)],[11,15,31,47,63,95,127,143,159,175,191,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,1694022749482,-4889755889340,9825901126270,[(9, 3424069610004),(5, 1950202287)],[13,15,31,45,47,63,95,127,143,159,175,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,1000122097278,0,7050298517454,[(13, 2775602608816),(11, -3750170888048),(7, 2600269716)],[15,31,47,63,95,127,143,159,175,191,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,1000122097278,0,7050298517454,[(7, 2600269716)],[23,31,55,63,95,127,151,159,183,191,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,999472029849,0,7064968026205,[(23, 3250337145),(15, 3250337145)],[31,63,95,127,159,191,223,255]⟩] (List.replicate 5 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,1676102903586,-4889755889340,9736301896790,[(5, 55709739975)],[37,39,45,47,55,63,127,167,175,183,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,982202251382,0,6960699287974,[(37, 2775602608816),(7, 74279653300)],[39,47,55,63,127,167,175,183,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨14,1675452836157,-4889755889340,10426952211849,[(37, 2600269716),(13, 74279653300)],[45,47,63,127,175,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,981552183953,0,6957448950829,[(45, 3469503261020),(39, 3250337145),(15, 92849566625)],[47,63,127,175,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,981552183953,0,6957448950829,[(39, 3250337145),(23, 92849566625)],[55,63,127,183,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,980902116524,0,6953548546255,[(55, 3900404574),(47, 3900404574),(31, 111419479950)],[63,127,191,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨18,105803643912,0,759195420709,[(31, 7048395908498)],[95,127,223,255]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,87233730587,0,697869844696,[(95, 129989393275),(63, 6255678701559)],[127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨20,913538434120,0,7250647530698,[(7, 594275475172)],[135,143,151,159,167,175,183,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,912888366691,0,7265317039449,[(135, 3250337145),(15, 681509205759)],[143,159,175,191,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,912888366691,0,7265317039449,[(135, 3250337145),(23, 681509205759)],[151,159,183,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,912238299262,0,7279336480771,[(151, 3900404574),(143, 3900404574),(31, 768742936346)],[159,191,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,894968520795,0,7157797964073,[(135, 92849566625),(39, 681509205759)],[167,175,183,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨25,894318453366,0,7153897559499,[(167, 3900404574),(143, 111419479950),(47, 768742936346)],[175,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,894318453366,0,7153897559499,[(167, 3900404574),(151, 111419479950),(55, 768742936346)],[183,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,893668385937,0,7149347087496,[(183, 4550472003),(175, 4550472003),(159, 129989393275),(63, 855976666933)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨28,18569913325,0,148559306600,[(159, 7942064294435),(95, 610636114109)],[223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨29,0,0,0,[(223, 148559306600),(191, 7149347087496),(127, 697869844696)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,95,127,135,143,151,159,167,175,183,191,223]⟩
def initial : Sparse.Cells := [(29, 197, 126926370462393),(28, 39, 22463496592516),(27, 114, -722948945156382),(26, 20, -131213521874662),(25, 33, -200963251565306),(24, 7, -44540259721300),(23, 28, -198775232555072),(22, 6, -43721961607378),(21, 11, -78187326779989),(20, 3, -22000607309861),(19, 44, -24113835072309),(18, 11, -7856068351791),(17, 33, -224125047197990),(16, 7, -49028320812124),(15, 15, -91019726220675),(14, 3, -29660519491350),(13, 4, -25544237934350),(12, 1, -9649001657029),(11, 11, -85388423345269),(10, 3, -23775632926229),(9, 8, -61648544127635),(8, 2, -20162677410637),(7, 3, -21790438122937),(6, 1, -13883985825924),(5, 3, -23783433735377),(4, 1, -9704711397004),(3, 2, -15424923852253),(2, 1, -8061912680305),(1, 1, -13885285960782),(0, 1, -13826606990087)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,58,[]⟩,⟨3,17,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,11,[]⟩]
def batchB005 : List Choice := [⟨11,5,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨135,0,[]⟩,⟨143,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨167,0,[]⟩,⟨175,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB005)⟩
end NOTTKernel.R05552

namespace NOTTKernel.R05552
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05552

namespace NOTTKernel.R05552
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05552

namespace NOTTKernel.R05552
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05552

namespace NOTTKernel.R05552
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05552

namespace NOTTKernel.R05552
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05552

namespace NOTTKernel.R05552
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB005)
end NOTTKernel.R05552

namespace NOTTKernel.R05552
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,5,31,7],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05552
