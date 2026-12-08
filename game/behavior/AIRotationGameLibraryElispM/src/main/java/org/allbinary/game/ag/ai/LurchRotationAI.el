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

(defclass LurchRotationAI (LurchAI)
  ((f_rotationAnimationInterface :initform nil)))

    
(defun LurchRotationAI.jnew_2 (l_ownerLayerInterface l_gameInput)
  (let ((this (make-instance 'LurchRotationAI)))
    (LurchRotationAI.jinit_2 this l_ownerLayerInterface l_gameInput)
    this))

(defun LurchRotationAI.jinit_2 (this l_ownerLayerInterface l_gameInput)
  (let (l_rotationAnimationInterfaceCompositeInterface)
    (cl-block jreturn
        (progn (JR.superInit "LurchAI" 2 this l_ownerLayerInterface l_gameInput)
     nil)
        (setf l_rotationAnimationInterfaceCompositeInterface (jm_getOwnerLayerInterface_0 this))
        (setf (JR.lexicalField this 'f_rotationAnimationInterface) (jm_getRotationAnimationInterface_0 l_rotationAnimationInterfaceCompositeInterface))
        (jm_update_0 this)))
  this)

    
(unless (fboundp 'jm_reverse_0) (cl-defgeneric jm_reverse_0 (this)))
(cl-defmethod jm_reverse_0 ((this LurchRotationAI))
  (let ()
    (cl-block jreturn
        (JR.superCall (quote LurchAI) (function jm_reverse_0) this)
        (jm_update_0 this))))

    
(unless (fboundp 'jm_update_0) (cl-defgeneric jm_update_0 (this)))
(cl-defmethod jm_update_0 ((this LurchRotationAI))
  (let (l_rotationAnimationInterface l_angleIncrementInfo l_rotationAnimationInterfaceCompositeInterface)
    (cl-block jreturn
        (if (eq (JR.lexicalField this 'f_currentRelativeAngle) 0)
            (progn
            (setf l_rotationAnimationInterface (JR.lexicalField this 'f_rotationAnimationInterface))
            (setf l_angleIncrementInfo (jm_getAngleIncrementInfo_0 (jm_getAngleInfoP_0 l_rotationAnimationInterface)))
            (setf l_rotationAnimationInterfaceCompositeInterface (jm_getOwnerLayerInterface_0 this))
            (jm_setFrame_1 l_rotationAnimationInterfaceCompositeInterface (jm_intValue_0 (slot-value l_angleIncrementInfo 'f_RIGHT_FRAME))))
            (if (eq (JR.lexicalField this 'f_currentRelativeAngle) 180)
            (progn
            (setf l_rotationAnimationInterface (JR.lexicalField this 'f_rotationAnimationInterface))
            (setf l_angleIncrementInfo (jm_getAngleIncrementInfo_0 (jm_getAngleInfoP_0 l_rotationAnimationInterface)))
            (setf l_rotationAnimationInterfaceCompositeInterface (jm_getOwnerLayerInterface_0 this))
            (jm_setFrame_1 l_rotationAnimationInterfaceCompositeInterface (jm_intValue_0 (slot-value l_angleIncrementInfo 'f_LEFT_FRAME)))))))))
(JR.inheritStatics "LurchRotationAI" "LurchAI")


(JR.classPackage "LurchRotationAI" "org.allbinary.game.ag.ai")

