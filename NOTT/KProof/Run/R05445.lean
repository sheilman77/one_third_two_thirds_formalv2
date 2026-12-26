import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05445
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,31,43],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10009827184776,[],[[44185397965300000,3,3,4,3],[47327768449430000,7,4,5],[938207285580000000,1,6],[35382517557030000000,1,7],[1195753487337000000000,5,5,7],[12283980970000000,1,0],[12283980970000000,1,1],[12283980970000000,1,2],[12283980970000000,1,3],[12283980970000000,1,4],[12283980970000000,1,5]]⟩
def wire : List Int := (([8,2,-32166350499336,24,0,0,0,3639442872841,0,0,1,1,0,3679306894852,0,1,0,-39864022011,2,1,1,3638214474744,0,1,0,1228398097,3,2,1,6050163668903,0,2,2,-4823898388318,1,-4741713548102,5,2,1,3678078496755,0,1,1,2456796194,7,3,1,6048935270806] ++ [0,2,5,-7112570322153,3,3685194291,9,2,1,3195132096995,0,1,1,968349595714,11,3,1,5565988871046,0,2,9,-7112570322153,3,1452524393571,13,3,1,3193903698898,0,2,9,3685194291,5,1452524393571,15,4,1,5564760472949,0,3,13,-9483427096204,11,4913592388,7,1936699191428,23,4]) ++ ([1,580452322609,0,1,7,21873931792788,31,5,1,96277524752,0,2,23,2420873989285,15,27342414740985,35,3,1,8390205141075,0,1,3,-7020124416516,39,4,1,8388976742978,0,2,35,4913592388,7,-9360165888688,43,4,1,7906030343218,0,2,35,1936699191428,11,-9360165888688,47,5,1,7904801945121] ++ ([0,3,43,6141990485,39,2420873989285,15,-11700207360860,55,5,1,2920493794781,0,2,39,27342414740985,23,-11700207360860,63,6,1,2436318996924,0,3,55,2905048787142,47,32810897689182,31,-14040248833032,95,6,1,2456796194,0,1,31,562924371348,127,7,1,2342498268366,0,2,95,-16380290305204,63,656745099906] ++ [171,5,1,5563532074852,0,1,43,11712491341830,175,6,1,5562303676755,0,2,171,7370388582,47,14054989610196,191,7,1,93820728558,0,2,175,38279380637379,63,16397487878562,255,8,1,0,0,2,191,750565828464,127,18739986146928])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,171,175,191,255],24,255,-32166350499336,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3639442872841,0,20067448447175,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,171,175,191,255]⟩] [⟨1,3679306894852,0,20107312469186,[(0, -39864022011)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,171,175,191,255]⟩]) (HAppend.hAppend [⟨2,3638214474744,0,22397212801118,[(0, 1228398097)],[2,3,7,11,15,23,31,35,39,43,47,55,63,95,127,171,175,191,255]⟩] (HAppend.hAppend [⟨3,6050163668903,0,27221111189436,[(2, -4823898388318),(1, -4741713548102)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127,171,175,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3678078496755,0,20104855672992,[(1, 2456796194)],[5,7,13,15,23,31,39,47,55,63,95,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,6048935270806,0,27217425995145,[(5, -7112570322153),(3, 3685194291)],[7,15,23,31,39,47,55,63,95,127,175,191,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,3195132096995,0,20785293052144,[(1, 968349595714)],[9,11,13,15,31,43,47,63,95,127,171,175,191,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,5565988871046,0,30269948546445,[(9, -7112570322153),(3, 1452524393571)],[11,15,31,43,47,63,95,127,171,175,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,3193903698898,0,20781607857853,[(9, 3685194291),(5, 1452524393571)],[13,15,31,47,63,95,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,5564760472949,0,30265034954057,[(13, -9483427096204),(11, 4913592388),(7, 1936699191428)],[15,31,47,63,95,127,175,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,580452322609,0,5343494202357,[(7, 21873931792788)],[23,31,55,63,95,127,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨11,96277524752,0,2922620213072,[(23, 2420873989285),(15, 27342414740985)],[31,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,8390205141075,0,47400430827541,[(3, -7020124416516)],[35,39,43,47,55,63,127,171,175,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,8388976742978,0,47395517235153,[(35, 4913592388),(7, -9360165888688)],[39,47,55,63,127,175,191,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨14,7906030343218,0,49965093386693,[(35, 1936699191428),(11, -9360165888688)],[43,47,63,127,171,175,191,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,7904801945121,0,49958951396208,[(43, 6141990485),(39, 2420873989285),(15, -11700207360860)],[47,63,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,2920493794781,0,20053102494168,[(39, 27342414740985),(23, -11700207360860)],[55,63,127,191,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,2436318996924,0,17148053707026,[(55, 2905048787142),(47, 32810897689182),(31, -14040248833032)],[63,127,191,255]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,2456796194,0,2359695841724,[(31, 562924371348)],[95,127,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨19,2342498268366,0,18739986146928,[(95, -16380290305204),(63, 656745099906)],[127,255]⟩] (HAppend.hAppend (List.replicate 43 (default : Site)) [⟨20,5563532074852,0,39037316854425,[(43, 11712491341830)],[171,175,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨21,5562303676755,0,39029946465843,[(171, 7370388582),(47, 14054989610196)],[175,191,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨22,93820728558,0,750565828464,[(175, 38279380637379),(63, 16397487878562)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨23,0,0,0,[(191, 750565828464),(127, 18739986146928)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,171,175,191]⟩
def initial : Sparse.Cells := [(23, 108, 91810392753236),(22, 60, 81699523422799),(21, 23, -740060164974554),(20, 5, -163004174985746),(19, 48, -934442415429947),(18, 11, -113185673000067),(17, 37, -665373117769158),(16, 8, -175306433308077),(15, 18, -830082654915246),(14, 5, -221566631694896),(13, 5, -229293774091056),(12, 2, -87977197392038),(11, 11, -119377841084895),(10, 3, -47624110839366),(9, 8, -297755670141264),(8, 2, -61985413062924),(7, 3, -109382335019650),(6, 1, -31237864925633),(5, 3, -113245906217730),(4, 1, -32203757725153),(3, 2, -73936948559006),(2, 1, -32165122101239),(1, 1, -32206214521347),(0, 1, -32166350499336)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,30,[]⟩,⟨3,29,[]⟩]
def batchB002 : List Choice := [⟨5,36,[]⟩,⟨7,23,[]⟩,⟨9,25,[]⟩]
def batchB005 : List Choice := [⟨11,13,[]⟩,⟨13,13,[]⟩,⟨15,8,[]⟩,⟨23,26,[1,17]⟩,⟨31,6,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,2,[]⟩,⟨127,0,[]⟩,⟨171,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB005))⟩
end NOTTKernel.R05445

namespace NOTTKernel.R05445
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05445

namespace NOTTKernel.R05445
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05445

namespace NOTTKernel.R05445
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05445

namespace NOTTKernel.R05445
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05445

namespace NOTTKernel.R05445
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05445

namespace NOTTKernel.R05445
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05445

namespace NOTTKernel.R05445
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB005))
end NOTTKernel.R05445

namespace NOTTKernel.R05445
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,31,43],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05445
