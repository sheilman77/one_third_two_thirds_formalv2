import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06558
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,31,23,63,87],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10018724128543,[],[[50000000000000000,7,5,6],[1527520731707000000000,5,6,8],[3472479268293000000,27,9418],[20804587270000000,1,0],[20804587270000000,1,1],[20804587270000000,1,2],[20804587270000000,1,3],[20804587270000000,1,4],[20804587270000000,1,5],[20804587270000000,1,6],[20804587270000000,1,7],[20804587270000000,1,8]]⟩
def wire : List Int := (([9,6,-31157145216336,22,0,0,0,3491203396836,-20834875609758,0,1,1,0,3489122938109,-20834875609758,1,0,2080458727,2,1,1,3489122938109,0,1,0,2080458727,3,2,1,3487042479382,0,2,2,4160917454,1,4160917454,5,2,1,3487042479382,-20834875609758,1,1,4160917454,7,3,1,3484962020655] ++ [0,2,5,6241376181,3,6241376181,9,2,1,3487042479382,-20834875609758,1,1,4160917454,11,3,1,3484962020655,0,2,9,6241376181,3,6241376181,13,3,1,3484962020655,-20834875609758,2,9,6241376181,5,6241376181,15,4,1,3482881561928,0,3,13,8321834908,11,8321834908,7,8321834908,23,4]) ++ ([1,6253152293635,0,1,7,-11072761091920,31,5,1,6251071834908,0,2,23,10402293635,15,-13840951364900,63,6,1,6241376181,0,1,31,37468982752362,87,5,1,8196030371494,0,1,23,-9714390389295,95,6,1,8193949912767,0,2,87,12482752362,31,-11657268467154,127,7,1,1949119454040,0,2] ++ ([95,43713813211089,63,-13600146545013,191,7,1,4160917454,0,1,63,14563211089,255,8,1,1947038995313,0,2,191,-15543024622872,127,16643669816,343,6,1,6248991376181,0,1,87,11682233971878,351,7,1,6246910917454,0,2,343,14563211089,95,13629272967191,383,8,1,2080458727,0,2,351,49958643669816] ++ [127,15576311962504,511,9,1,0,0,2,383,18724128543,255,17523350957817])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,63,87,95,127,191,255,343,351,383,511],22,511,-31157145216336,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3491203396836,-20834875609758,25643725520766,[],[0,1,2,3,5,7,9,11,13,15,23,31,63,87,95,127,191,255,343,351,383,511]⟩] [⟨1,3489122938109,-20834875609758,25641645062039,[(0, 2080458727)],[1,3,5,7,9,11,13,15,23,31,63,87,95,127,191,255,343,351,383,511]⟩]) (HAppend.hAppend [⟨2,3489122938109,0,25641645062039,[(0, 2080458727)],[2,3,7,11,15,23,31,63,87,95,127,191,255,343,351,383,511]⟩] (HAppend.hAppend [⟨3,3487042479382,0,25637484144585,[(2, 4160917454),(1, 4160917454)],[3,7,11,15,23,31,63,87,95,127,191,255,343,351,383,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3487042479382,-20834875609758,25637484144585,[(1, 4160917454)],[5,7,13,15,23,31,63,87,95,127,191,255,343,351,383,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,3484962020655,0,25631242768404,[(5, 6241376181),(3, 6241376181)],[7,15,23,31,63,87,95,127,191,255,343,351,383,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,3487042479382,-20834875609758,25637484144585,[(1, 4160917454)],[9,11,13,15,31,63,95,127,191,255,351,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,3484962020655,0,25631242768404,[(9, 6241376181),(3, 6241376181)],[11,15,31,63,95,127,191,255,351,383,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,3484962020655,-20834875609758,25631242768404,[(9, 6241376181),(5, 6241376181)],[13,15,31,63,95,127,191,255,351,383,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,3482881561928,0,25622920933496,[(13, 8321834908),(11, 8321834908),(7, 8321834908)],[15,31,63,95,127,191,255,351,383,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,6253152293635,0,39474274592031,[(7, -11072761091920)],[23,31,63,87,95,127,191,255,343,351,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,6251071834908,0,39463872298396,[(23, 10402293635),(15, -13840951364900)],[31,63,95,127,191,255,351,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,6241376181,0,1994889546034,[(31, 37468982752362)],[63,127,191,255,383,511]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨13,8196030371494,0,59321332054498,[(23, -9714390389295)],[87,95,127,255,343,351,383,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,8193949912767,0,59308849302136,[(87, 12482752362),(31, -11657268467154)],[95,127,255,351,383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨15,1949119454040,0,15595036091047,[(95, 43713813211089),(63, -13600146545013)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨16,4160917454,0,1980326334945,[(63, 14563211089)],[191,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨17,1947038995313,0,17523350957817,[(191, -15543024622872),(127, 16643669816)],[255,511]⟩]) (HAppend.hAppend (List.replicate 87 (default : Site)) (HAppend.hAppend [⟨18,6248991376181,0,49991931009448,[(87, 11682233971878)],[343,351,383,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,6246910917454,0,49977367798359,[(343, 14563211089),(95, 13629272967191)],[351,383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨20,2080458727,0,18724128543,[(351, 49958643669816),(127, 15576311962504)],[383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨21,0,0,0,[(383, 18724128543),(255, 17523350957817)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,63,87,95,127,191,255,343,351,383]⟩
def initial : Sparse.Cells := [(21, 78, 160699314965082),(20, 42, 156066003289700),(19, 17, -700322575201672),(18, 3, -120748739919933),(17, 36, -626993736204836),(16, 11, -74120394140544),(15, 25, -382316162958100),(14, 14, -770427346455680),(13, 3, -155795441835567),(12, 11, -74280589462523),(11, 11, -486439399738505),(10, 3, -126652270667682),(9, 8, -249090725032528),(8, 2, -103959076147464),(7, 3, -93433987391922),(6, 1, -51985779449913),(5, 3, -93433987391922),(4, 1, -51985779449913),(3, 2, -62301807680310),(2, 1, -31155064757609),(1, 1, -51989940367367),(0, 1, -51992020826094)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,11,[]⟩,⟨3,10,[]⟩,⟨5,44,[]⟩,⟨7,8,[]⟩]
def batchB004 : List Choice := [⟨9,44,[]⟩,⟨11,7,[]⟩,⟨13,19,[]⟩,⟨15,6,[]⟩,⟨23,6,[]⟩,⟨31,5,[]⟩]
def batchB010 : List Choice := [⟨63,4,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,1,[]⟩,⟨255,0,[]⟩,⟨343,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB004 batchB010))⟩
end NOTTKernel.R06558

namespace NOTTKernel.R06558
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06558

namespace NOTTKernel.R06558
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06558

namespace NOTTKernel.R06558
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06558

namespace NOTTKernel.R06558
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06558

namespace NOTTKernel.R06558
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06558

namespace NOTTKernel.R06558
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB010 : batchB010.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06558

namespace NOTTKernel.R06558
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB004 passB010))
end NOTTKernel.R06558

namespace NOTTKernel.R06558
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,31,23,63,87],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06558
