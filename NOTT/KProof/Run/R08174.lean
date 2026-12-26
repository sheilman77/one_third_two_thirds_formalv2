import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08174
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,11,127],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003429538111,[],[[248980655783600000,0,3,4],[302044145936500000,0,4,5],[404383821204600000,0,5,6],[2229568853760000,7,4,5],[2233855776400000000,1,7],[4286922640000000,1,0],[4286922640000000,1,1],[4286922640000000,1,2],[4286922640000000,1,3],[4286922640000000,1,4],[4286922640000000,1,5],[4286922640000000,1,6]]⟩
def wire : List Int := (([8,7,-5220894038796,23,0,0,0,226386423487,0,0,1,1,0,225957731223,0,1,0,428692264,2,1,0,225957731223,0,1,0,428692264,3,2,1,225529038959,0,2,2,857384528,1,857384528,5,2,1,280944972820,0,1,1,-109974483194,7,3,1,280516280556] ++ [0,2,5,1286076792,3,-164961724791,11,3,1,225100346695,0,1,3,1286076792,15,4,1,280087588292,0,2,11,-219948966388,7,1714769056,21,3,1,2143461320,0,1,5,3326211092336,23,4,1,1714769056,0,2,21,1714769056,7,3605012603836,31,5,1,1286076792,0,2]) ++ ([23,2143461320,15,1394007557500,37,3,1,503473165932,0,1,5,2352856880029,39,4,1,503044473668,0,2,37,1714769056,7,2130328686917,47,5,1,502615781404,0,2,39,2143461320,15,1907800493805,53,4,1,224671654432,0,2,37,3605012603836,21,-890112772448,55,5,1,224242962168,0,3] ++ ([53,2143461320,39,3883814115336,23,-1112640965560,63,6,1,223814269904,0,3,55,2572153584,47,1672809069000,31,-1335169158672,75,4,1,224671654431,0,1,11,4045552981102,79,5,1,279658896028,0,2,75,-274936207985,15,4045981673366,95,6,1,857384528,0,2,79,1672809069000,31,4046410365630,111,6] ++ [1,502187089140,0,2,79,1685272300693,47,2572153584,127,7,1,223385577640,0,3,111,1951610580500,95,-1557697351784,63,3000845848,255,8,1,0,0,1,127,1787084621120])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,255],23,255,-5220894038796,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,226386423487,0,1631547052992,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,255]⟩] [⟨1,225957731223,0,1631118360728,[(0, 428692264)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,255]⟩]) (HAppend.hAppend [⟨2,225957731223,0,1631118360728,[(0, 428692264)],[2,3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,255]⟩] (HAppend.hAppend [⟨3,225529038959,0,1630260976200,[(2, 857384528),(1, 857384528)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,280944972820,0,1851924711644,[(1, -109974483194)],[5,7,15,21,23,31,37,39,47,53,55,63,79,95,111,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,280516280556,0,1850638634852,[(5, 1286076792),(3, -164961724791)],[7,15,23,31,39,47,55,63,79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,225100346695,0,1628974899408,[(3, 1286076792)],[11,15,31,47,63,75,79,95,111,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,280087588292,0,1848923865796,[(11, -219948966388),(7, 1714769056)],[15,31,47,63,79,95,111,127,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,2143461320,0,458774538672,[(5, 3326211092336)],[21,23,31,53,55,63,95,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,1714769056,0,457059769616,[(21, 1714769056),(7, 3605012603836)],[23,31,55,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,1286076792,0,454916308296,[(23, 2143461320),(15, 1394007557500)],[31,63,95,127,255]⟩])) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨11,503473165932,0,3466752766344,[(5, 2352856880029)],[37,39,47,53,55,63,111,127,255]⟩] (List.replicate 1 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,503044473668,0,3465037997288,[(37, 1714769056),(7, 2130328686917)],[39,47,55,63,111,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,502615781404,0,3462894535968,[(39, 2143461320),(15, 1907800493805)],[47,63,111,127,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨14,224671654432,0,1794801081872,[(37, 3605012603836),(21, -890112772448)],[53,55,63,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,224242962168,0,1792657620552,[(53, 2143461320),(39, 3883814115336),(23, -1112640965560)],[55,63,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,223814269904,0,1790085466968,[(55, 2572153584),(47, 1672809069000),(31, -1335169158672)],[63,127,255]⟩] (List.replicate 11 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,224671654431,0,1627260130351,[(11, 4045552981102)],[75,79,95,111,127,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨18,279658896028,0,1902196338336,[(75, -274936207985),(15, 4045981673366)],[79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,857384528,0,229387269336,[(79, 1672809069000),(31, 4046410365630)],[95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,502187089140,0,3738695201620,[(79, 1685272300693),(47, 2572153584)],[111,127,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨21,223385577640,0,1787084621120,[(111, 1951610580500),(95, -1557697351784),(63, 3000845848)],[127,255]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨22,0,0,0,[(127, 1787084621120)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127]⟩
def initial : Sparse.Cells := [(22, 60, 31442068720836),(21, 60, -75783008546364),(20, 16, -27920426347474),(19, 16, 11215316220628),(18, 7, -9635192379916),(17, 2, -2345537808220),(16, 28, -65464533762718),(15, 10, -11146876863719),(14, 2, -2266911855699),(13, 9, -30105289454665),(12, 4, -12683175246414),(11, 1, -2977582949697),(10, 9, -27276848173126),(9, 4, -7285769283350),(8, 1, -2004228737390),(7, 5, -26969690522556),(6, 2, -10436643770424),(5, 3, -16098293126524),(4, 1, -5330439829726),(3, 2, -10439215924008),(2, 1, -5220465346532),(1, 1, -5220465346532),(0, 1, -5220894038796)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,109,[]⟩]
def batchB001 : List Choice := [⟨5,79,[]⟩]
def batchB002 : List Choice := [⟨7,34,[]⟩,⟨11,25,[]⟩,⟨15,12,[]⟩]
def batchB005 : List Choice := [⟨21,28,[]⟩,⟨23,10,[]⟩,⟨31,4,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,2,[]⟩,⟨53,0,[]⟩,⟨55,2,[]⟩,⟨63,1,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB005))⟩
end NOTTKernel.R08174

namespace NOTTKernel.R08174
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08174

namespace NOTTKernel.R08174
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08174

namespace NOTTKernel.R08174
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08174

namespace NOTTKernel.R08174
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 16, 75559297019356769698878202841078697309905329185011983520802707842757942476865044302806459183902477958874730290152179102240636155901762233716835097928208398972581392830732074647437484998555691324227558528388250408676359066259530422929117458156641374123185829001328858164891081085483658086579771862230478536757026528273343925037809717203927998292882325303699034929829247050661262600924898174108964778185227916020720196254842727209398213555054336463029901717228242248636390575222883324627642562023292159511039134616560182949581319331862)] 10 39948022688047399734827867453443)]
theorem rootB000 : Sparse.beginGate view 3 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(2251799813685248, 9, 4891338365493461391009376651488647167262231488953846899904107132422842106080572200257803573939780894778457965701971946948993443456750449075532298668886347845257027235584378605509911197448205773342314529893686409300273711063271197808499249125868902001115728801880686068248136536490798119415918806015811606)] 1 63),(Sparse.frame 127 [(1125899906842624, 16, 75559297019356769698878202841078697309905329185011983520802707842757942476865044302806459183902477958874730290152179102240636155901762233716835097928208398972581392830732074647437484998555691324227558528388250408676359066259530422929117458156641374123185829001328858164891081085483658086579771862230478536757026528273343925037809717203927998292882325303699034929829247050661262600924898174108964778185227916020720196254842727209398213555054336463029901717228242248636390575222883324627642562023292159511039134616560182949581319331862)] 6 2270782186317740055)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 109 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 13 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R08174

namespace NOTTKernel.R08174
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 3 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R08174

namespace NOTTKernel.R08174
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08174

namespace NOTTKernel.R08174
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08174

namespace NOTTKernel.R08174
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08174

namespace NOTTKernel.R08174
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB005))
end NOTTKernel.R08174

namespace NOTTKernel.R08174
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,11,127],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08174
