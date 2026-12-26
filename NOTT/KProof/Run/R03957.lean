import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03957
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,2,23,47],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10031616221855,[],[[157887047817700000,3,3,4,3],[42105647609110000,7,4,5],[22476844470540000000,1,7],[1966832341589000000000,5,5,7],[39520277320000000,1,0],[39520277320000000,1,1],[39520277320000000,1,2],[39520277320000000,1,3],[39520277320000000,1,4],[39520277320000000,1,5],[39520277320000000,1,6]]⟩
def wire : List Int := (([8,2,-19086627661702,26,0,0,0,2275348641176,0,0,1,1,0,2418231567915,0,1,0,-142882926739,2,1,1,5284764826358,0,1,0,-3009416185182,3,2,1,5427647753097,0,2,2,-285765853478,1,-6018832370364,5,2,1,2414279540183,0,1,1,7904055464,7,3,1,5423695725365] ++ ([0,2,5,-9028248555546,3,11856083196,9,2,1,688574107536,0,1,1,3459314920758,11,3,1,3697990292718,0,2,9,-9028248555546,3,5188972381137,13,3,1,684622079804,0,2,9,11856083196,5,5188972381137,15,4,1,3694038264986,0,3,13,-12037664740728,11,15808110928,7,6918629841516,23,4] ++ [1,1741513543575,0,1,7,14728728727160,31,5,1,11856083196,0,2,23,8648287301895,15,18410910908950,34,2,1,5557712876359,0,1,2,-545896100002,35,3,1,5700595803098,0,2,34,-428648780217,3,-818844150003,39,4,1,5696643775366,0,2,35,15808110928,7,-1091792200004,43,4,1,3970938342719])) ++ ([0,2,35,6918629841516,11,-1091792200004,47,5,1,3966986314987,0,3,43,19760138660,39,8648287301895,15,-1364740250005,55,5,1,2014461593576,0,2,39,18410910908950,23,-1364740250005,63,6,1,284804133197,0,3,55,10377944762274,47,22093093090740,31,-1637688300006,87,5,1,1737561515843,0,1,23,19760138660] ++ ([95,6,1,7904055464,0,2,87,10377944762274,31,23712166392,119,6,1,2010509565844,0,2,87,-1637688300006,55,23712166392,127,7,1,280852105465,0,3,119,12107602222653,95,-1910636350007,63,27664194124,175,6,1,3686134209522,0,1,47,1685112632790,191,7,1,3952027732,0,2,175,25775275272530] ++ [63,1965964738255,255,8,1,0,0,2,191,31616221856,127,2246816843720])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,87,95,119,127,175,191,255],26,255,-19086627661702,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2275348641176,0,10061426905542,[],[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,87,95,119,127,175,191,255]⟩] [⟨1,2418231567915,0,10204309832281,[(0, -142882926739)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,175,191,255]⟩]) (HAppend.hAppend [⟨2,5284764826358,0,23462998918878,[(0, -3009416185182)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,87,95,119,127,175,191,255]⟩] (HAppend.hAppend [⟨3,5427647753097,0,23748764772356,[(2, -285765853478),(1, -6018832370364)],[3,7,11,15,23,31,35,39,43,47,55,63,87,95,119,127,175,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2414279540183,0,11922111209464,[(1, 7904055464)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,5423695725365,0,23736908689160,[(5, -9028248555546),(3, 11856083196)],[7,15,23,31,39,47,55,63,87,95,119,127,175,191,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,688574107536,0,6744994911523,[(1, 3459314920758)],[9,11,13,15,31,43,47,63,95,127,175,191,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,3697990292718,0,18786611679983,[(9, -9028248555546),(3, 5188972381137)],[11,15,31,43,47,63,95,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,684622079804,0,6733138828327,[(9, 11856083196),(5, 5188972381137)],[13,15,31,47,63,95,127,175,191,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,3694038264986,0,18770803569055,[(13, -12037664740728),(11, 15808110928),(7, 6918629841516)],[15,31,47,63,95,127,175,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,1741513543575,0,9008179962000,[(7, 14728728727160)],[23,31,55,63,87,95,119,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,11856083196,0,359892660105,[(23, 8648287301895),(15, 18410910908950)],[31,63,95,127,191,255]⟩])) (HAppend.hAppend (List.replicate 2 (default : Site)) (HAppend.hAppend [⟨12,5557712876359,0,30373595962046,[(2, -545896100002)],[34,35,39,43,47,55,63,119,127,175,191,255]⟩] [⟨13,5700595803098,0,30802244742263,[(34, -428648780217),(3, -818844150003)],[35,39,43,47,55,63,119,127,175,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨14,5696643775366,0,30786436631335,[(35, 15808110928),(7, -1091792200004)],[39,47,55,63,119,127,175,191,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨15,3970938342719,0,24110434189511,[(35, 6918629841516),(11, -1091792200004)],[43,47,63,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨16,3966986314987,0,24090674050851,[(43, 19760138660),(39, 8648287301895),(15, -1364740250005)],[47,63,127,175,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,2014461593576,0,12375525722385,[(39, 18410910908950),(23, -1364740250005)],[55,63,119,127,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨18,284804133197,0,1997580960111,[(55, 10377944762274),(47, 22093093090740),(31, -1637688300006)],[63,127,191,255]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨19,1737561515843,0,10714125255987,[(23, 19760138660)],[87,95,119,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨20,7904055464,0,336180493713,[(87, 10377944762274),(31, 23712166392)],[95,127,255]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend [⟨21,2010509565844,0,14354419066373,[(87, -1637688300006),(55, 23712166392)],[119,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,280852105465,0,2246816843720,[(119, 12107602222653),(95, -1910636350007),(63, 27664194124)],[127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) (HAppend.hAppend [⟨23,3686134209522,0,25806891494386,[(47, 1685112632790)],[175,191,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨24,3952027732,0,31616221856,[(175, 25775275272530),(63, 1965964738255)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨25,0,0,0,[(191, 31616221856),(127, 2246816843720)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,87,95,119,127,175,191]⟩
def initial : Sparse.Cells := [(25, 126, 382632278615794),(24, 60, 242544059825971),(23, 20, -364508568179445),(22, 66, -10098666207057),(21, 12, -113032026617263),(20, 14, -29624058151108),(19, 3, -31610828983838),(18, 40, 12908533024616),(17, 9, -76721542230935),(16, 20, -398210820835245),(15, 6, -116908568881862),(14, 6, -151422677534802),(13, 3, -72338429686276),(12, 1, -22641939946886),(11, 11, -29407897284404),(10, 3, -31670109399818),(9, 8, -170969937061871),(8, 2, -29790973736327),(7, 3, -62050652120122),(6, 1, -15770195667683),(5, 3, -75856295581298),(4, 1, -19221606532977),(3, 2, -47630152659167),(2, 1, -22096043846884),(1, 1, -19229510588441),(0, 1, -19086627661702)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,12,[]⟩,⟨7,0,[]⟩,⟨9,21,[]⟩,⟨11,6,[]⟩,⟨13,16,[]⟩,⟨15,5,[]⟩,⟨23,9,[2]⟩,⟨31,16,[1,2,3,13]⟩,⟨34,0,[]⟩]
def batchB011 : List Choice := [⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨87,2,[]⟩,⟨95,3,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB011)⟩
end NOTTKernel.R03957

namespace NOTTKernel.R03957
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03957

namespace NOTTKernel.R03957
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03957

namespace NOTTKernel.R03957
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03957

namespace NOTTKernel.R03957
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03957

namespace NOTTKernel.R03957
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB011 : batchB011.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03957

namespace NOTTKernel.R03957
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB011)
end NOTTKernel.R03957

namespace NOTTKernel.R03957
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,23,47],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03957
