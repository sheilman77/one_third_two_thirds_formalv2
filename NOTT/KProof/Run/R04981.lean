import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04981
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,31,15,143],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10076765598477,[],[[29203676006500000,3,5,6,5],[48539816199670000,7,6,7],[26077558811450000000,1,8],[2254755249764000000000,5,7,8],[85295109420000000,1,0],[85295109420000000,1,1],[85295109420000000,1,2],[85295109420000000,1,3],[85295109420000000,1,4],[85295109420000000,1,5],[85295109420000000,1,6],[85295109420000000,1,7]]⟩
def wire : List Int := (([9,2,-25670147001764,32,0,0,0,2675991968679,0,0,1,1,0,2667462457737,0,1,0,8529510942,2,1,1,2667462457737,0,1,0,8529510942,3,2,1,2686092365482,0,2,2,-37259815490,1,-37259815490,5,2,1,2658932946795,0,1,1,17059021884,7,3,1,2677562854540] ++ ([0,2,5,-55889723235,3,25588532826,9,2,1,2658932946795,0,1,1,17059021884,11,3,1,2677562854540,0,2,9,-55889723235,3,25588532826,13,3,1,2650403435853,0,2,9,25588532826,5,25588532826,15,4,1,6130245725005,0,3,13,-13919369156608,11,-13810731481860,7,-13810731481860,23,4] ++ [1,2669033343598,0,1,7,34118043768,31,5,1,6121716214063,0,2,23,-17263414352325,15,42647554710,35,3,1,2358366675789,0,1,3,983177069079,39,4,1,2349837164847,0,2,35,34118043768,7,1310902758772,43,4,1,2349837164847,0,2,35,34118043768,11,1310902758772,47,5,1,5802520035312])) ++ (([0,3,43,-17263414352325,39,-17263414352325,15,1638628448465,55,5,1,2341307653905,0,2,39,42647554710,23,1638628448465,63,6,1,5793990524370,0,3,55,-20716097222790,47,51177065652,31,1966354138158,95,6,1,344784711577,0,1,31,34661589014916,127,7,1,17059021884,0,2,95,2294079827851,63,40438520517402] ++ [143,5,1,6466187334502,0,1,15,-1679708047485,159,6,1,6457657823560,0,2,143,51177065652,31,-2015649656982,175,6,1,6138461644809,0,2,143,1966354138158,47,-2015649656982,191,7,1,6129932133867,0,3,175,59706576594,159,2294079827851,63,-2351591266479,223,7,1,680726321074,0,2,159,40438520517402]) ++ ([95,-2351591266479,255,8,1,353000631381,0,3,223,2621805517544,191,46215452019888,127,-2687532875976,399,6,1,6113186703121,0,1,143,2118003788286,415,7,1,6104657192179,0,2,399,59706576594,159,2471004419667,431,7,1,5785461013428,0,2,399,2294079827851,175,2471004419667,447,8,1,5776931502486,0,3] ++ [431,68236087536,415,2621805517544,191,2824005051048,479,8,1,327725689693,0,2,415,46215452019888,223,2824005051048,511,9,1,0,0,3,479,2949531207237,447,51992383522374,255,3177005682429])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,143,159,175,191,223,255,399,415,431,447,479,511],32,511,-25670147001764,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2675991968679,0,20185544150254,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩] (HAppend.hAppend [⟨1,2667462457737,0,20177014639312,[(0, 8529510942)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩] [⟨2,2667462457737,0,20204174057999,[(0, 8529510942)],[2,3,7,11,15,23,31,35,39,43,47,55,63,95,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,2686092365482,0,20241433873489,[(2, -37259815490),(1, -37259815490)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,2658932946795,0,20159955617428,[(1, 17059021884)],[5,7,13,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,2677562854540,0,20215845340663,[(5, -55889723235),(3, 25588532826)],[7,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨6,2658932946795,0,23594008580148,[(1, 17059021884)],[9,11,13,15,31,43,47,63,95,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,2677562854540,0,23677057722070,[(9, -55889723235),(3, 25588532826)],[11,15,31,43,47,63,95,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,2650403435853,0,23568420047322,[(9, 25588532826),(5, 25588532826)],[13,15,31,47,63,95,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,6130245725005,0,37487789203930,[(13, -13919369156608),(11, -13810731481860),(7, -13810731481860)],[15,31,47,63,95,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,2669033343598,0,20181727296895,[(7, 34118043768)],[23,31,55,63,95,127,159,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,6121716214063,0,37445141649220,[(23, -17263414352325),(15, 42647554710)],[31,63,95,127,159,191,223,255,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,2358366675789,0,20288661699543,[(3, 983177069079)],[35,39,43,47,55,63,127,175,191,255,431,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,2349837164847,0,20254543655775,[(35, 34118043768),(7, 1310902758772)],[39,47,55,63,127,175,191,255,431,447,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,2349837164847,0,23715756037182,[(35, 34118043768),(11, 1310902758772)],[43,47,63,127,175,191,255,431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,5802520035312,0,40979170389507,[(43, -17263414352325),(39, -17263414352325),(15, 1638628448465)],[47,63,127,175,191,255,431,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,2341307653905,0,20211896101065,[(39, 42647554710),(23, 1638628448465)],[55,63,127,191,255,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,5793990524370,0,40927993323855,[(55, -20716097222790),(47, 51177065652),(31, 1966354138158)],[63,127,191,255,447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨18,344784711577,0,2783552634304,[(31, 34661589014916)],[95,127,223,255,479,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨19,17059021884,0,489472806453,[(95, 2294079827851),(63, 40438520517402)],[127,255,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,6466187334502,0,46263233841339,[(15, -1679708047485)],[143,159,175,191,223,255,399,415,431,447,479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨21,6457657823560,0,46212056775687,[(143, 51177065652),(31, -2015649656982)],[159,191,223,255,415,447,479,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨22,6138461644809,0,49452164278911,[(143, 1966354138158),(47, -2015649656982)],[175,191,255,431,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨23,6129932133867,0,49392457702317,[(175, 59706576594),(159, 2294079827851),(63, -2351591266479)],[191,255,447,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨24,680726321074,0,5773536258285,[(159, 40438520517402),(95, -2351591266479)],[223,255,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,353000631381,0,3177005682429,[(223, 2621805517544),(191, 46215452019888),(127, -2687532875976)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 143 (default : Site)) [⟨26,6113186703121,0,49224689803719,[(143, 2118003788286)],[399,415,431,447,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,6104657192179,0,49164983227125,[(399, 59706576594),(159, 2471004419667)],[415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,5785461013428,0,52060619609910,[(399, 2294079827851),(175, 2471004419667)],[431,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,5776931502486,0,51992383522374,[(431, 68236087536),(415, 2621805517544),(191, 2824005051048)],[447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨30,327725689693,0,2949531207237,[(415, 46215452019888),(223, 2824005051048)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨31,0,0,0,[(479, 2949531207237),(447, 51992383522374),(255, 3177005682429)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,143,159,175,191,223,255,399,415,431,447,479]⟩
def initial : Sparse.Cells := [(31, 360, 2968104962533593),(30, 57, 155419621471014),(29, 143, -5467045005058120),(28, 34, -1300468840939452),(27, 27, -1060766381460439),(26, 8, -312528752628482),(25, 160, 168375314420068),(24, 30, -116351353136963),(23, 82, -3410486972794077),(22, 26, -1070538841845120),(21, 19, -795664365418382),(20, 8, -329472782934770),(19, 48, -44106012759180),(18, 11, -63151373617950),(17, 37, -1502414776391465),(16, 8, -194293030338655),(15, 18, -720515198189938),(14, 5, -122477481849759),(13, 5, -122477481849759),(12, 2, -49431400474466),(11, 11, -444428852782026),(10, 3, -76944671607841),(9, 8, -316035118554890),(8, 2, -51237939872224),(7, 3, -77047025739145),(6, 1, -25644558468938),(5, 3, -77047025739145),(4, 1, -25644558468938),(3, 2, -51397754612624),(2, 1, -25661617490822),(1, 1, -25661617490822),(0, 1, -25670147001764)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,7,[]⟩,⟨3,6,[]⟩,⟨5,5,[]⟩,⟨7,4,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,4,[]⟩,⟨31,0,[]⟩,⟨35,3,[]⟩,⟨39,2,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,1,[]⟩,⟨63,0,[]⟩,⟨95,4,[]⟩,⟨127,1,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨399,0,[]⟩,⟨415,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R04981

namespace NOTTKernel.R04981
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04981

namespace NOTTKernel.R04981
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04981

namespace NOTTKernel.R04981
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04981

namespace NOTTKernel.R04981
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04981

namespace NOTTKernel.R04981
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R04981

namespace NOTTKernel.R04981
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,31,15,143],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04981
