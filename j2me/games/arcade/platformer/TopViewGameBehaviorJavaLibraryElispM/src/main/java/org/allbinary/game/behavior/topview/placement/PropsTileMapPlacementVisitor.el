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

(defclass PropsTileMapPlacementVisitor (TileMapPlacementVisitor)
  ((f_logUtil :initform nil)
   (f_randomFactory :initform nil)))

(defun PropsTileMapPlacementVisitor.jnew_0 ()
  (let ((this (make-instance 'PropsTileMapPlacementVisitor)))
    (PropsTileMapPlacementVisitor.jinit_0 this)
    this))

(defun PropsTileMapPlacementVisitor.jinit_0 (this)
  (JR.superInit "TileMapPlacementVisitor" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_randomFactory) (MyRandomFactory.jm_getInstance_0))
  this)

    
(unless (fboundp 'jm_visit_2) (cl-defgeneric jm_visit_2 (this p1 p2)))
(cl-defmethod jm_visit_2 ((this PropsTileMapPlacementVisitor) l_lastMap l_mapData)
  (if (or (and l_lastMap (with-no-warnings (cl-next-method-p)) (cl-find-class 'TiledMap) (not (JR.instanceOf l_lastMap 'TiledMap)))) (cl-call-next-method)
  (let (l_layerIndex l_tileLayer l_mapArray l_size l_size2 l_randomInt l_index2 l_index)
    (cl-block jreturn
        (setf l_layerIndex 0)
        (setf l_tileLayer (jm_getLayer_1 l_lastMap l_layerIndex))
        (setf l_mapArray (jm_getMapArray_0 l_tileLayer))
        (setf l_size (length l_mapData))
        (setf l_size2 (length (aref l_mapData 0)))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (progn
                (setf l_index2 0)
                (cl-block jbreak (while (< l_index2 l_size2)
                    (cl-block jcontinue
                (if (eq (aref (aref l_mapArray l_index) l_index2) 14)
                    (progn
                    nil)
                    (progn
                    (jm_visit2_4 this l_mapArray l_mapData l_index l_index2)))
                (if (= (JR.rem l_index 7) 0)
                    (progn
                    (if (eq (aref (aref l_mapArray l_index) l_index2) 19)
                        (progn
                        (setf l_randomInt (jm_getAbsoluteNextIntAllowZero_1 (JR.lexicalField this 'f_randomFactory) 3))
                        (if (= l_randomInt 0)
                            (progn
                            (setf (aref (aref l_mapData l_index) l_index2) 1))
                            (if (= l_randomInt 1)
                            (progn
                            (setf (aref (aref l_mapData l_index) l_index2) 81))
                            (if (= l_randomInt 2)
                            (progn
                            (setf (aref (aref l_mapData l_index) l_index2) 97))))))
                        (if (eq (aref (aref l_mapArray l_index) l_index2) 17)
                        (progn
                        (setf l_randomInt (jm_getAbsoluteNextIntAllowZero_1 (JR.lexicalField this 'f_randomFactory) 3))
                        (if (= l_randomInt 0)
                            (progn
                            (setf (aref (aref l_mapData l_index) l_index2) 17))
                            (if (= l_randomInt 1)
                            (progn
                            (setf (aref (aref l_mapData l_index) l_index2) 81))
                            (if (= l_randomInt 2)
                            (progn
                            (setf (aref (aref l_mapData l_index) l_index2) 97))))))))))
                (if (= (JR.rem l_index2 7) 0)
                    (progn
                    (if (eq (aref (aref l_mapArray l_index) l_index2) 34)
                        (progn
                        (setf l_randomInt (jm_getAbsoluteNextIntAllowZero_1 (JR.lexicalField this 'f_randomFactory) 4))
                        (if (= l_randomInt 0)
                            (progn
                            (setf (aref (aref l_mapData l_index) l_index2) 33))
                            (if (= l_randomInt 1)
                            (progn
                            (setf (aref (aref l_mapData l_index) l_index2) 65))
                            (if (= l_randomInt 2)
                            (progn
                            (setf (aref (aref l_mapData l_index) l_index2) 81))
                            (if (= l_randomInt 3)
                            (progn
                            (setf (aref (aref l_mapData l_index) l_index2) 97)))))))))))
                    (setf l_index2 (JR.i32 (+ l_index2 1)))))))
                (setf l_index (JR.i32 (+ l_index 1))))))))))

    
(unless (fboundp 'jm_visit2_4) (cl-defgeneric jm_visit2_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_visit2_4 ((this PropsTileMapPlacementVisitor) l_mapArray l_mapData l_index l_index2)
  (let (l_commonStrings l_countX l_countY l_index3 l_index6 l_index5 l_x l_y l_index4)
    (cl-block jreturn
        (setf l_commonStrings (CommonStrings.jm_getInstance_0))
        (setf l_countX 0)
        (setf l_countY 0)
        (setf l_index3 (JR.i32 (- l_index 1)))
        (progn
            (setf l_index4 (JR.i32 (- l_index2 1)))
            (cl-block jbreak (while (> l_index4 0)
                (cl-block jcontinue
            (setf l_index3 (JR.i32 (- l_index3 1)))
            (if (or (< l_index3 0) (< l_index4 0))
                (progn
                (cl-return-from jreturn)))
            (if (or (not (eq (aref (aref l_mapArray l_index3) l_index4) 14)) (not (eq (aref (aref l_mapData l_index3) l_index4) 0)))
                (progn
                (if (and (> l_countX 10) (> l_countY 10))
                    (progn
                    (progn
                        (setf l_index5 (JR.i32 (+ l_index3 1)))
                        (cl-block jbreak (while (< l_index5 (JR.i32 (- l_index 1)))
                            (cl-block jcontinue
                        (progn
                            (setf l_index6 (JR.i32 (+ l_index4 1)))
                            (cl-block jbreak (while (< l_index6 (JR.i32 (- l_index2 1)))
                                (cl-block jcontinue
                            (if (or (not (eq (aref (aref l_mapArray l_index5) l_index6) 14)) (not (eq (aref (aref l_mapData l_index5) l_index6) 0)))
                                (progn
                                (cl-return-from jreturn))))
                                (setf l_index6 (JR.i32 (+ l_index6 1)))))))
                            (setf l_index5 (JR.i32 (+ l_index5 1))))))
                    (setf l_x (JR.i32 (- l_index (JR.idiv l_countX 2))))
                    (setf l_y (JR.i32 (- l_index2 (JR.idiv l_countY 2))))
                    (if (and (and (and (>= l_x 0) (>= l_y 0)) (< l_x (length l_mapData))) (< l_y (length (aref l_mapData 0))))
                        (progn
                        nil))))
                (cl-return-from jreturn)))
            (setf l_countY (JR.i32 (+ l_countY 1)))
            (setf l_countX (JR.i32 (+ l_countX 1))))
                (setf l_index4 (JR.i32 (- l_index4 1)))))))))
(JR.inheritStatics "PropsTileMapPlacementVisitor" "TileMapPlacementVisitor")


(JR.classPackage "PropsTileMapPlacementVisitor" "org.allbinary.game.behavior.topview.placement")

