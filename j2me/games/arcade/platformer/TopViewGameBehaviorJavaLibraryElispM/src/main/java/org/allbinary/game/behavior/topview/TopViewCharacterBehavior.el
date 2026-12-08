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
;;;; package org.allbinary.game.behavior.topview

(defclass TopViewCharacterBehavior (JObject)
  ())

(defun TopViewCharacterBehavior.jnew_0 ()
  (let ((this (make-instance 'TopViewCharacterBehavior)))
    (TopViewCharacterBehavior.jinit_0 this)
    this))

(defun TopViewCharacterBehavior.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_terrainEvent_6) (cl-defgeneric jm_terrainEvent_6 (this p1 p2 p3 p4 p5 p6)))
(cl-defmethod jm_terrainEvent_6 ((this TopViewCharacterBehavior) l_layer l_direction l_x l_y l_geographicMapInterfaceArray l_geographicMapCellPosition)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_terrainMove_4) (cl-defgeneric jm_terrainMove_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_terrainMove_4 ((this TopViewCharacterBehavior) l_layer l_geographicMapInterfaceArray l_x l_y)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_hasSolidBlock_2) (cl-defgeneric jm_hasSolidBlock_2 (this p1 p2)))
(cl-defmethod jm_hasSolidBlock_2 ((this TopViewCharacterBehavior) l_geographicMapInterfaceArray l_geographicMapCellTypeArray)
  (let (l_size l_basicTopViewGeographicMapCellTypeFactory l_index)
    (cl-block jreturn
        (setf l_size (length l_geographicMapInterfaceArray))
        (setf l_basicTopViewGeographicMapCellTypeFactory nil)
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_basicTopViewGeographicMapCellTypeFactory (jm_getGeographicMapCellTypeFactory_0 (aref l_geographicMapInterfaceArray l_index)))
            (if (jm_isType_1 (slot-value l_basicTopViewGeographicMapCellTypeFactory 'f_BLOCK_CELL_TYPE) (aref l_geographicMapCellTypeArray l_index))
                (progn
                (cl-return-from jreturn t))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn nil))))


(JR.classPackage "TopViewCharacterBehavior" "org.allbinary.game.behavior.topview")

