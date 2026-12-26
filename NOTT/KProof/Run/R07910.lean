import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07910
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,15,15],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004884089233,[],[[281180871509600000,0,6,7],[18064776207600000,7,4,5],[18421016918380000,7,5,6],[15892076461920000,7,6,7],[97520216305750000000,25,7,20,173],[6105111540000000,1,0],[6105111540000000,1,1],[6105111540000000,1,2],[6105111540000000,1,3],[6105111540000000,1,4],[6105111540000000,1,5],[6105111540000000,1,6],[6105111540000000,1,7]]⟩
def wire : List Int := (([8,1,-16092950036706,22,0,0,0,1955288415344,0,0,1,1,1,1954677904190,0,1,0,610511154,2,1,1,1954677904190,0,1,0,610511154,3,2,1,1954067393036,0,2,2,1221022308,1,1221022308,5,2,1,1954067393036,0,1,1,1221022308,7,3,1,1953456881882] ++ [0,2,5,1831533462,3,1831533462,15,4,1,3254698319337,0,1,7,-5204965749820,31,5,1,998610174784,0,1,15,11280440722765,47,5,1,2760609361599,0,1,15,2470444788690,63,6,1,504521217046,0,2,47,13536528867318,31,2964533746428,79,5,1,3111984293368,0,1,15,713570129845]) ++ ([95,6,1,855896148815,0,2,79,13536528867318,31,856284155814,111,6,1,2617895335630,0,2,79,2964533746428,47,856284155814,127,7,1,361807191077,0,3,111,15792617011871,95,3458622704166,63,998998181783,143,5,1,2892891128260,0,1,15,4620844670481,159,6,1,636802983707,0,2,143,13536528867318] ++ ([31,4982651861558,175,6,1,2398802170522,0,2,143,2964533746428,47,4982651861558,191,7,1,142714025969,0,3,175,15792617011871,159,3458622704166,63,5344459052635,207,6,1,2750177102291,0,2,143,856284155814,79,2170843146462,223,7,1,494088957738,0,3,207,15792617011871,159,998998181783,95,2532650337539,239,7] ++ [1,2256088144553,0,3,207,3458622704166,175,998998181783,111,2532650337539,255,8,1,0,0,4,239,18048705156424,223,3952711661904,191,1141712207752,127,2894457528616])))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255],22,255,-16092950036706,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1955288415344,0,12937127496696,[],[0,1,2,3,5,7,15,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255]⟩] [⟨1,1954677904190,0,12936516985542,[(0, 610511154)],[1,3,5,7,15,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255]⟩]) (HAppend.hAppend [⟨2,1954677904190,0,12936516985542,[(0, 610511154)],[2,3,7,15,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255]⟩] (HAppend.hAppend [⟨3,1954067393036,0,12935295963234,[(2, 1221022308),(1, 1221022308)],[3,7,15,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,1954067393036,0,12935295963234,[(1, 1221022308)],[5,7,15,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,1953456881882,0,12933464429772,[(5, 1831533462),(3, 1831533462)],[7,15,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,3254698319337,0,18138430179592,[(7, -5204965749820)],[15,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,998610174784,0,6857989456827,[(15, 11280440722765)],[31,63,95,127,159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨8,2760609361599,0,17429984577717,[(15, 2470444788690)],[47,63,111,127,175,191,239,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,504521217046,0,3893455710399,[(47, 13536528867318),(31, 2964533746428)],[63,127,191,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨10,3111984293368,0,19889609100100,[(15, 713570129845)],[79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,855896148815,0,6353080232782,[(79, 13536528867318),(31, 856284155814)],[95,127,223,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,2617895335630,0,18687074540487,[(79, 2964533746428),(47, 856284155814)],[111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨13,361807191077,0,2894457528616,[(111, 15792617011871),(95, 3458622704166),(63, 998998181783)],[127,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,2892891128260,0,18136863779236,[(15, 4620844670481)],[143,159,175,191,207,223,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨15,636802983707,0,4600334911918,[(143, 13536528867318),(31, 4982651861558)],[159,191,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,2398802170522,0,16934329219623,[(143, 2964533746428),(47, 4982651861558)],[175,191,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨17,142714025969,0,1141712207752,[(175, 15792617011871),(159, 3458622704166),(63, 5344459052635)],[191,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨18,2750177102291,0,19745328673775,[(143, 856284155814),(79, 2170843146462)],[207,223,239,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,494088957738,0,3952711661904,[(207, 15792617011871),(159, 998998181783),(95, 2532650337539)],[223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨20,2256088144553,0,18048705156424,[(207, 3458622704166),(175, 998998181783),(111, 2532650337539)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,0,0,0,[(239, 18048705156424),(223, 3952711661904),(191, 1141712207752),(127, 2894457528616)],[255]⟩]))))))).toArray,[1,2,3,5,7,15,31,47,63,79,95,111,127,143,159,175,191,207,223,239]⟩
def initial : Sparse.Cells := [(21, 72, 91237731381828),(20, 18, -250140371640300),(19, 18, -59844459464280),(18, 6, -102680890009806),(17, 18, 3410311602636),(16, 6, -82650091116141),(15, 6, -24504117951246),(14, 3, -50020224147363),(13, 18, -70864307100756),(12, 6, -106751017855281),(11, 6, -48605044690386),(10, 3, -61742047769271),(9, 6, -37009671942009),(8, 3, -56471423792736),(7, 3, -30041435990511),(6, 3, -63882758158806),(5, 3, -48267860909346),(4, 1, -16091118503244),(3, 2, -32182237006488),(2, 1, -16092339525552),(1, 1, -16092339525552),(0, 1, -16092950036706)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,8,[]⟩,⟨2,7,[]⟩,⟨3,6,[]⟩,⟨5,6,[]⟩,⟨7,5,[]⟩,⟨15,4,[]⟩,⟨31,11,[8,9,10]⟩,⟨47,2,[]⟩,⟨63,4,[2,3]⟩,⟨79,0,[]⟩,⟨95,4,[2,3]⟩,⟨111,0,[]⟩,⟨127,2,[1]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07910

namespace NOTTKernel.R07910
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07910

namespace NOTTKernel.R07910
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07910

namespace NOTTKernel.R07910
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07910

namespace NOTTKernel.R07910
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07910

namespace NOTTKernel.R07910
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07910

namespace NOTTKernel.R07910
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,15,15],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07910
