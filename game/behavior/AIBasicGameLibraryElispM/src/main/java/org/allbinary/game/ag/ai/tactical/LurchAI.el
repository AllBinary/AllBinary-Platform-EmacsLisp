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
;;;; package org.allbinary.game.ag.ai.tactical

(defclass LurchAI (BasicAI)
  ((f_currentRelativeAngle :initform 0)
   (f_currentSpeed :initform 0)))

    
(defun LurchAI.jnew_2 (l_ownerLayerInterface l_gameInput)
  (let ((this (make-instance 'LurchAI)))
    (LurchAI.jinit_2 this l_ownerLayerInterface l_gameInput)
    this))

(defun LurchAI.jinit_2 (this l_ownerLayerInterface l_gameInput)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "BasicAI" 2 this l_ownerLayerInterface l_gameInput)
    (setf (slot-value this 'f_currentRelativeAngle) 0)
     nil)))
  this)

    
(unless (fboundp 'jm_processAI_1) (cl-defgeneric jm_processAI_1 (this p1)))
(cl-defmethod jm_processAI_1 ((this LurchAI) l_allBinaryLayerManager)
  (if (or (and l_allBinaryLayerManager (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryLayerManager) (not (JR.instanceOf l_allBinaryLayerManager 'AllBinaryLayerManager)))) (cl-call-next-method)
  (let (l_ownerLayerInterface l_x)
    (cl-block jreturn
        (if (= (JR.lexicalField this 'f_currentSpeed) (JR.i32 (- 1)))
            (progn
            (setf (JR.lexicalField this 'f_currentSpeed) 5))
            (progn
            (setf (JR.lexicalField this 'f_currentSpeed) (JR.i32 (- 1)))))
        (setf l_ownerLayerInterface (jm_getOwnerLayerInterface_0 this))
        (setf l_x (jm_getXP_0 l_ownerLayerInterface))
        (if (<= (JR.i32 (- (jm_getXP_0 l_ownerLayerInterface) (JR.lexicalField this 'f_currentSpeed))) 0)
            (progn
            (jm_reverse_0 this)
            (jm_drop_0 this)))
        (if (> (JR.i32 (+ (jm_getX2_0 l_ownerLayerInterface) (JR.lexicalField this 'f_currentSpeed))) (jm_getLastWidth_0 (DisplayInfoSingleton.jm_getInstance_0)))
            (progn
            (jm_reverse_0 this)
            (jm_accelerate_0 this)
            (jm_drop_0 this)))
        (if (= (JR.lexicalField this 'f_currentRelativeAngle) 0)
            (progn
            (setf l_x (JR.i32 (+ l_x (JR.lexicalField this 'f_currentSpeed)))))
            (if (= (JR.lexicalField this 'f_currentRelativeAngle) 180)
            (progn
            (setf l_x (JR.i32 (- l_x (JR.lexicalField this 'f_currentSpeed)))))))
        (jm_setPosition_3 l_ownerLayerInterface l_x (jm_getYP_0 l_ownerLayerInterface) (jm_getZP_0 l_ownerLayerInterface))
        (if (= (JR.lexicalField this 'f_currentRelativeAngle) 0)
            (progn
            (JR.superCall (quote BasicAI) (function jm_processKeyAI_1) this (Canvas.jstatic_KEY_NUM0)))
            (if (= (JR.lexicalField this 'f_currentRelativeAngle) 180)
            (progn
            (JR.superCall (quote BasicAI) (function jm_processKeyAI_1) this (Canvas.jstatic_KEY_POUND)))))))))

    
(unless (fboundp 'jm_reverse_0) (cl-defgeneric jm_reverse_0 (this)))
(cl-defmethod jm_reverse_0 ((this LurchAI))
  (let ()
    (cl-block jreturn
        (if (= (JR.lexicalField this 'f_currentRelativeAngle) 180)
            (progn
            (setf (JR.lexicalField this 'f_currentRelativeAngle) 0))
            (if (= (JR.lexicalField this 'f_currentRelativeAngle) 0)
            (progn
            (setf (JR.lexicalField this 'f_currentRelativeAngle) 180)))))))

    
(unless (fboundp 'jm_accelerate_0) (cl-defgeneric jm_accelerate_0 (this)))
(cl-defmethod jm_accelerate_0 ((this LurchAI))
  (let ()
    (cl-block jreturn
        (if (< (JR.lexicalField this 'f_currentSpeed) 20)
            (progn
            (setf (JR.lexicalField this 'f_currentSpeed) (JR.i32 (+ (JR.lexicalField this 'f_currentSpeed) 1))))))))

    
(unless (fboundp 'jm_drop_0) (cl-defgeneric jm_drop_0 (this)))
(cl-defmethod jm_drop_0 ((this LurchAI))
  (let (l_ownerLayerInterface l_y)
    (cl-block jreturn
        (setf l_ownerLayerInterface (jm_getOwnerLayerInterface_0 this))
        (setf l_y (jm_getYP_0 l_ownerLayerInterface))
        (if (> (JR.i32 (+ (jm_getY2_0 l_ownerLayerInterface) (jm_getHeight_0 l_ownerLayerInterface))) (jm_getLastHeight_0 (DisplayInfoSingleton.jm_getInstance_0)))
            (progn
            (setf l_y 0))
            (progn
            (setf l_y (JR.i32 (+ l_y (JR.i32 (+ (jm_getHeight_0 l_ownerLayerInterface) 1)))))))
        (jm_setPosition_3 l_ownerLayerInterface (jm_getXP_0 l_ownerLayerInterface) l_y (jm_getZP_0 l_ownerLayerInterface)))))
(JR.inheritStatics "LurchAI" "BasicAI")


(JR.classPackage "LurchAI" "org.allbinary.game.ag.ai.tactical")

