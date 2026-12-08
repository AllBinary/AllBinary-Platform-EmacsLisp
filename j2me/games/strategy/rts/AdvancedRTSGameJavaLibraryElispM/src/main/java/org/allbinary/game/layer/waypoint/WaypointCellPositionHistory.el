;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2006 AllBinary 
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
;;;; package org.allbinary.game.layer.waypoint

(defclass WaypointCellPositionHistory (JObject)
  ((f_positionList :initform nil)
   (f_layerList :initform nil)))

(defvar WaypointCellPositionHistory.jcell_SINGLETON :jnone)
(defun WaypointCellPositionHistory.jstatic_SINGLETON ()
  (when (eq WaypointCellPositionHistory.jcell_SINGLETON :jnone) (setq WaypointCellPositionHistory.jcell_SINGLETON nil) (setq WaypointCellPositionHistory.jcell_SINGLETON (WaypointCellPositionHistory.jnew_0)))
  WaypointCellPositionHistory.jcell_SINGLETON)
(defun WaypointCellPositionHistory.jset_SINGLETON (value) (setq WaypointCellPositionHistory.jcell_SINGLETON value))
(gv-define-simple-setter WaypointCellPositionHistory.jstatic_SINGLETON WaypointCellPositionHistory.jset_SINGLETON)

(defun WaypointCellPositionHistory.jnew_0 ()
  (let ((this (make-instance 'WaypointCellPositionHistory)))
    (WaypointCellPositionHistory.jinit_0 this)
    this))

(defun WaypointCellPositionHistory.jinit_0 (this)
    (setf (slot-value this 'f_positionList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_layerList) (BasicArrayListD.jnew_0))
  this)

    
(defun WaypointCellPositionHistory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (WaypointCellPositionHistory.jstatic_SINGLETON)))))

    
(unless (fboundp 'jm_add_2) (cl-defgeneric jm_add_2 (this p1 p2)))
(cl-defmethod jm_add_2 ((this WaypointCellPositionHistory) l_cellPosition l_layerInterface)
  (let ()
    (cl-block jreturn
        (jm_add_1 (JR.lexicalField this 'f_positionList) l_cellPosition)
        (jm_add_1 (JR.lexicalField this 'f_layerList) l_layerInterface))))

    
(unless (fboundp 'jm_addList_2) (cl-defgeneric jm_addList_2 (this p1 p2)))
(cl-defmethod jm_addList_2 ((this WaypointCellPositionHistory) l_list l_layerInterface)
  (let (l_index)
    (cl-block jreturn
        (progn
            (setf l_index (JR.i32 (- (jm_size_0 l_list) 1)))
            (cl-block jbreak (while (>= l_index 0)
                (cl-block jcontinue
            (jm_add_2 this (jm_get_1 l_list l_index) l_layerInterface))
                (setf l_index (JR.i32 (- l_index 1)))))))))

    
(unless (fboundp 'jm_remove_1) (cl-defgeneric jm_remove_1 (this p1)))
(cl-defmethod jm_remove_1 ((this WaypointCellPositionHistory) l_cellPosition)
  (let (l_index)
    (cl-block jreturn
        (setf l_index (jm_indexOf_1 (JR.lexicalField this 'f_positionList) l_cellPosition))
        (if (>= l_index 0)
            (progn
            (jm_removeAt_1 (JR.lexicalField this 'f_positionList) l_index)
            (jm_removeAt_1 (JR.lexicalField this 'f_layerList) l_index))))))

    
(unless (fboundp 'jm_removeLayer_1) (cl-defgeneric jm_removeLayer_1 (this p1)))
(cl-defmethod jm_removeLayer_1 ((this WaypointCellPositionHistory) l_layerInterface)
  (let (l_index)
    (cl-block jreturn
        (setf l_index 0)
        (cl-block jbreak (while (/= l_index (JR.i32 (- 1)))
                (cl-block jcontinue
            (setf l_index (jm_indexOf_1 (JR.lexicalField this 'f_layerList) l_layerInterface))
            (if (>= l_index 0)
                (progn
                (jm_removeAt_1 (JR.lexicalField this 'f_positionList) l_index)
                (jm_removeAt_1 (JR.lexicalField this 'f_layerList) l_index)))))))))

    
(unless (fboundp 'jm_clear_0) (cl-defgeneric jm_clear_0 (this)))
(cl-defmethod jm_clear_0 ((this WaypointCellPositionHistory))
  (let ()
    (cl-block jreturn
        (jm_clear_0 (JR.lexicalField this 'f_positionList))
        (jm_clear_0 (JR.lexicalField this 'f_layerList)))))

    
(unless (fboundp 'jm_isCellPositionWithDrop_1) (cl-defgeneric jm_isCellPositionWithDrop_1 (this p1)))
(cl-defmethod jm_isCellPositionWithDrop_1 ((this WaypointCellPositionHistory) l_cellPosition)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_contains_1 (JR.lexicalField this 'f_positionList) l_cellPosition)))))

    
(unless (fboundp 'jm_anyCellPositionWithDrop_1) (cl-defgeneric jm_anyCellPositionWithDrop_1 (this p1)))
(cl-defmethod jm_anyCellPositionWithDrop_1 ((this WaypointCellPositionHistory) l_list)
  (let (l_index)
    (cl-block jreturn
        (progn
            (setf l_index (JR.i32 (- (jm_size_0 l_list) 1)))
            (cl-block jbreak (while (>= l_index 0)
                (cl-block jcontinue
            (if (jm_isCellPositionWithDrop_1 this (jm_get_1 l_list l_index))
                (progn
                (cl-return-from jreturn t))))
                (setf l_index (JR.i32 (- l_index 1))))))
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_getLayerInterface_1) (cl-defgeneric jm_getLayerInterface_1 (this p1)))
(cl-defmethod jm_getLayerInterface_1 ((this WaypointCellPositionHistory) l_cellPosition)
  (let (l_index)
    (cl-block jreturn
        (setf l_index (jm_indexOf_1 (JR.lexicalField this 'f_positionList) l_cellPosition))
        (if (>= l_index 0)
            (progn
            (cl-return-from jreturn (jm_get_1 (JR.lexicalField this 'f_layerList) l_index)))
            (progn
            (cl-return-from jreturn (AllBinaryLayer.jstatic_NULL_ALLBINARY_LAYER)))))))


(JR.classPackage "WaypointCellPositionHistory" "org.allbinary.game.layer.waypoint")

