;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2022 AllBinary 
;;;;  
;;;; By agreeing to this license you and any business entity you represent are 
;;;; legally bound to the AllBinary Open License Version 1 legal agreement. 
;;;;  
;;;; You may obtain the AllBinary Open License Version 1 legal agreement from 
;;;; AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
;;;;  
;;;; Created By: Travis Berthelot 
;;;;   
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.behavior.topview.placement

(defclass AllAnimationsEverywhereTileMapPlacementVisitor (TileMapPlacementVisitor)
  ())

(defun AllAnimationsEverywhereTileMapPlacementVisitor.jnew_0 ()
  (let ((this (make-instance 'AllAnimationsEverywhereTileMapPlacementVisitor)))
    (AllAnimationsEverywhereTileMapPlacementVisitor.jinit_0 this)
    this))

(defun AllAnimationsEverywhereTileMapPlacementVisitor.jinit_0 (this)
  (JR.superInit "TileMapPlacementVisitor" 0 this)
  this)

    
(unless (fboundp 'jm_visit_2) (cl-defgeneric jm_visit_2 (this p1 p2)))
(cl-defmethod jm_visit_2 ((this AllAnimationsEverywhereTileMapPlacementVisitor) l_lastMap l_mapData)
  (if (or (and l_lastMap (with-no-warnings (cl-next-method-p)) (cl-find-class 'TiledMap) (not (JR.instanceOf l_lastMap 'TiledMap)))) (cl-call-next-method)
  (let (l_size l_size2 l_index2 l_index)
    (cl-block jreturn
        (setf l_size (length l_mapData))
        (setf l_size2 (JR.i32 (- (length (aref l_mapData 0)) 7)))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (progn
                (setf l_index2 0)
                (cl-block jbreak (while (< l_index2 l_size2)
                    (cl-block jcontinue
                (setf (aref (aref l_mapData l_index) l_index2) 1)
                (setf (aref (aref l_mapData l_index) (JR.i32 (+ l_index2 1))) 17)
                (setf (aref (aref l_mapData l_index) (JR.i32 (+ l_index2 2))) 33)
                (setf (aref (aref l_mapData l_index) (JR.i32 (+ l_index2 3))) 49)
                (setf (aref (aref l_mapData l_index) (JR.i32 (+ l_index2 4))) 65)
                (setf (aref (aref l_mapData l_index) (JR.i32 (+ l_index2 5))) 81)
                (setf (aref (aref l_mapData l_index) (JR.i32 (+ l_index2 6))) 97))
                    (setf l_index2 (JR.i32 (+ l_index2 7)))))))
                (setf l_index (JR.i32 (+ l_index 1))))))))))
(JR.inheritStatics "AllAnimationsEverywhereTileMapPlacementVisitor" "TileMapPlacementVisitor")


(JR.classPackage "AllAnimationsEverywhereTileMapPlacementVisitor" "org.allbinary.game.behavior.topview.placement")

