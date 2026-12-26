import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07302
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,63,15],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003210636704,[],[[655795270706400000,0,4,5],[11836253906000000,7,0,1],[10747965117360000,7,6,7],[59181269530000000000,25,7,20,173],[4013295880000000,1,0],[4013295880000000,1,1],[4013295880000000,1,2],[4013295880000000,1,3],[4013295880000000,1,4],[4013295880000000,1,5],[4013295880000000,1,6],[4013295880000000,1,7]]⟩
def wire : List Int := (([8,1,-11469289417969,19,0,0,0,1481026118136,0,0,1,1,1,2809307115,0,1,0,1478216811021,2,1,1,2664250179148,0,1,0,-1183224061012,3,2,1,1186033368127,0,2,2,2956433622042,1,-2366448122024,5,2,1,2407977527,0,1,1,802659176,7,3,1,1185632038539] ++ [0,2,5,-3549672183036,3,1203988764,11,3,1,1185632038539,0,1,3,1203988764,15,4,1,1452371381943,0,2,11,-1066957373616,7,-1066957373616,21,3,1,2006647939,0,1,5,1203988764,23,4,1,1185230708951,0,2,21,-4732896244048,7,1605318352,31,5,1,1451970052355,0,2]) ++ ([23,-1333696717020,15,2006647940,47,5,1,1451970052355,0,1,15,6559959355004,63,6,1,1451568722767,0,2,47,2407977528,31,2407977528,127,7,1,109230208452,0,1,63,9396369600205,143,5,1,1343141173491,0,1,15,546151042260,159,6,1,1342739843903,0,2,143,2407977528,31,655381250712] ++ [175,6,1,1342739843903,0,2,143,6560360684592,47,655381250712,191,7,1,1342338514315,0,3,175,2809307116,159,2809307116,63,764611459164,255,8,1,0,0,2,191,10738708114520,127,873841667616]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,127,143,159,175,191,255],19,255,-11469289417969,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1481026118136,0,5686249743242,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,127,143,159,175,191,255]⟩] [⟨1,2809307115,0,4208032932221,[(0, 1478216811021)],[1,3,5,7,11,15,21,23,31,47,63,127,143,159,175,191,255]⟩]) (HAppend.hAppend [⟨2,2664250179148,0,11898165457487,[(0, -1183224061012)],[2,3,7,11,15,23,31,47,63,127,143,159,175,191,255]⟩] [⟨3,1186033368127,0,8941731835445,[(2, 2956433622042),(1, -2366448122024)],[3,7,11,15,23,31,47,63,127,143,159,175,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2407977527,0,4207230273045,[(1, 802659176)],[5,7,15,21,23,31,47,63,127,143,159,175,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,1185632038539,0,8940527846681,[(5, -3549672183036),(3, 1203988764)],[7,15,23,31,47,63,127,143,159,175,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,1185632038539,0,9207668519673,[(3, 1203988764)],[11,15,31,47,63,127,143,159,175,191,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,1452371381943,0,10274625893289,[(11, -1066957373616),(7, -1066957373616)],[15,31,47,63,127,143,159,175,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,2006647939,0,4206026284281,[(5, 1203988764)],[21,23,31,63,127,159,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,1185230708951,0,8938922528329,[(21, -4732896244048),(7, 1605318352)],[23,31,63,127,159,191,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,1451970052355,0,10272619245349,[(23, -1333696717020),(15, 2006647940)],[31,63,127,159,191,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨11,1451970052355,0,10272619245349,[(15, 6559959355004)],[47,63,127,175,191,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,1451568722767,0,10270211267821,[(47, 2407977528),(31, 2407977528)],[63,127,191,255]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨13,109230208452,0,873841667616,[(63, 9396369600205)],[127,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,1343141173491,0,10743925399164,[(15, 546151042260)],[143,159,175,191,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨15,1342739843903,0,10741517421636,[(143, 2407977528),(31, 655381250712)],[159,191,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,1342739843903,0,10741517421636,[(143, 6560360684592),(47, 655381250712)],[175,191,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨17,1342338514315,0,10738708114520,[(175, 2809307116),(159, 2809307116),(63, 764611459164)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨18,0,0,0,[(191, 10738708114520),(127, 873841667616)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,127,143,159,175,191]⟩
def initial : Sparse.Cells := [(18, 52, 37827337267401),(17, 38, -365272774247386),(16, 10, -54344966768468),(15, 14, -172946036691531),(14, 5, -60246359004354),(13, 14, -17204580183597),(12, 14, -148753754586467),(11, 5, -30177317440634),(10, 9, -118610148831225),(9, 4, -50308280987191),(8, 1, -9989065959008),(7, 5, -62977114215654),(6, 2, -22051192608383),(5, 3, -35591134739191),(4, 1, -9990269947772),(3, 2, -22053600585911),(2, 1, -12652513478981),(1, 1, -9991072606948),(0, 1, -11469289417969)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,36,[]⟩,⟨2,7,[]⟩,⟨3,8,[]⟩,⟨5,14,[]⟩,⟨7,6,[]⟩,⟨11,5,[]⟩,⟨15,4,[]⟩]
def batchB007 : List Choice := [⟨21,9,[5,6,7]⟩,⟨23,7,[4,5]⟩,⟨31,4,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨127,3,[1,2]⟩,⟨143,2,[]⟩,⟨159,1,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB007)⟩
end NOTTKernel.R07302

namespace NOTTKernel.R07302
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07302

namespace NOTTKernel.R07302
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07302

namespace NOTTKernel.R07302
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07302

namespace NOTTKernel.R07302
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07302

namespace NOTTKernel.R07302
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07302

namespace NOTTKernel.R07302
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB007)
end NOTTKernel.R07302

namespace NOTTKernel.R07302
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,63,15],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07302
