import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03994
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,2,31,13,223],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10045309192795,[],[[17254710057300000,3,5,6,5],[49137264497130000,7,6,7],[25671450565150000000,1,8],[2351615747954000000000,5,7,8],[50343547550000000,1,0],[50343547550000000,1,1],[50343547550000000,1,2],[50343547550000000,1,3],[50343547550000000,1,4],[50343547550000000,1,5],[50343547550000000,1,6],[50343547550000000,1,7]]⟩
def wire : List Int := (([9,2,-25118428580121,30,0,0,0,2607419894553,0,0,1,1,0,2602385539798,0,1,0,5034354755,2,1,1,2618432420152,0,1,0,-11012525599,3,2,1,2613398065397,0,2,2,10068709510,1,-22025051198,5,2,1,2597351185043,0,1,1,10068709510,7,3,1,2608363710642] ++ ([0,2,5,-33037576797,3,15103064265,9,2,1,2597351185043,0,1,1,10068709510,11,3,1,2608363710642,0,2,9,-33037576797,3,15103064265,13,3,1,6165239287319,0,2,9,-10703664306828,5,-10703664306828,15,4,1,6176251812918,0,3,13,-44050102396,11,-14271552409104,7,-14271552409104,23,4] ++ [1,2603329355887,0,1,7,20137419020,31,5,1,6171217458163,0,2,23,-17839440511380,15,25171773775,34,2,1,2424804084471,0,1,2,387256671362,35,3,1,2419769729716,0,2,34,15103064265,3,580885007043,39,4,1,2414735374961,0,2,35,20137419020,7,774513342724,43,4,1,2414735374961])) ++ (([0,2,35,20137419020,11,774513342724,47,5,1,5982623477237,0,3,43,-17839440511380,39,-17839440511380,15,968141678405,55,5,1,2409701020206,0,2,39,25171773775,23,968141678405,63,6,1,5977589122482,0,3,55,-21407328613656,47,30206128530,31,1161770014086,95,6,1,203697045192,0,1,31,35805122477826] ++ [127,7,1,10068709511,0,2,95,1355398349767,63,41772642890797,141,4,1,6370699886369,0,1,13,-821842396200,143,5,1,6381712411968,0,2,141,-55062627995,15,-1027302995250,159,6,1,6376678057213,0,2,143,30206128530,31,-1232763594300,175,6,1,6188084076287,0,2,143,1161770014086,47,-1232763594300]) ++ ([191,7,1,6183049721532,0,3,175,35240483285,159,1355398349767,63,-1438224193350,223,7,1,409157644242,0,2,159,41772642890797,95,-1438224193350,255,8,1,215529308561,0,3,223,1549026685448,191,47740163303768,127,-1643684792400,479,8,1,193628335681,0,1,223,1724234468488,511,9,1,0,0,2] ++ [479,1742655021129,255,1939763777049])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,141,143,159,175,191,223,255,479,511],30,511,-25118428580121,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2607419894553,0,19619362207350,[],[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,141,143,159,175,191,223,255,479,511]⟩] (HAppend.hAppend [⟨1,2602385539798,0,19614327852595,[(0, 5034354755)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,141,143,159,175,191,223,255,479,511]⟩] [⟨2,2618432420152,0,19662468493657,[(0, -11012525599)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,95,127,143,159,175,191,223,255,479,511]⟩])) (HAppend.hAppend [⟨3,2613398065397,0,19652399784147,[(2, 10068709510),(1, -22025051198)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127,143,159,175,191,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2597351185043,0,19604259143085,[(1, 10068709510)],[5,7,13,15,23,31,39,47,55,63,95,127,141,143,159,175,191,223,255,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2608363710642,0,19637296719882,[(5, -33037576797),(3, 15103064265)],[7,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,479,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,2597351185043,0,23177181600116,[(1, 10068709510)],[9,11,13,15,31,43,47,63,95,127,141,143,159,175,191,223,255,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,2608363710642,0,23210219176913,[(9, -33037576797),(3, 15103064265)],[11,15,31,43,47,63,95,127,143,159,175,191,223,255,479,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,6165239287319,0,37437721483621,[(9, -10703664306828),(5, -10703664306828)],[13,15,31,47,63,95,127,141,143,159,175,191,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,6176251812918,0,37481771586017,[(13, -44050102396),(11, -14271552409104),(7, -14271552409104)],[15,31,47,63,95,127,143,159,175,191,223,255,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,2603329355887,0,19617159300862,[(7, 20137419020)],[23,31,55,63,95,127,159,191,223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,6171217458163,0,37456599812242,[(23, -17839440511380),(15, 25171773775)],[31,63,95,127,159,191,223,255,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 2 (default : Site)) (HAppend.hAppend [⟨12,2424804084471,0,20721805518850,[(2, 387256671362)],[34,35,39,43,47,55,63,127,175,191,255,511]⟩] [⟨13,2419769729716,0,20706702454585,[(34, 15103064265),(3, 580885007043)],[35,39,43,47,55,63,127,175,191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,2414735374961,0,20686565035565,[(35, 20137419020),(7, 774513342724)],[39,47,55,63,127,175,191,255,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,2414735374961,0,24259487492596,[(35, 20137419020),(11, 774513342724)],[43,47,63,127,175,191,255,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨16,5982623477237,0,42098928003976,[(43, -17839440511380),(39, -17839440511380),(15, 968141678405)],[47,63,127,175,191,255,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,2409701020206,0,20661393261790,[(39, 25171773775),(23, 968141678405)],[55,63,127,191,255,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨18,5977589122482,0,42068721875446,[(55, -21407328613656),(47, 30206128530),(31, 1161770014086)],[63,127,191,255,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,203697045192,0,1651477334416,[(31, 35805122477826)],[95,127,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,10068709511,0,296078984649,[(95, 1355398349767),(63, 41772642890797)],[127,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨21,6370699886369,0,45214675880949,[(13, -821842396200)],[141,143,159,175,191,223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨22,6381712411968,0,45269738508944,[(141, -55062627995),(15, -1027302995250)],[143,159,175,191,223,255,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨23,6376678057213,0,45239532380414,[(143, 30206128530),(31, -1232763594300)],[159,191,223,255,479,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,6188084076287,0,49715167564102,[(143, 1161770014086),(47, -1232763594300)],[175,191,255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨25,6183049721532,0,49679927080817,[(175, 35240483285),(159, 1355398349767),(63, -1438224193350)],[191,255,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,409157644242,0,3466889489617,[(159, 41772642890797),(95, -1438224193350)],[223,255,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨27,215529308561,0,1939763777049,[(223, 1549026685448),(191, 47740163303768),(127, -1643684792400)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 223 (default : Site)) [⟨28,193628335681,0,1742655021129,[(223, 1724234468488)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨29,0,0,0,[(479, 1742655021129),(255, 1939763777049)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,141,143,159,175,191,223,255,479]⟩
def initial : Sparse.Cells := [(29, 206, 995428142792854),(28, 32, 34197490736543),(27, 174, 567946794173657),(26, 32, -20978012255073),(25, 91, -3721200689938221),(24, 30, -1210652720028266),(23, 21, -839568618788691),(22, 10, -389639505234336),(21, 2, -73257664437768),(20, 51, 29706202127),(19, 11, -42814428046269),(18, 40, -1642970963230921),(17, 9, -219042180082418),(16, 20, -807975643048790),(15, 6, -146797099380446),(14, 6, -146797099380446),(13, 3, -73820103028781),(12, 1, -24742184434358),(11, 11, -436670775302355),(10, 3, -75300536379837),(9, 8, -308053291578578),(8, 2, -71613979645368),(7, 3, -75360948636897),(6, 1, -25103325515856),(5, 3, -75360948636897),(4, 1, -25103325515856),(3, 2, -50254791672774),(2, 1, -25129441105720),(1, 1, -25113394225366),(0, 1, -25118428580121)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,8,[]⟩,⟨3,6,[]⟩,⟨5,5,[]⟩,⟨7,4,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,2,[]⟩,⟨31,0,[]⟩,⟨34,4,[]⟩,⟨35,3,[]⟩,⟨39,2,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,1,[]⟩,⟨63,0,[]⟩,⟨95,4,[]⟩,⟨127,0,[]⟩,⟨141,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R03994

namespace NOTTKernel.R03994
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03994

namespace NOTTKernel.R03994
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03994

namespace NOTTKernel.R03994
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03994

namespace NOTTKernel.R03994
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03994

namespace NOTTKernel.R03994
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R03994

namespace NOTTKernel.R03994
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,31,13,223],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03994
