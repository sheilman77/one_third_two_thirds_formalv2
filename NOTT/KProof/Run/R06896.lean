import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06896
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,31,55],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10011319708057,[],[[255192927457000000,4,3,4],[37035857025790000,7,4,5],[1192555748281000000000,5,5,7],[2044966013600000,25,6,20000,159707],[125551497714950000000,25,7,20,173],[14149635070000000,1,0],[14149635070000000,1,1],[14149635070000000,1,2],[14149635070000000,1,3],[14149635070000000,1,4],[14149635070000000,1,5],[14149635070000000,1,6],[14149635070000000,1,7]]⟩
def wire : List Int := (([8,1,-19887043119346,22,0,0,0,2563248982624,0,0,1,1,1,2561834019117,0,1,0,1414963507,2,1,1,2561834019117,0,1,0,1414963507,3,2,1,2746199506799,0,2,2,-368730975364,1,-368730975364,5,2,1,4859281481457,0,1,1,-4594894924680,7,3,1,5043646969139] ++ [0,2,5,-553096463046,3,-6892342387020,11,3,1,7074817534,0,1,3,8217374067795,15,4,1,2304522279874,0,2,11,-9189789849360,7,10956498757060,21,3,1,2599903412377,0,1,5,6778134207240,23,4,1,2784268900059,0,2,21,-737461950728,7,9037512276320,31,5,1,45144210794,0,2]) ++ ([23,13695623446325,15,11296890345400,37,3,1,6176340723967,0,1,5,-3951177727530,39,4,1,6360706211649,0,2,37,-737461950728,7,-5268236970040,47,5,1,3621581522384,0,2,39,13695623446325,15,-6585296212550,53,4,1,3916962654887,0,2,37,9037512276320,21,-5268236970040,55,5,1,4101328142569,0,3] ++ ([53,-921827438410,39,11296890345400,23,-6585296212550,63,6,1,1362203453304,0,3,55,16434748135590,47,13556268414480,31,-7902355455060,95,6,1,2829927015,0,1,31,253885702674,127,7,1,1319889169525,0,2,95,-9219414697570,63,296199986453,183,6,1,2781438973044,0,1,55,7919335017150,191,7,1,42314283779] ++ [0,2,183,19173872824855,63,9239224186675,255,8,1,0,0,2,191,338514270232,127,10559113356200])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,183,191,255],22,255,-19887043119346,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2563248982624,0,11550742913282,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,183,191,255]⟩] [⟨1,2561834019117,0,11549327949775,[(0, 1414963507)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,183,191,255]⟩]) (HAppend.hAppend [⟨2,2561834019117,0,11549327949775,[(0, 1414963507)],[2,3,7,11,15,23,31,39,47,55,63,95,127,183,191,255]⟩] (HAppend.hAppend [⟨3,2746199506799,0,11918058925139,[(2, -368730975364),(1, -368730975364)],[3,7,11,15,23,31,39,47,55,63,95,127,183,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,4859281481457,0,21329880064141,[(1, -4594894924680)],[5,7,15,21,23,31,37,39,47,53,55,63,95,127,183,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,5043646969139,0,23846973463764,[(5, -553096463046),(3, -6892342387020)],[7,15,23,31,39,47,55,63,95,127,183,191,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,7074817534,0,3700684857344,[(3, 8217374067795)],[11,15,31,47,63,95,127,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,2304522279874,0,12890474706704,[(11, -9189789849360),(7, 10956498757060)],[15,31,47,63,95,127,191,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,2599903412377,0,14551745856901,[(5, 6778134207240)],[21,23,31,53,55,63,95,127,183,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,2784268900059,0,15289207807629,[(21, -737461950728),(7, 9037512276320)],[23,31,55,63,95,127,183,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,45144210794,0,1593584361304,[(23, 13695623446325),(15, 11296890345400)],[31,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨11,6176340723967,0,34128171430407,[(5, -3951177727530)],[37,39,47,53,55,63,127,183,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨12,6360706211649,0,36829630317712,[(37, -737461950728),(7, -5268236970040)],[39,47,55,63,127,183,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨13,3621581522384,0,23134006871387,[(39, 13695623446325),(15, -6585296212550)],[47,63,127,191,255]⟩] (List.replicate 5 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,3916962654887,0,25090659154087,[(37, 9037512276320),(21, -5268236970040)],[53,55,63,127,183,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨15,4101328142569,0,26012486592497,[(53, -921827438410),(39, 11296890345400),(23, -6585296212550)],[55,63,127,183,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,1362203453304,0,9577738456907,[(55, 16434748135590),(47, 13556268414480),(31, -7902355455060)],[63,127,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨17,2829927015,0,1339698658630,[(31, 253885702674)],[95,127,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨18,1319889169525,0,10559113356200,[(95, -9219414697570),(63, 296199986453)],[127,255]⟩] (List.replicate 55 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,2781438973044,0,19512387095087,[(55, 7919335017150)],[183,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨20,42314283779,0,338514270232,[(183, 19173872824855),(63, 9239224186675)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨21,0,0,0,[(191, 338514270232),(127, 10559113356200)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,183,191]⟩
def initial : Sparse.Cells := [(21, 75, 102691029197019),(20, 38, 64573975690912),(19, 10, -141123975372934),(18, 37, -365433682942109),(17, 9, -46013495873059),(16, 28, -244739054411604),(15, 10, -220317325544434),(14, 2, -42364814375048),(13, 9, -191355959660725),(12, 4, -124300896248908),(11, 1, -28431700808049),(10, 9, -48298467197125),(9, 4, -70654336575058),(8, 1, -17702388873279),(7, 5, -88911076134367),(6, 2, -24073970126816),(5, 3, -79327022580011),(4, 1, -24480523080519),(3, 2, -40508718262406),(2, 1, -19885628155839),(1, 1, -19885628155839),(0, 1, -19887043119346)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,33,[]⟩,⟨2,36,[]⟩]
def batchB002 : List Choice := [⟨3,32,[]⟩,⟨5,9,[]⟩,⟨7,10,[]⟩,⟨11,24,[]⟩,⟨15,10,[]⟩]
def batchB007 : List Choice := [⟨21,13,[]⟩,⟨23,8,[]⟩,⟨31,4,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,1,[]⟩,⟨127,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB007))⟩
end NOTTKernel.R06896

namespace NOTTKernel.R06896
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06896

namespace NOTTKernel.R06896
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06896

namespace NOTTKernel.R06896
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06896

namespace NOTTKernel.R06896
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06896

namespace NOTTKernel.R06896
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06896

namespace NOTTKernel.R06896
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06896

namespace NOTTKernel.R06896
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB007))
end NOTTKernel.R06896

namespace NOTTKernel.R06896
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,31,55],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06896
