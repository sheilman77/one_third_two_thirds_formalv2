import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05544
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,5,23,63],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10011226926656,[],[[176151433652600000,4,1,2],[69096613330500000,3,3,4,3],[37737597650840000,7,4,5],[1450750598988000000000,5,5,7],[2323009166097000000,27,8688],[14033658320000000,1,0],[14033658320000000,1,1],[14033658320000000,1,2],[14033658320000000,1,3],[14033658320000000,1,4],[14033658320000000,1,5],[14033658320000000,1,6],[14033658320000000,1,7]]⟩
def wire : List Int := (([8,6,-18000681799586,24,0,0,0,2462474336449,-13938054996582,0,1,1,0,2653569064715,-13938054996582,1,0,-191094728266,2,1,1,571318390392,0,1,0,1891155946057,3,2,1,762413118658,0,2,2,-382189456532,1,3782311892114,5,2,1,6674160380310,-13938054996582,1,1,-8041182631190,7,3,1,4783004434253] ++ [0,2,5,5673467838171,3,-12061773946785,9,2,1,1896939715181,-13938054996582,1,1,1513258699068,11,3,1,5783769124,0,2,9,5673467838171,3,2269888048602,13,3,1,5917531030776,-13938054996582,2,9,-12061773946785,5,2269888048602,15,4,1,4026375084719,0,3,13,7564623784228,11,-16082365262380,7,3026517398136,23,4]) ++ ([1,760839447031,0,1,7,16088659948888,31,5,1,4210097497,0,2,23,3783146747670,15,20110824936110,37,3,1,7545015581586,-13938054996582,1,5,-2612565603828,39,4,1,5653859635529,0,2,37,7564623784228,7,-3483420805104,45,4,1,6788386232052,-13938054996582,2,37,3026517398136,13,-3483420805104,47,5,1,4897230285995] ++ ([0,3,45,9455779730285,39,3783146747670,15,-4354276006380,55,5,1,1631694648307,0,2,39,20110824936110,23,-4354276006380,63,6,1,875065298773,0,3,55,4539776097204,47,24132989923332,31,-5225131207656,87,5,1,759436081199,0,1,23,7016829160,95,6,1,2806731665,0,2,87,4539776097204,31,8420194992] ++ [119,6,1,1630291282475,0,2,87,-5225131207656,55,8420194992,127,7,1,873661932941,0,3,119,5296405446738,95,-6095986408932,63,9823560824,191,7,1,1403365832,0,1,63,6115633530587,255,8,1,0,0,2,191,11226926656,127,6989295463528])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,87,95,119,127,191,255],24,255,-18000681799586,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2462474336449,-13938054996582,8709043461444,[],[0,1,2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,87,95,119,127,191,255]⟩] [⟨1,2653569064715,-13938054996582,10982388864033,[(0, -191094728266)],[1,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,87,95,119,127,191,255]⟩]) (HAppend.hAppend [⟨2,571318390392,0,6817887515387,[(0, 1891155946057)],[2,3,7,11,15,23,31,39,47,55,63,87,95,119,127,191,255]⟩] (HAppend.hAppend [⟨3,762413118658,0,7200076971919,[(2, -382189456532),(1, 3782311892114)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,6674160380310,-13938054996582,26447003784316,[(1, -8041182631190)],[5,7,13,15,23,31,37,39,45,47,55,63,87,95,119,127,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,4783004434253,0,20773535946145,[(5, 5673467838171),(3, -12061773946785)],[7,15,23,31,39,47,55,63,87,95,119,127,191,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,1896939715181,-13938054996582,10603656761488,[(1, 1513258699068)],[9,11,13,15,31,45,47,63,95,127,191,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,5783769124,0,4930188923317,[(9, 5673467838171),(3, 2269888048602)],[11,15,31,47,63,95,127,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,5917531030776,-13938054996582,28577177969925,[(9, -12061773946785),(5, 2269888048602)],[13,15,31,45,47,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,4026375084719,0,21012554185697,[(13, 7564623784228),(11, -16082365262380),(7, 3026517398136)],[15,31,47,63,95,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,760839447031,0,4684875997257,[(7, 16088659948888)],[23,31,55,63,87,95,119,127,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨11,4210097497,0,901729249587,[(23, 3783146747670),(15, 20110824936110)],[31,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨12,7545015581586,-13938054996582,38342085274785,[(5, -2612565603828)],[37,39,45,47,55,63,119,127,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,5653859635529,0,30777461490557,[(37, 7564623784228),(7, -3483420805104)],[39,47,55,63,119,127,191,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨14,6788386232052,-13938054996582,39715630110860,[(37, 3026517398136),(13, -3483420805104)],[45,47,63,127,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,4897230285995,0,30259850380575,[(45, 9455779730285),(39, 3783146747670),(15, -4354276006380)],[47,63,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,1631694648307,0,10666636554447,[(39, 20110824936110),(23, -4354276006380)],[55,63,119,127,191,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,875065298773,0,6126860457243,[(55, 4539776097204),(47, 24132989923332),(31, -5225131207656)],[63,127,191,255]⟩] (List.replicate 23 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,759436081199,0,5433085151800,[(23, 7016829160)],[87,95,119,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨19,2806731665,0,893309054596,[(87, 4539776097204),(31, 8420194992)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨20,1630291282475,0,12285700910266,[(87, -5225131207656),(55, 8420194992)],[119,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨21,873661932941,0,6989295463528,[(119, 5296405446738),(95, -6095986408932),(63, 9823560824)],[127,255]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨22,1403365832,0,11226926656,[(63, 6115633530587)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨23,0,0,0,[(191, 11226926656),(127, 6989295463528)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,87,95,119,127,191]⟩
def initial : Sparse.Cells := [(23, 90, 100869994487898),(22, 33, 52253854927291),(21, 57, -350144190440137),(20, 10, -110166791226590),(19, 14, -58359769880991),(18, 3, -27297188826096),(17, 33, -149562051582080),(16, 7, -67253150142470),(15, 15, -373831208194383),(14, 3, -127303376850697),(13, 4, -107315382554194),(12, 1, -42783579759452),(11, 11, -44774531491419),(10, 3, -27318239313576),(9, 8, -189692331909733),(8, 2, -80579472879173),(7, 3, -37366453839208),(6, 1, -30616572825366),(5, 3, -75584219160240),(4, 1, -40171014155624),(3, 2, -30901179945799),(2, 1, -16109525853529),(1, 1, -32129831524434),(0, 1, -31938736796168)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,66,[]⟩]
def batchB001 : List Choice := [⟨3,39,[]⟩,⟨5,18,[]⟩,⟨7,16,[]⟩]
def batchB004 : List Choice := [⟨9,47,[]⟩,⟨11,13,[]⟩,⟨13,6,[]⟩,⟨15,5,[]⟩,⟨23,18,[]⟩]
def batchB009 : List Choice := [⟨31,4,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨87,4,[]⟩,⟨95,1,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB004 batchB009))⟩
end NOTTKernel.R05544

namespace NOTTKernel.R05544
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05544

namespace NOTTKernel.R05544
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05544

namespace NOTTKernel.R05544
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05544

namespace NOTTKernel.R05544
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05544

namespace NOTTKernel.R05544
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05544

namespace NOTTKernel.R05544
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05544

namespace NOTTKernel.R05544
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05544

namespace NOTTKernel.R05544
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB004 passB009))
end NOTTKernel.R05544

namespace NOTTKernel.R05544
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,5,23,63],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05544
