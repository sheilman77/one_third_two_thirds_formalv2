import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07257
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,31,47,47],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005002170624,[],[[271551405027400000,4,6,7],[32831181121470000,7,7,8],[200068391878950000000,26,8,20,177],[5557967360000000,1,0],[5557967360000000,1,1],[5557967360000000,1,2],[5557967360000000,1,3],[5557967360000000,1,4],[5557967360000000,1,5],[5557967360000000,1,6],[5557967360000000,1,7],[5557967360000000,1,8]]⟩
def wire : List Int := (([9,1,-33294084964535,24,0,0,0,4006370008201,0,0,1,1,1,4005814211465,0,1,0,555796736,2,1,1,4005814211465,0,1,0,555796736,3,2,1,4005258414729,0,2,2,1111593472,1,1111593472,5,2,1,4005258414729,0,1,1,1111593472,7,3,1,4004702617993] ++ [0,2,5,1667390208,3,1667390208,11,3,1,4004702617993,0,1,3,1667390208,15,4,1,4004146821257,0,2,11,2223186944,7,2223186944,21,3,1,4004702617993,0,1,5,1667390208,23,4,1,4004146821257,0,2,21,2223186944,7,2223186944,31,5,1,4201280447381,0,2]) ++ ([23,-985668130620,15,-985668130620,47,5,1,5017299454156,0,1,15,-5065763164495,63,6,1,5214433080280,0,2,47,-1182801756744,31,-6078915797394,95,6,1,1287521177512,0,1,31,17482555619214,127,7,1,2300673810411,0,2,95,-7092068430293,63,20396314889083,175,6,1,3435431165913,0,1,47,9491209729458] ++ ([191,7,1,3632564792037,0,2,175,-1379935382868,63,11073078017701,255,8,1,718805522168,0,2,191,23310074158952,127,12654946305944,303,6,1,4298493931988,0,1,47,4312833133008,319,7,1,4495627558112,0,2,303,-1379935382868,63,5031638655176,383,8,1,1581868288243,0,2,319,23310074158952,127,5750444177344] ++ [431,7,1,2716625643745,0,2,303,11073078017701,175,5031638655176,447,8,1,2913759269869,0,3,431,-1577069008992,319,12654946305944,191,5750444177344,511,9,1,0,0,3,447,26223833428821,383,14236814594187,255,6469249699512])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,175,191,255,303,319,383,431,447,511],24,511,-33294084964535,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4006370008201,0,28534573031117,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,175,191,255,303,319,383,431,447,511]⟩] [⟨1,4005814211465,0,28534017234381,[(0, 555796736)],[1,3,5,7,11,15,21,23,31,47,63,95,127,175,191,255,303,319,383,431,447,511]⟩]) (HAppend.hAppend [⟨2,4005814211465,0,28534017234381,[(0, 555796736)],[2,3,7,11,15,23,31,47,63,95,127,175,191,255,303,319,383,431,447,511]⟩] (HAppend.hAppend [⟨3,4005258414729,0,28532905640909,[(2, 1111593472),(1, 1111593472)],[3,7,11,15,23,31,47,63,95,127,175,191,255,303,319,383,431,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,4005258414729,0,28532905640909,[(1, 1111593472)],[5,7,15,21,23,31,47,63,95,127,175,191,255,303,319,383,431,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,4004702617993,0,28531238250701,[(5, 1667390208),(3, 1667390208)],[7,15,23,31,47,63,95,127,175,191,255,303,319,383,431,447,511]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨6,4004702617993,0,28531238250701,[(3, 1667390208)],[11,15,31,47,63,95,127,175,191,255,303,319,383,431,447,511]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,4004146821257,0,28529015063757,[(11, 2223186944),(7, 2223186944)],[15,31,47,63,95,127,175,191,255,303,319,383,431,447,511]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨8,4004702617993,0,28531238250701,[(5, 1667390208)],[21,23,31,63,95,127,191,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,4004146821257,0,28529015063757,[(21, 2223186944),(7, 2223186944)],[23,31,63,95,127,191,255,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,4201280447381,0,29514683194377,[(23, -985668130620),(15, -985668130620)],[31,63,95,127,191,255,319,383,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨11,5017299454156,0,37890598205054,[(15, -5065763164495)],[47,63,127,175,191,255,303,319,383,431,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,5214433080280,0,39520510894539,[(47, -1182801756744),(31, -6078915797394)],[63,127,191,255,319,383,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,1287521177512,0,12032127575163,[(31, 17482555619214)],[95,127,255,383,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨14,2300673810411,0,19124196005456,[(95, -7092068430293),(63, 20396314889083)],[127,255,383,511]⟩] (List.replicate 47 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,3435431165913,0,28399388475596,[(47, 9491209729458)],[175,191,255,431,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,3632564792037,0,29779323858464,[(175, -1379935382868),(63, 11073078017701)],[191,255,447,511]⟩])) (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨17,718805522168,0,6469249699512,[(191, 23310074158952),(127, 12654946305944)],[255,511]⟩] (List.replicate 47 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,4298493931988,0,35719842437530,[(47, 4312833133008)],[303,319,383,431,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨19,4495627558112,0,37546888753139,[(303, -1379935382868),(63, 5031638655176)],[319,383,447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨20,1581868288243,0,14236814594187,[(319, 23310074158952),(127, 5750444177344)],[383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) (HAppend.hAppend [⟨21,2716625643745,0,24646764419829,[(303, 11073078017701),(175, 5031638655176)],[431,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨22,2913759269869,0,26223833428821,[(431, -1577069008992),(319, 12654946305944),(191, 5750444177344)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨23,0,0,0,[(447, 26223833428821),(383, 14236814594187),(255, 6469249699512)],[511]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,95,127,175,191,255,303,319,383,431,447]⟩
def initial : Sparse.Cells := [(23, 132, 107735440283555),(22, 48, -1124650298397747),(21, 10, -233999103939985),(20, 42, -582644274626432),(19, 19, -667527478803957),(18, 5, -170207285143310),(17, 42, -313368691611032),(16, 19, -557055444746357),(15, 5, -144315402161060),(14, 23, -490268420921475),(13, 9, -151124755577229),(12, 14, -560863457918771),(11, 5, -191771450808350),(10, 9, -308467756150155),(9, 4, -133154107988700),(8, 1, -33290750184119),(7, 5, -166442634985875),(6, 2, -66581500368238),(5, 3, -99872250552357),(4, 1, -33292417574327),(3, 2, -66584835148654),(2, 1, -33293529167799),(1, 1, -33293529167799),(0, 1, -33294084964535)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,10,[]⟩,⟨2,8,[]⟩,⟨3,7,[]⟩,⟨5,7,[]⟩,⟨7,5,[]⟩,⟨11,4,[]⟩,⟨15,3,[]⟩,⟨21,4,[]⟩,⟨23,3,[]⟩,⟨31,2,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,3,[]⟩,⟨127,2,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨255,1,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07257

namespace NOTTKernel.R07257
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07257

namespace NOTTKernel.R07257
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07257

namespace NOTTKernel.R07257
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07257

namespace NOTTKernel.R07257
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07257

namespace NOTTKernel.R07257
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07257

namespace NOTTKernel.R07257
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,31,47,47],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07257
