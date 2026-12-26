import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04276
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,9,79],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10048976629697,[],[[32963764349060000,7,4,5],[322322072913600000,4,5,6],[247044415207000000000,5,3,6],[29822983926420000000,1,7],[257182106822000000000,5,6,7],[61220787120000000,1,0],[61220787120000000,1,1],[61220787120000000,1,2],[61220787120000000,1,3],[61220787120000000,1,4],[61220787120000000,1,5],[61220787120000000,1,6]]⟩
def wire : List Int := (([8,2,-25792315007603,30,0,0,0,3025152943624,0,0,1,1,0,3266075280119,0,1,0,-240922336495,2,1,1,3019030864912,0,1,0,6122078712,3,2,1,4313918033384,0,2,2,-2589774336944,1,-2095685506530,5,2,1,3259953201407,0,1,1,12244157424,7,3,1,4307795954672] ++ ([0,2,5,-3143528259795,3,18366236136,9,2,1,3257696946897,0,1,1,16756666444,11,3,1,4305539700162,0,2,9,-3143528259795,3,25134999666,13,3,1,3251574868185,0,2,9,18366236136,5,25134999666,15,4,1,4299417621450,0,3,13,-4191371013060,11,24488314848,7,33513332888,23,4] ++ [1,185983078159,0,1,7,16487251506052,31,5,1,177604744937,0,2,23,41891666110,15,20609064382565,35,3,1,4146301191361,0,1,3,502850526069,39,4,1,4140179112649,0,2,35,24488314848,7,670467368092,43,4,1,4137922858139,0,2,35,33513332888,11,670467368092,47,5,1,4131800779427])) ++ (([0,3,43,30610393560,39,41891666110,15,838084210115,55,5,1,18366236136,0,2,39,20609064382565,23,838084210115,63,6,1,9987902914,0,3,55,50269999332,47,24730877259078,31,1005701052138,73,3,1,5972825329803,0,1,9,-8145385148718,75,4,1,7020668083068,0,2,73,-4191371013060,11,-10860513531624] ++ [77,4,1,5966703251091,0,2,73,24488314848,13,-10860513531624,79,5,1,7014546004356,0,3,77,-5239213766325,75,30610393560,15,-13575641914530,95,6,1,2892733127843,0,2,79,24730877259078,31,-16290770297436,107,5,1,6853051241045,0,2,75,838084210115,43,-13575641914530,111,6,1,6846929162333,0,3]) ++ ([107,36732472272,79,1005701052138,47,-16290770297436,127,7,1,2725116285820,0,3,111,28852690135591,95,1173317894161,63,-19005898680342,207,6,1,4289429718536,0,1,79,16350697714920,223,7,1,167616842023,0,2,207,28852690135591,95,19075814000740,239,7,1,4121812876513,0,2,207,1173317894161,111,19075814000740,255,8] ++ [1,0,0,3,239,32974503012104,223,1340934736184,127,21800930286560])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,73,75,77,79,95,107,111,127,207,223,239,255],30,255,-25792315007603,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3025152943624,0,16798430882851,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,73,75,77,79,95,107,111,127,207,223,239,255]⟩] (HAppend.hAppend [⟨1,3266075280119,0,17039353219346,[(0, -240922336495)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,73,75,77,79,95,107,111,127,207,223,239,255]⟩] [⟨2,3019030864912,0,17599229220909,[(0, 6122078712)],[2,3,7,11,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,4313918033384,0,20189003557853,[(2, -2589774336944),(1, -2095685506530)],[3,7,11,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,3259953201407,0,17027109061922,[(1, 12244157424)],[5,7,13,15,23,31,39,47,55,63,77,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,4307795954672,0,20170637321717,[(5, -3143528259795),(3, 18366236136)],[7,15,23,31,39,47,55,63,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,3257696946897,0,20236792263997,[(1, 16756666444)],[9,11,13,15,31,43,47,63,73,75,77,79,95,107,111,127,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,4305539700162,0,24434285355769,[(9, -3143528259795),(3, 25134999666)],[11,15,31,43,47,63,75,79,95,107,111,127,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,3251574868185,0,20218426027861,[(9, 18366236136),(5, 25134999666)],[13,15,31,47,63,77,79,95,111,127,207,223,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,4299417621450,0,24409797040921,[(13, -4191371013060),(11, 24488314848),(7, 33513332888)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,185983078159,0,3683385815665,[(7, 16487251506052)],[23,31,55,63,95,127,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,177604744937,0,3800732658356,[(23, 41891666110),(15, 20609064382565)],[31,63,95,127,223,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,4146301191361,0,23478854302963,[(3, 502850526069)],[35,39,43,47,55,63,107,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,4140179112649,0,23454365988115,[(35, 24488314848),(7, 670467368092)],[39,47,55,63,111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,4137922858139,0,27556519258856,[(35, 33513332888),(11, 670467368092)],[43,47,63,107,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,4131800779427,0,27525908865296,[(43, 30610393560),(39, 41891666110),(15, 838084210115)],[47,63,111,127,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,18366236136,0,2845301605550,[(39, 20609064382565),(23, 838084210115)],[55,63,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,9987902914,0,2795031606218,[(55, 50269999332),(47, 24730877259078),(31, 1005701052138)],[63,127,255]⟩] (List.replicate 9 (default : Site))) (HAppend.hAppend [⟨18,5972825329803,0,39932900544525,[(9, -8145385148718)],[73,75,77,79,95,107,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,7020668083068,0,45178236389562,[(73, -4191371013060),(11, -10860513531624)],[75,79,95,107,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨20,5966703251091,0,39908412229677,[(73, 24488314848),(13, -10860513531624)],[77,79,95,111,127,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨21,7014546004356,0,45147625996002,[(77, -5239213766325),(75, 30610393560),(15, -13575641914530)],[79,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,2892733127843,0,20416748736924,[(79, 24730877259078),(31, -16290770297436)],[95,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) (HAppend.hAppend [⟨23,6853051241045,0,50690352894423,[(75, 838084210115),(43, -13575641914530)],[107,111,127,239,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,6846929162333,0,50653620422151,[(107, 36732472272),(79, 1005701052138),(47, -16290770297436)],[111,127,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨25,2725116285820,0,21800930286560,[(111, 28852690135591),(95, 1173317894161),(63, -19005898680342)],[127,255]⟩] (List.replicate 79 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,4289429718536,0,30193624871775,[(79, 16350697714920)],[207,223,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,167616842023,0,1340934736184,[(207, 28852690135591),(95, 19075814000740)],[223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,4121812876513,0,32974503012104,[(207, 1173317894161),(111, 19075814000740)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,0,0,0,[(239, 32974503012104),(223, 1340934736184),(127, 21800930286560)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,73,75,77,79,95,107,111,127,207,223,239]⟩
def initial : Sparse.Cells := [(29, 203, 959750207312463),(28, 57, -1316477989550906),(27, 41, 23059641841277),(26, 15, -374791670866035),(25, 105, -1970454120940180),(24, 42, -1760470275128366),(23, 9, -360110668569927),(22, 26, -530910203345793),(21, 15, -620052136589835),(20, 3, -107852377203298),(19, 4, -156549406488884),(18, 1, -34161865826372),(17, 37, -218174642236375),(16, 8, -69682839450347),(15, 18, -502489712647274),(14, 5, -139035389348853),(13, 5, -139071489421013),(12, 2, -55499189064325),(11, 11, -102622752370332),(10, 3, -36170924572504),(9, 8, -231450017856678),(8, 2, -51993972628526),(7, 3, -85614629054580),(6, 1, -26016480677654),(5, 3, -85632679090660),(4, 1, -26020993186674),(3, 2, -56504890116463),(2, 1, -25786192928891),(1, 1, -26033237344098),(0, 1, -25792315007603)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,29,[]⟩,⟨3,28,[]⟩,⟨5,31,[]⟩]
def batchB003 : List Choice := [⟨7,24,[]⟩,⟨9,10,[]⟩,⟨11,8,[]⟩,⟨13,7,[]⟩,⟨15,6,[]⟩,⟨23,21,[]⟩,⟨31,4,[]⟩,⟨35,8,[]⟩]
def batchB011 : List Choice := [⟨39,6,[]⟩,⟨43,3,[]⟩,⟨47,2,[]⟩,⟨55,4,[]⟩,⟨63,1,[]⟩,⟨73,0,[]⟩,⟨75,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨107,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB003 batchB011))⟩
end NOTTKernel.R04276

namespace NOTTKernel.R04276
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04276

namespace NOTTKernel.R04276
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04276

namespace NOTTKernel.R04276
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04276

namespace NOTTKernel.R04276
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04276

namespace NOTTKernel.R04276
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04276

namespace NOTTKernel.R04276
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB011 : batchB011.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04276

namespace NOTTKernel.R04276
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB003 passB011))
end NOTTKernel.R04276

namespace NOTTKernel.R04276
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,9,79],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04276
