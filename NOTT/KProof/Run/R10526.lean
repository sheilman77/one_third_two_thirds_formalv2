import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10526
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,7,31,3],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10007791861447,[],[[26522188490240000,7,4,5],[282856464913400000,3,5,6,5],[22647541127620000,7,6,7],[225446238907900000,6,7],[9739826810000000,1,0],[9739826810000000,1,1],[9739826810000000,1,2],[9739826810000000,1,3],[9739826810000000,1,4],[9739826810000000,1,5],[9739826810000000,1,6],[9739826810000000,1,7]]⟩
def wire : List Int := (([8,7,-18023182637030,22,0,0,0,2262254250523,0,0,1,1,0,2261280267842,0,1,0,973982681,2,1,0,2261280267842,0,1,0,973982681,3,2,1,3032875922073,0,2,2,-1543191308462,1,-1543191308462,5,2,1,2260306285161,0,1,1,1947965362,7,3,1,3954167446687] ++ [0,2,5,-5081583484578,3,-2763874573842,15,4,1,3953193464006,0,1,7,3895930724,31,5,1,640791637377,0,1,15,16562009133145,39,4,1,3513791151527,0,1,7,1761505180640,47,5,1,3512817168846,0,2,39,4869913405,15,2201881475800,63,6,1,200415342217,0,2,47,19874410959774]) ++ ([31,2642257770960,95,6,1,640723556342,0,1,31,408486210,127,7,1,200347261182,0,2,95,3082634066120,63,476567245,131,3,1,2832528660891,0,1,3,601041783546,135,4,1,3753820185505,0,2,131,-3685166098456,7,801389044728,143,5,1,3752846202824,0,2,135,4869913405,15,1001736305910] ++ ([159,6,1,440444376195,0,2,143,19874410959774,31,1202083567092,167,5,1,3313443890345,0,2,135,2201881475800,39,1001736305910,175,6,1,3312469907664,0,3,167,5843896086,143,2642257770960,47,1202083567092,191,7,1,68081035,0,3,175,23186812786403,159,3082634066120,63,1402430828274,223,7,1,440376295160] ++ [0,2,159,476567245,95,1402430828274,255,8,1,0,0,3,223,3523010361280,191,544648280,127,1602778089456])))
def view : Image := ⟨[0,1,2,3,5,7,15,31,39,47,63,95,127,131,135,143,159,167,175,191,223,255],22,255,-18023182637030,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2262254250523,0,15532476774848,[],[0,1,2,3,5,7,15,31,39,47,63,95,127,131,135,143,159,167,175,191,223,255]⟩] [⟨1,2261280267842,0,15531502792167,[(0, 973982681)],[1,3,5,7,15,31,39,47,63,95,127,131,135,143,159,167,175,191,223,255]⟩]) (HAppend.hAppend [⟨2,2261280267842,0,16304072429079,[(0, 973982681)],[2,3,7,15,31,39,47,63,95,127,131,135,143,159,167,175,191,223,255]⟩] (HAppend.hAppend [⟨3,3032875922073,0,17847263737541,[(2, -1543191308462),(1, -1543191308462)],[3,7,15,31,39,47,63,95,127,131,135,143,159,167,175,191,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2260306285161,0,15529554826805,[(1, 1947965362)],[5,7,15,31,39,47,63,95,127,135,143,159,167,175,191,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,3954167446687,0,20611138311383,[(5, -5081583484578),(3, -2763874573842)],[7,15,31,39,47,63,95,127,135,143,159,167,175,191,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,3953193464006,0,20607242380659,[(7, 3895930724)],[15,31,47,63,95,127,143,159,175,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,640791637377,0,4045233247514,[(15, 16562009133145)],[31,63,95,127,159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,3513791151527,0,21282256349733,[(7, 1761505180640)],[39,47,63,127,167,175,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,3512817168846,0,21277386436328,[(39, 4869913405),(15, 2201881475800)],[47,63,127,175,191,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨10,200415342217,0,1402975476554,[(47, 19874410959774),(31, 2642257770960)],[63,127,191,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨11,640723556342,0,4685412155576,[(31, 408486210)],[95,127,223,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,200347261182,0,1602778089456,[(95, 3082634066120),(63, 476567245)],[127,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨13,2832528660891,0,19277293489123,[(3, 601041783546)],[131,135,143,159,167,175,191,223,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,3753820185505,0,22962459587579,[(131, -3685166098456),(7, 801389044728)],[135,143,159,167,175,191,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,3752846202824,0,22957589674174,[(135, 4869913405),(15, 1001736305910)],[143,159,175,191,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,440444376195,0,3083178714400,[(143, 19874410959774),(31, 1202083567092)],[159,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,3313443890345,0,23193201330769,[(135, 2201881475800),(39, 1001736305910)],[167,175,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨18,3312469907664,0,23187357434683,[(167, 5843896086),(143, 2642257770960),(47, 1202083567092)],[175,191,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,68081035,0,544648280,[(175, 23186812786403),(159, 3082634066120),(63, 1402430828274)],[191,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨20,440376295160,0,3523010361280,[(159, 476567245),(95, 1402430828274)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,0,0,0,[(223, 3523010361280),(191, 544648280),(127, 1602778089456)],[255]⟩]))))))).toArray,[3,5,7,15,31,39,47,63,95,127,131,135,143,159,167,175,191,223]⟩
def initial : Sparse.Cells := [(21, 68, 82204281129792),(20, 14, -44684479185986),(19, 42, 81613432225470),(18, 22, -429697971967538),(17, 8, -159116536076350),(16, 11, -30835561313869),(15, 8, -175374421638073),(14, 5, -110655274668129),(13, 2, -37928716358530),(12, 12, -23303029268844),(11, 3, -18061452596634),(10, 9, -14493767975775),(9, 6, -123604328992035),(8, 3, -62475877704951),(7, 3, -18062678055264),(6, 3, -67748705454699),(5, 3, -67760393246871),(4, 1, -18020260688987),(3, 2, -39130799925622),(2, 1, -18022208654349),(1, 1, -18022208654349),(0, 1, -18023182637030)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,1,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,7,[2,6]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨63,1,[]⟩,⟨95,3,[2]⟩,⟨127,1,[]⟩,⟨131,0,[]⟩,⟨135,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨167,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10526

namespace NOTTKernel.R10526
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10526

namespace NOTTKernel.R10526
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10526

namespace NOTTKernel.R10526
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10526

namespace NOTTKernel.R10526
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10526

namespace NOTTKernel.R10526
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10526

namespace NOTTKernel.R10526
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,7,31,3],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10526
