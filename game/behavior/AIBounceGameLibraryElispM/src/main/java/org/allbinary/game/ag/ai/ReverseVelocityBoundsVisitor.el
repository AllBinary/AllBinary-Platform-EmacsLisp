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

(defclass ReverseVelocityBoundsVisitor (JObject)
  ((f_logUtil :initform nil)
   (f_velocityInterface :initform nil)
   (f_layerInterface :initform nil)))

(JR.registerInterfaces (quote ReverseVelocityBoundsVisitor) (quote (BoundsVisitorInterface )))

    
(defun ReverseVelocityBoundsVisitor.jnew_1 (l_layerInterface)
  (let ((this (make-instance 'ReverseVelocityBoundsVisitor)))
    (ReverseVelocityBoundsVisitor.jinit_1 this l_layerInterface)
    this))

(defun ReverseVelocityBoundsVisitor.jinit_1 (this l_layerInterface)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    
  (let (l_velocityInterfaceCompositeInterface)
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_layerInterface) l_layerInterface)
        (setf l_velocityInterfaceCompositeInterface l_layerInterface)
        (setf (JR.lexicalField this 'f_velocityInterface) (jm_getVelocityProperties_0 l_velocityInterfaceCompositeInterface))))
  this)

    
(unless (fboundp 'jm_getX_0) (cl-defgeneric jm_getX_0 (this)))
(cl-defmethod jm_getX_0 ((this ReverseVelocityBoundsVisitor))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getXP_0 (JR.lexicalField this 'f_layerInterface))))))

    
(unless (fboundp 'jm_getY_0) (cl-defgeneric jm_getY_0 (this)))
(cl-defmethod jm_getY_0 ((this ReverseVelocityBoundsVisitor))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getYP_0 (JR.lexicalField this 'f_layerInterface))))))

    
(unless (fboundp 'jm_minX_0) (cl-defgeneric jm_minX_0 (this)))
(cl-defmethod jm_minX_0 ((this ReverseVelocityBoundsVisitor))
  (let ()
    (cl-block jreturn
        (if (< (jm_getUnscaled_0 (jm_getVelocityXBasicDecimalP_0 (JR.lexicalField this 'f_velocityInterface))) 0)
            (progn
            (jm_multiplyint_1 (jm_getVelocityXBasicDecimalP_0 (JR.lexicalField this 'f_velocityInterface)) (JR.i32 (- 1))))))))

    
(unless (fboundp 'jm_maxX_0) (cl-defgeneric jm_maxX_0 (this)))
(cl-defmethod jm_maxX_0 ((this ReverseVelocityBoundsVisitor))
  (let ()
    (cl-block jreturn
        (if (> (jm_getUnscaled_0 (jm_getVelocityXBasicDecimalP_0 (JR.lexicalField this 'f_velocityInterface))) 0)
            (progn
            (jm_multiplyint_1 (jm_getVelocityXBasicDecimalP_0 (JR.lexicalField this 'f_velocityInterface)) (JR.i32 (- 1))))))))

    
(unless (fboundp 'jm_minY_0) (cl-defgeneric jm_minY_0 (this)))
(cl-defmethod jm_minY_0 ((this ReverseVelocityBoundsVisitor))
  (let ()
    (cl-block jreturn
        (if (< (jm_getUnscaled_0 (jm_getVelocityYBasicDecimalP_0 (JR.lexicalField this 'f_velocityInterface))) 0)
            (progn
            (jm_multiplyint_1 (jm_getVelocityYBasicDecimalP_0 (JR.lexicalField this 'f_velocityInterface)) (JR.i32 (- 1))))))))

    
(unless (fboundp 'jm_maxY_0) (cl-defgeneric jm_maxY_0 (this)))
(cl-defmethod jm_maxY_0 ((this ReverseVelocityBoundsVisitor))
  (let ()
    (cl-block jreturn
        (if (> (jm_getUnscaled_0 (jm_getVelocityYBasicDecimalP_0 (JR.lexicalField this 'f_velocityInterface))) 0)
            (progn
            (jm_multiplyint_1 (jm_getVelocityYBasicDecimalP_0 (JR.lexicalField this 'f_velocityInterface)) (JR.i32 (- 1))))))))
(JR.inheritStatics "ReverseVelocityBoundsVisitor" "BoundsVisitorInterface")


(JR.classPackage "ReverseVelocityBoundsVisitor" "org.allbinary.game.ag.ai")

