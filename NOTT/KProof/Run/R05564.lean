import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05564
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,5,31,63],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10013461122919,[],[[281573550824800000,4,1,2],[35921322458760000,7,4,5],[776396737627000000000,5,5,7],[2815735508248000000,27,8688],[16826403650000000,1,0],[16826403650000000,1,1],[16826403650000000,1,2],[16826403650000000,1,3],[16826403650000000,1,4],[16826403650000000,1,5],[16826403650000000,1,6],[16826403650000000,1,7]]⟩
def wire : List Int := (([8,6,-22250233889113,22,0,0,0,3034182176166,-16894413049488,0,1,1,0,3237485080802,-16894413049488,1,0,-203302904636,2,1,1,11778482553,0,1,0,3022403693613,3,2,1,215081387189,0,2,2,-406605809272,1,6044807387226,5,2,1,7515773611025,-16894413049488,1,1,-8556577060446,7,3,1,4493369917412] ++ [0,2,5,9067211080839,3,-12834865590669,9,2,1,3235802440437,-16894413049488,1,1,3365280730,11,3,1,213398746824,0,2,9,9067211080839,3,5047921095,13,3,1,7514090970660,-16894413049488,2,9,-12834865590669,5,5047921095,15,4,1,4491687277047,0,3,13,12089614774452,11,-17113154120892,7,6730561460,23,4]) ++ ([1,6730561459,0,1,7,17946557423812,31,5,1,5047921094,0,2,23,8413201825,15,22433196779765,37,3,1,9553429741282,-16894413049488,1,5,-6112968390771,39,4,1,6531026047669,0,2,37,12089614774452,7,-8150624521028,45,4,1,9551747100917,-16894413049488,2,37,6730561460,13,-8150624521028,47,5,1,6529343407304] ++ ([0,3,45,15112018468065,39,8413201825,15,-10188280651285,55,5,1,2044386691716,0,2,39,22433196779765,23,-10188280651285,63,6,1,2042704051351,0,3,55,10095842190,47,26919836135718,31,-12225936781542,95,6,1,3365280729,0,1,31,10095842190,127,7,1,2041021410986,0,2,95,-14263592911799,63,11778482555] ++ [191,7,1,1682640365,0,1,63,14287149876902,255,8,1,0,0,2,191,13461122920,127,16328171287888])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,95,127,191,255],22,255,-22250233889113,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3034182176166,-16894413049488,9810577137588,[],[0,1,2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,95,127,191,255]⟩] [⟨1,3237485080802,-16894413049488,13239586640473,[(0, -203302904636)],[1,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,95,127,191,255]⟩]) (HAppend.hAppend [⟨2,11778482553,0,6788173443975,[(0, 3022403693613)],[2,3,7,11,15,23,31,39,47,55,63,95,127,191,255]⟩] (HAppend.hAppend [⟨3,215081387189,0,7194779253247,[(2, -406605809272),(1, 6044807387226)],[3,7,11,15,23,31,39,47,55,63,95,127,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,7515773611025,-16894413049488,29096855924755,[(1, -8556577060446)],[5,7,13,15,23,31,37,39,45,47,55,63,95,127,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,4493369917412,0,20029644843916,[(5, 9067211080839),(3, -12834865590669)],[7,15,23,31,39,47,55,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,3235802440437,-16894413049488,16461927957991,[(1, 3365280730)],[9,11,13,15,31,45,47,63,95,127,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,213398746824,0,7394716877152,[(9, 9067211080839),(3, 5047921095)],[11,15,31,47,63,95,127,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,7514090970660,-16894413049488,36597485772496,[(9, -12834865590669),(5, 5047921095)],[13,15,31,45,47,63,95,127,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,4491687277047,0,24507870998044,[(13, 12089614774452),(11, -17113154120892),(7, 6730561460)],[15,31,47,63,95,127,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,6730561459,0,2083087420104,[(7, 17946557423812)],[23,31,55,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,5047921094,0,2074674218279,[(23, 8413201825),(15, 22433196779765)],[31,63,95,127,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨12,9553429741282,-16894413049488,48833518396229,[(5, -6112968390771)],[37,39,45,47,55,63,127,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨13,6531026047669,0,36743903621777,[(37, 12089614774452),(7, -8150624521028)],[39,47,55,63,127,191,255]⟩] (List.replicate 5 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,9551747100917,-16894413049488,56332465603605,[(37, 6730561460),(13, -8150624521028)],[45,47,63,127,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨15,6529343407304,0,41220447135540,[(45, 15112018468065),(39, 8413201825),(15, -10188280651285)],[47,63,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,2044386691716,0,14310706842012,[(39, 22433196779765),(23, -10188280651285)],[55,63,127,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,2042704051351,0,14300610999822,[(55, 10095842190),(47, 26919836135718),(31, -12225936781542)],[63,127,191,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨18,3365280729,0,2064578376089,[(31, 10095842190)],[95,127,255]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,2041021410986,0,16328171287888,[(95, -14263592911799),(63, 11778482555)],[127,255]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨20,1682640365,0,13461122920,[(63, 14287149876902)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨21,0,0,0,[(191, 13461122920),(127, 16328171287888)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,95,127,191]⟩
def initial : Sparse.Cells := [(21, 77, 103690524088632),(20, 33, 44754890464381),(19, 44, -659948120099181),(18, 11, -76716232520322),(17, 33, -426721055473385),(16, 7, -103789322328935),(15, 15, -515487354694176),(14, 3, -170390942910814),(13, 4, -133141140399587),(12, 1, -54017495294454),(11, 11, -76827286784412),(10, 3, -29816127094553),(9, 8, -226501973533454),(8, 2, -100078929135764),(7, 3, -49416030001285),(6, 1, -39344584562507),(5, 3, -83655799365989),(4, 1, -47904526903683),(3, 2, -36043165411295),(2, 1, -19227830195500),(1, 1, -39347949843237),(0, 1, -39144646938601)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,150,[]⟩]
def batchB001 : List Choice := [⟨3,77,[]⟩]
def batchB002 : List Choice := [⟨5,50,[]⟩,⟨7,23,[]⟩]
def batchB004 : List Choice := [⟨9,53,[]⟩,⟨11,13,[]⟩,⟨13,13,[]⟩,⟨15,8,[]⟩]
def batchB008 : List Choice := [⟨23,14,[]⟩,⟨31,4,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,1,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB004 batchB008)))⟩
end NOTTKernel.R05564

namespace NOTTKernel.R05564
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05564

namespace NOTTKernel.R05564
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05564

namespace NOTTKernel.R05564
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05564

namespace NOTTKernel.R05564
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(9007199254740992, 15, 8664565209422133065101440643581229757185350505287549759295300417799490687350266036622740910977661032942776867984642314736985438342908619928905566551110384069032014069958662768114219453200925339969174343802348029269520771672642420495984559411228353052377030143613866981692400060207620960434776882653949510705862767694470390544375026895476637079864713819788385571595944298142505147332180772803578535172392595666310794934375075080330481658316060629940649699559120278781431921718252880890873077372333227801610748436833232574402581)] 8 14358282333115170179520514)]
theorem rootB000 : Sparse.beginGate view 2 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(36028797018963968, 8, 11196906558623685079684750423632622743541521732851778514441467702132308492013259725794229833650371224070303716777950641982857533383316007383999447628333102877486612058840225576224234113192124291013954588554320415410131101332749109728510313563434728659365908074395123032624810888413878792213)] 1 95),(Sparse.frame 126 [(18014398509481984, 14, 235021227139115521486451804546245398550548122397097306635330613632589393981728780781408757555382736176965165433255593176928104716754889394995808032379523024915836638072484675743617810719328973970730157323433780646791642701267100188331061433312370123380890684532373346948922748283612760832154816677751522479051947823130170777244670673615692028471203902549645087217294432166954110284103806822399602618065618019136517646521081957629104950739893112467911720184062191941723040037695946444554329939890197)] 3 398522391),(Sparse.frame 127 [(9007199254740992, 15, 8664565209422133065101440643581229757185350505287549759295300417799490687350266036622740910977661032942776867984642314736985438342908619928905566551110384069032014069958662768114219453200925339969174343802348029269520771672642420495984559411228353052377030143613866981692400060207620960434776882653949510705862767694470390544375026895476637079864713819788385571595944298142505147332180772803578535172392595666310794934375075080330481658316060629940649699559120278781431921718252880890873077372333227801610748436833232574402581)] 6 3423281272200386567)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 150 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 54 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R05564

namespace NOTTKernel.R05564
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R05564

namespace NOTTKernel.R05564
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05564

namespace NOTTKernel.R05564
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05564

namespace NOTTKernel.R05564
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05564

namespace NOTTKernel.R05564
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05564

namespace NOTTKernel.R05564
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB004 passB008)))
end NOTTKernel.R05564

namespace NOTTKernel.R05564
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,5,31,63],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05564
