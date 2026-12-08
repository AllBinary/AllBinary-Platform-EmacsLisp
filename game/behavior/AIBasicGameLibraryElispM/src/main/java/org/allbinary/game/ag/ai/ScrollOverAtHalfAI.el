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
;;;; package org.allbinary.game.ag.ai

(defclass ScrollOverAtHalfAI (BasicAI)
  ())

    
(defun ScrollOverAtHalfAI.jnew_2 (l_ownerLayerInterface l_gameInput)
  (let ((this (make-instance 'ScrollOverAtHalfAI)))
    (ScrollOverAtHalfAI.jinit_2 this l_ownerLayerInterface l_gameInput)
    this))

(defun ScrollOverAtHalfAI.jinit_2 (this l_ownerLayerInterface l_gameInput)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "BasicAI" 2 this l_ownerLayerInterface l_gameInput) nil)))
  this)

    
(unless (fboundp 'jm_processAI_1) (cl-defgeneric jm_processAI_1 (this p1)))
(cl-defmethod jm_processAI_1 ((this ScrollOverAtHalfAI) l_allBinaryLayerManager)
  (if (or (and l_allBinaryLayerManager (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryLayerManager) (not (JR.instanceOf l_allBinaryLayerManager 'AllBinaryLayerManager)))) (cl-call-next-method)
  (let (l_ownerLayerInterface l_x l_y l_halfWidth l_halfHeight l_displayInfo)
    (cl-block jreturn
        (setf l_ownerLayerInterface (jm_getOwnerLayerInterface_0 this))
        (setf l_x (jm_getXP_0 l_ownerLayerInterface))
        (setf l_y (jm_getYP_0 l_ownerLayerInterface))
        (setf l_halfWidth (jm_getHalfWidth_0 l_ownerLayerInterface))
        (setf l_halfHeight (jm_getHalfHeight_0 l_ownerLayerInterface))
        (setf l_displayInfo (DisplayInfoSingleton.jm_getInstance_0))
        (if (> l_x (JR.i32 (- (jm_getLastWidth_0 l_displayInfo) l_halfWidth)))
            (progn
            (jm_setPosition_3 l_ownerLayerInterface (JR.i32 (+ l_halfWidth 1)) l_y (jm_getZP_0 l_ownerLayerInterface))))
        (if (> l_y (JR.i32 (- (jm_getLastHeight_0 l_displayInfo) l_halfHeight)))
            (progn
            (jm_setPosition_3 l_ownerLayerInterface l_x (JR.i32 (+ l_halfHeight 1)) (jm_getZP_0 l_ownerLayerInterface))))
        (if (< l_x (JR.i32 (- l_halfWidth)))
            (progn
            (jm_setPosition_3 l_ownerLayerInterface (JR.i32 (- (jm_getLastWidth_0 l_displayInfo) l_halfWidth)) l_y (jm_getZP_0 l_ownerLayerInterface))))
        (if (< l_y (JR.i32 (- l_halfHeight)))
            (progn
            (jm_setPosition_3 l_ownerLayerInterface l_x (JR.i32 (- (jm_getLastHeight_0 l_displayInfo) l_halfHeight)) (jm_getZP_0 l_ownerLayerInterface))))))))
(JR.inheritStatics "ScrollOverAtHalfAI" "BasicAI")


(JR.classPackage "ScrollOverAtHalfAI" "org.allbinary.game.ag.ai")

