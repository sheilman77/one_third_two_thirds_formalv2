import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07919
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,31,2],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10032053858896,[],[[157848371352300000,4,5,6],[41349981343230000,7,6,7],[214325907607700000000,25,7,20,173],[40067323620000000,1,0],[40067323620000000,1,1],[40067323620000000,1,2],[40067323620000000,1,3],[40067323620000000,1,4],[40067323620000000,1,5],[40067323620000000,1,6],[40067323620000000,1,7]]⟩
def wire : List Int := (([8,1,-33552130471897,21,0,0,0,4318572011048,0,0,1,1,1,4314565278686,0,1,0,4006732362,2,1,1,5342319064972,0,1,0,-1023747053924,3,2,1,5338312332610,0,2,2,8013464724,1,-2047494107848,5,2,1,4310558546324,0,1,1,8013464724,7,3,1,5334305600248] ++ [0,2,5,-3071241161772,3,12020197086,15,4,1,5445212482231,0,1,7,-443627527932,31,5,1,5556119364214,0,1,15,-554534409915,47,5,1,3747808422002,0,1,15,8487020301145,63,6,1,3858715303985,0,2,47,-665441291898,31,10184424361374,95,6,1,1852930810422,0,1,31,22219131322752]) ++ ([127,7,1,155526750193,0,2,95,11881828421603,63,25922319876544,130,2,1,5186792314779,0,1,2,311053500386,131,3,1,5182785582417,0,2,130,12020197086,3,466580250579,135,4,1,5178778850055,0,2,131,16026929448,7,622107000772,143,5,1,5289685732038,0,2,135,-554534409915,15,777633750965] ++ ([159,6,1,5400592614021,0,2,143,-665441291898,31,933160501158,175,6,1,3592281671809,0,2,143,10184424361374,47,933160501158,191,7,1,3703188553792,0,3,175,-776348173881,159,11881828421603,63,1088687251351,223,7,1,1697404060229,0,2,159,25922319876544,95,1088687251351,255,8,1,0,0,3] ++ [223,13579232481832,191,29625508430336,127,1244214001544])))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,95,127,130,131,135,143,159,175,191,223,255],21,255,-33552130471897,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4318572011048,0,31287790843366,[],[0,1,2,3,5,7,15,31,47,63,95,127,130,131,135,143,159,175,191,223,255]⟩] [⟨1,4314565278686,0,31283784111004,[(0, 4006732362)],[1,3,5,7,15,31,47,63,95,127,131,135,143,159,175,191,223,255]⟩]) (HAppend.hAppend [⟨2,5342319064972,0,34367045469862,[(0, -1023747053924)],[2,3,7,15,31,47,63,95,127,130,131,135,143,159,175,191,223,255]⟩] [⟨3,5338312332610,0,34359032005138,[(2, 8013464724),(1, -2047494107848)],[3,7,15,31,47,63,95,127,131,135,143,159,175,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4310558546324,0,31275770646280,[(1, 8013464724)],[5,7,15,31,47,63,95,127,135,143,159,175,191,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5334305600248,0,34347011808052,[(5, -3071241161772),(3, 12020197086)],[7,15,31,47,63,95,127,135,143,159,175,191,223,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,5445212482231,0,34790639335984,[(7, -443627527932)],[15,31,47,63,95,127,143,159,175,191,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨7,5556119364214,0,35345173745899,[(15, -554534409915)],[31,63,95,127,159,191,223,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,3747808422002,0,26501092586190,[(15, 8487020301145)],[47,63,127,175,191,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨9,3858715303985,0,27166533878088,[(47, -665441291898),(31, 10184424361374)],[63,127,191,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨10,1852930810422,0,13126042423147,[(31, 22219131322752)],[95,127,223,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨11,155526750193,0,1244214001544,[(95, 11881828421603),(63, 25922319876544)],[127,255]⟩]) (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨12,5186792314779,0,38309623783097,[(2, 311053500386)],[130,131,135,143,159,175,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨13,5182785582417,0,38297603586011,[(130, 12020197086),(3, 466580250579)],[131,135,143,159,175,191,223,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,5178778850055,0,38281576656563,[(131, 16026929448),(7, 622107000772)],[135,143,159,175,191,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,5289685732038,0,38836111066478,[(135, -554534409915),(15, 777633750965)],[143,159,175,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,5400592614021,0,39501552358376,[(143, -665441291898),(31, 933160501158)],[159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨17,3592281671809,0,28849160256455,[(143, 10184424361374),(47, 933160501158)],[175,191,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,3703188553792,0,29625508430336,[(175, -776348173881),(159, 11881828421603),(63, 1088687251351)],[191,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨19,1697404060229,0,13579232481832,[(159, 25922319876544),(95, 1088687251351)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,0,0,0,[(223, 13579232481832),(191, 29625508430336),(127, 1244214001544)],[255]⟩]))))))).toArray,[1,2,3,5,7,15,31,47,63,95,127,130,131,135,143,159,175,191,223]⟩
def initial : Sparse.Cells := [(20, 54, 168951856398972),(19, 15, -159084250548819),(18, 30, -759898134744306),(17, 12, -305556811012596),(16, 12, -430330266025224),(15, 9, -317395497137184),(14, 6, -208319516395902),(13, 3, -103483125235671),(12, 1, -34264824025435),(11, 9, -15717424459359),(10, 3, -43087884796176),(9, 6, -163808944187256),(8, 3, -82620614631252),(7, 3, -109745278764432),(6, 3, -108081675534687),(5, 3, -106750792950891),(4, 1, -33540110274811),(3, 2, -70163481908480),(2, 1, -34575877525821),(1, 1, -33548123739535),(0, 1, -33552130471897)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,2,[]⟩,⟨127,3,[1,2]⟩,⟨130,0,[]⟩,⟨131,0,[]⟩,⟨135,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07919

namespace NOTTKernel.R07919
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07919

namespace NOTTKernel.R07919
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07919

namespace NOTTKernel.R07919
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07919

namespace NOTTKernel.R07919
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07919

namespace NOTTKernel.R07919
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07919

namespace NOTTKernel.R07919
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,31,2],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07919
