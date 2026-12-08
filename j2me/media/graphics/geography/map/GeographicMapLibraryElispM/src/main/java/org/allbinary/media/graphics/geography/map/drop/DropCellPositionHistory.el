;;; -*- lexical-binding: t; -*-
;;;;
;;;; AllBinary Open License Version 1
;;;; Copyright (c) 2011 AllBinary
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
;;;; package org.allbinary.media.graphics.geography.map.drop

(defclass DropCellPositionHistory (JObject)
  ((f_cellPositionFactory :initform nil)
   (f_positionList :initform nil)
   (f_layerList :initform nil)))

(defvar DropCellPositionHistory.jcell_SINGLETON :jnone)
(defun DropCellPositionHistory.jstatic_SINGLETON ()
  (when (eq DropCellPositionHistory.jcell_SINGLETON :jnone) (setq DropCellPositionHistory.jcell_SINGLETON nil) (setq DropCellPositionHistory.jcell_SINGLETON (DropCellPositionHistory.jnew_0)))
  DropCellPositionHistory.jcell_SINGLETON)
(defun DropCellPositionHistory.jset_SINGLETON (value) (setq DropCellPositionHistory.jcell_SINGLETON value))
(gv-define-simple-setter DropCellPositionHistory.jstatic_SINGLETON DropCellPositionHistory.jset_SINGLETON)

(defun DropCellPositionHistory.jnew_0 ()
  (let ((this (make-instance 'DropCellPositionHistory)))
    (DropCellPositionHistory.jinit_0 this)
    this))

(defun DropCellPositionHistory.jinit_0 (this)
    (setf (slot-value this 'f_cellPositionFactory) (CellPositionFactory.jm_getInstance_0))
    (setf (slot-value this 'f_positionList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_layerList) (BasicArrayListD.jnew_0))
  this)

    
(defun DropCellPositionHistory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (DropCellPositionHistory.jstatic_SINGLETON)))))

    
(unless (fboundp 'jm_add_2) (cl-defgeneric jm_add_2 (this p1 p2)))
(cl-defmethod jm_add_2 ((this DropCellPositionHistory) l_cellPosition l_layerInterface)
  (let ()
    (cl-block jreturn
        (jm_add_1 (JR.lexicalField this 'f_positionList) l_cellPosition)
        (jm_add_1 (JR.lexicalField this 'f_layerList) l_layerInterface))))

    
(unless (fboundp 'jm_addAll_2) (cl-defgeneric jm_addAll_2 (this p1 p2)))
(cl-defmethod jm_addAll_2 ((this DropCellPositionHistory) l_list l_layerInterface)
  (let (l_index)
    (cl-block jreturn
        (progn
            (setf l_index (JR.i32 (- (jm_size_0 l_list) 1)))
            (cl-block jbreak (while (>= l_index 0)
                (cl-block jcontinue
            (jm_add_2 this (jm_get_1 l_list l_index) l_layerInterface))
                (setf l_index (JR.i32 (- l_index 1)))))))))

    
(unless (fboundp 'jm_remove_1) (cl-defgeneric jm_remove_1 (this p1)))
(cl-defmethod jm_remove_1 ((this DropCellPositionHistory) l_cellPosition)
  (let (l_index)
    (cl-block jreturn
        (setf l_index (jm_indexOf_1 (JR.lexicalField this 'f_positionList) l_cellPosition))
        (if (>= l_index 0)
            (progn
            (jm_removeAt_1 (JR.lexicalField this 'f_positionList) l_index)
            (jm_removeAt_1 (JR.lexicalField this 'f_layerList) l_index))))))

    
(unless (fboundp 'jm_removeAll_1) (cl-defgeneric jm_removeAll_1 (this p1)))
(cl-defmethod jm_removeAll_1 ((this DropCellPositionHistory) l_layerInterface)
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
(cl-defmethod jm_clear_0 ((this DropCellPositionHistory))
  (let ()
    (cl-block jreturn
        (jm_clear_0 (JR.lexicalField this 'f_positionList))
        (jm_clear_0 (JR.lexicalField this 'f_layerList)))))

    
(unless (fboundp 'jm_isCellPositionWithDrop_1) (cl-defgeneric jm_isCellPositionWithDrop_1 (this p1)))
(cl-defmethod jm_isCellPositionWithDrop_1 ((this DropCellPositionHistory) l_cellPosition)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_contains_1 (JR.lexicalField this 'f_positionList) l_cellPosition)))))

    
(unless (fboundp 'jm_anyCellPositionWithDrop_1) (cl-defgeneric jm_anyCellPositionWithDrop_1 (this p1)))
(cl-defmethod jm_anyCellPositionWithDrop_1 ((this DropCellPositionHistory) l_list)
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

    
(unless (fboundp 'jm_getCellPositionWithDrop_1) (cl-defgeneric jm_getCellPositionWithDrop_1 (this p1)))
(cl-defmethod jm_getCellPositionWithDrop_1 ((this DropCellPositionHistory) l_list)
  (let (l_cellPosition l_index)
    (cl-block jreturn
        (setf l_cellPosition nil)
        (progn
            (setf l_index (JR.i32 (- (jm_size_0 l_list) 1)))
            (cl-block jbreak (while (>= l_index 0)
                (cl-block jcontinue
            (setf l_cellPosition (jm_get_1 l_list l_index))
            (if (jm_isCellPositionWithDrop_1 this l_cellPosition)
                (progn
                (cl-return-from jreturn l_cellPosition))))
                (setf l_index (JR.i32 (- l_index 1))))))
        (cl-return-from jreturn (slot-value (JR.lexicalField this 'f_cellPositionFactory) 'f_NONE)))))

    
(unless (fboundp 'jm_getLayerInterface_1) (cl-defgeneric jm_getLayerInterface_1 (this p1)))
(cl-defmethod jm_getLayerInterface_1 ((this DropCellPositionHistory) l_cellPosition)
  (let (l_index)
    (cl-block jreturn
        (setf l_index (jm_indexOf_1 (JR.lexicalField this 'f_positionList) l_cellPosition))
        (if (>= l_index 0)
            (progn
            (cl-return-from jreturn (jm_get_1 (JR.lexicalField this 'f_layerList) l_index)))
            (progn
            (cl-return-from jreturn (AllBinaryLayer.jstatic_NULL_ALLBINARY_LAYER)))))))


(JR.classPackage "DropCellPositionHistory" "org.allbinary.media.graphics.geography.map.drop")

