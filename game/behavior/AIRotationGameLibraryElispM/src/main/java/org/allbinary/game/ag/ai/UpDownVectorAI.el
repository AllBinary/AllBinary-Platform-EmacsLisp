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

(defclass UpDownVectorAI (BasicAI)
  ((f_velocityInterface :initform nil)
   (f_index :initform 0)))

    
(defun UpDownVectorAI.jnew_2 (l_ownerLayerInterface l_gameInput)
  (let ((this (make-instance 'UpDownVectorAI)))
    (UpDownVectorAI.jinit_2 this l_ownerLayerInterface l_gameInput)
    this))

(defun UpDownVectorAI.jinit_2 (this l_ownerLayerInterface l_gameInput)
  (let (l_velocityInterfaceCompositeInterface)
    (cl-block jreturn
        (progn (JR.superInit "BasicAI" 2 this l_ownerLayerInterface l_gameInput)
    
    (setf (slot-value this 'f_index) 0) nil)
        (setf l_velocityInterfaceCompositeInterface (jm_getOwnerLayerInterface_0 this))
        (setf (JR.lexicalField this 'f_velocityInterface) (jm_getVelocityProperties_0 l_velocityInterfaceCompositeInterface))
        (jm_setint_1 (jm_getVelocityYBasicDecimalP_0 (JR.lexicalField this 'f_velocityInterface)) 0)))
  this)

    
(unless (fboundp 'jm_processAI_1) (cl-defgeneric jm_processAI_1 (this p1)))
(cl-defmethod jm_processAI_1 ((this UpDownVectorAI) l_allBinaryLayerManager)
  (if (or (and l_allBinaryLayerManager (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryLayerManager) (not (JR.instanceOf l_allBinaryLayerManager 'AllBinaryLayerManager)))) (cl-call-next-method)
  (let (l_y l_basicDecimal)
    (cl-block jreturn
        (setf l_y (JR.i32 (* (jm_getHeight_0 (jm_getOwnerLayerInterface_0 this)) 270)))
        (if (< (JR.lexicalField this 'f_index) 5)
            (progn
            (setf l_basicDecimal (jm_getVelocityYBasicDecimalP_0 (JR.lexicalField this 'f_velocityInterface)))
            (jm_setint_1 l_basicDecimal 0)
            (jm_addint_1 l_basicDecimal l_y)
            (setf (JR.lexicalField this 'f_index) (JR.i32 (+ (JR.lexicalField this 'f_index) 1))))
            (if (< (JR.lexicalField this 'f_index) 10)
            (progn
            (setf l_basicDecimal (jm_getVelocityYBasicDecimalP_0 (JR.lexicalField this 'f_velocityInterface)))
            (jm_setint_1 l_basicDecimal 0)
            (jm_subtractint_1 l_basicDecimal l_y)
            (setf (JR.lexicalField this 'f_index) (JR.i32 (+ (JR.lexicalField this 'f_index) 1))))
            (progn
            (setf (JR.lexicalField this 'f_index) 0)
            (jm_processAI_1 this l_allBinaryLayerManager))))))))
(JR.inheritStatics "UpDownVectorAI" "BasicAI")


(JR.classPackage "UpDownVectorAI" "org.allbinary.game.ag.ai")

