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
;;;; package org.allbinary.game.input

(defclass SelectAdvancedRTSLayerVisitor (Visitor)
  ((f_selectedRTSLayersPlayerGameInput :initform nil)))

    
(defun SelectAdvancedRTSLayerVisitor.jnew_1 (l_selectedRTSLayersPlayerGameInput)
  (let ((this (make-instance 'SelectAdvancedRTSLayerVisitor)))
    (SelectAdvancedRTSLayerVisitor.jinit_1 this l_selectedRTSLayersPlayerGameInput)
    this))

(defun SelectAdvancedRTSLayerVisitor.jinit_1 (this l_selectedRTSLayersPlayerGameInput)
  (JR.superInit "Visitor" 0 this)
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_selectedRTSLayersPlayerGameInput) l_selectedRTSLayersPlayerGameInput)))
  this)

    
(unless (fboundp 'jm_visit_1) (cl-defgeneric jm_visit_1 (this p1)))
(cl-defmethod jm_visit_1 ((this SelectAdvancedRTSLayerVisitor) l_anyType)
  (let (l_selectedLayer l_rtsGameLayer l_assignWaypointsUtil l_list l_currentRTSLayer l_unitLayer l_index)
    (cl-block jreturn
        (setf l_selectedLayer l_anyType)
        (if (and (not (eq l_selectedLayer (CollidableDestroyableDamageableLayer.jm_getNullInstance_0))) (= (jm_getType_0 l_selectedLayer) (BuildingLayer.jm_getStaticType_0)))
            (progn
            (setf l_rtsGameLayer l_selectedLayer)
            (setf l_assignWaypointsUtil (AssignWaypointsUtil.jm_getInstance_0))
            (setf l_list (jm_getSelectedBasicArrayList_0 (JR.lexicalField this 'f_selectedRTSLayersPlayerGameInput)))
            (setf l_currentRTSLayer nil)
            (setf l_unitLayer nil)
            (progn
                (setf l_index (JR.i32 (- (jm_size_0 l_list) 1)))
                (cl-block jbreak (while (>= l_index 0)
                    (cl-block jcontinue
                (setf l_currentRTSLayer (jm_get_1 l_list l_index))
                (if (= (jm_getType_0 l_currentRTSLayer) (UnitLayer.jm_getStaticType_0))
                    (progn
                    (setf l_unitLayer l_currentRTSLayer)
                    (jm_setParentLayer_1 l_unitLayer l_rtsGameLayer)
                    (jm_set_2 l_assignWaypointsUtil l_unitLayer l_rtsGameLayer))))
                    (setf l_index (JR.i32 (- l_index 1))))))))
        (cl-return-from jreturn (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))))
(JR.inheritStatics "SelectAdvancedRTSLayerVisitor" "Visitor")


(JR.classPackage "SelectAdvancedRTSLayerVisitor" "org.allbinary.game.input")

