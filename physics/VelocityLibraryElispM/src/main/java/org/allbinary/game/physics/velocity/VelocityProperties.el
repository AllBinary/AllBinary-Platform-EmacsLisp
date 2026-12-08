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
;;;; package org.allbinary.game.physics.velocity

(defclass VelocityProperties (BasicVelocityProperties)
  ((f_maxForwardVelocity :initform 0)
   (f_maxReverseVelocity :initform 0)))

(JR.registerInterfaces (quote VelocityProperties) (quote (VelocityInterface )))

(defvar VelocityProperties.jcell_NULL_VELOCITY_PROPERTIES :jnone)
(defun VelocityProperties.jstatic_NULL_VELOCITY_PROPERTIES ()
  (when (eq VelocityProperties.jcell_NULL_VELOCITY_PROPERTIES :jnone) (setq VelocityProperties.jcell_NULL_VELOCITY_PROPERTIES nil) (setq VelocityProperties.jcell_NULL_VELOCITY_PROPERTIES (VelocityProperties.jnew_2 0 0)))
  VelocityProperties.jcell_NULL_VELOCITY_PROPERTIES)
(defun VelocityProperties.jset_NULL_VELOCITY_PROPERTIES (value) (setq VelocityProperties.jcell_NULL_VELOCITY_PROPERTIES value))
(gv-define-simple-setter VelocityProperties.jstatic_NULL_VELOCITY_PROPERTIES VelocityProperties.jset_NULL_VELOCITY_PROPERTIES)

    
(defun VelocityProperties.jnew_2 (l_maxForwardVelocity l_maxReverseVelocity)
  (let ((this (make-instance 'VelocityProperties)))
    (VelocityProperties.jinit_2 this l_maxForwardVelocity l_maxReverseVelocity)
    this))

(defun VelocityProperties.jinit_2 (this l_maxForwardVelocity l_maxReverseVelocity)
  (JR.superInit "BasicVelocityProperties" 0 this)
    
    
  (let ()
    (cl-block jreturn
        (jm_setMaxForwardVelocity_1 this l_maxForwardVelocity)
        (jm_setMaxReverseVelocity_1 this l_maxReverseVelocity)))
  this)

    
(unless (fboundp 'jm_getMaxForwardVelocity_0) (cl-defgeneric jm_getMaxForwardVelocity_0 (this)))
(cl-defmethod jm_getMaxForwardVelocity_0 ((this VelocityProperties))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_maxForwardVelocity)))))

    
(unless (fboundp 'jm_setMaxForwardVelocity_1) (cl-defgeneric jm_setMaxForwardVelocity_1 (this p1)))
(cl-defmethod jm_setMaxForwardVelocity_1 ((this VelocityProperties) l_maxForwardVelocity)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_maxForwardVelocity) l_maxForwardVelocity))))

    
(unless (fboundp 'jm_getMaxReverseVelocity_0) (cl-defgeneric jm_getMaxReverseVelocity_0 (this)))
(cl-defmethod jm_getMaxReverseVelocity_0 ((this VelocityProperties))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_maxReverseVelocity)))))

    
(unless (fboundp 'jm_setMaxReverseVelocity_1) (cl-defgeneric jm_setMaxReverseVelocity_1 (this p1)))
(cl-defmethod jm_setMaxReverseVelocity_1 ((this VelocityProperties) l_maxReverseVelocity)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_maxReverseVelocity) l_maxReverseVelocity))))

    
(unless (fboundp 'jm_limitMaxXYForwardVelocity_0) (cl-defgeneric jm_limitMaxXYForwardVelocity_0 (this)))
(cl-defmethod jm_limitMaxXYForwardVelocity_0 ((this VelocityProperties))
  (let ()
    (cl-block jreturn
        (jm_limitMaxXYVelocity_1 this (jm_getMaxForwardVelocity_0 this)))))

    
(unless (fboundp 'jm_limitMaxXYReverseVelocity_0) (cl-defgeneric jm_limitMaxXYReverseVelocity_0 (this)))
(cl-defmethod jm_limitMaxXYReverseVelocity_0 ((this VelocityProperties))
  (let ()
    (cl-block jreturn
        (jm_limitMaxXYVelocity_1 this (jm_getMaxReverseVelocity_0 this)))))

    
(unless (fboundp 'jm_limitMaxYForwardVelocity_0) (cl-defgeneric jm_limitMaxYForwardVelocity_0 (this)))
(cl-defmethod jm_limitMaxYForwardVelocity_0 ((this VelocityProperties))
  (let ()
    (cl-block jreturn
        (jm_limitMaxYVelocity_1 this (jm_getMaxForwardVelocity_0 this)))))

    
(unless (fboundp 'jm_limitMaxYReverseVelocity_0) (cl-defgeneric jm_limitMaxYReverseVelocity_0 (this)))
(cl-defmethod jm_limitMaxYReverseVelocity_0 ((this VelocityProperties))
  (let ()
    (cl-block jreturn
        (jm_limitMaxYVelocity_1 this (jm_getMaxReverseVelocity_0 this)))))

    
(unless (fboundp 'jm_limitMaxXForwardVelocity_0) (cl-defgeneric jm_limitMaxXForwardVelocity_0 (this)))
(cl-defmethod jm_limitMaxXForwardVelocity_0 ((this VelocityProperties))
  (let ()
    (cl-block jreturn
        (jm_limitMaxXVelocity_1 this (jm_getMaxForwardVelocity_0 this)))))

    
(unless (fboundp 'jm_limitMaxXReverseVelocity_0) (cl-defgeneric jm_limitMaxXReverseVelocity_0 (this)))
(cl-defmethod jm_limitMaxXReverseVelocity_0 ((this VelocityProperties))
  (let ()
    (cl-block jreturn
        (jm_limitMaxXVelocity_1 this (jm_getMaxReverseVelocity_0 this)))))

    
(unless (fboundp 'jm_isOverXYMaxForwardVelocity_0) (cl-defgeneric jm_isOverXYMaxForwardVelocity_0 (this)))
(cl-defmethod jm_isOverXYMaxForwardVelocity_0 ((this VelocityProperties))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_isOverXYMaxVelocity_1 this (jm_getMaxForwardVelocity_0 this))))))

    
(unless (fboundp 'jm_isOverXYMaxReverseVelocity_0) (cl-defgeneric jm_isOverXYMaxReverseVelocity_0 (this)))
(cl-defmethod jm_isOverXYMaxReverseVelocity_0 ((this VelocityProperties))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_isOverXYMaxVelocity_1 this (jm_getMaxReverseVelocity_0 this))))))

    
(unless (fboundp 'jm_limitXYToForwardAndReverseMaxVelocity_0) (cl-defgeneric jm_limitXYToForwardAndReverseMaxVelocity_0 (this)))
(cl-defmethod jm_limitXYToForwardAndReverseMaxVelocity_0 ((this VelocityProperties))
  (let ()
    (cl-block jreturn
        (jm_limitMaxXYForwardVelocity_0 this)
        (jm_limitMaxXYReverseVelocity_0 this))))

    
(unless (fboundp 'jm_limitMaxXYVelocity_1) (cl-defgeneric jm_limitMaxXYVelocity_1 (this p1)))
(cl-defmethod jm_limitMaxXYVelocity_1 ((this VelocityProperties) l_maxVelocity)
  (let ()
    (cl-block jreturn
        (jm_limitMaxXVelocity_1 this l_maxVelocity)
        (jm_limitMaxYVelocity_1 this l_maxVelocity))))

    
(unless (fboundp 'jm_limitMaxPositiveYVelocity_1) (cl-defgeneric jm_limitMaxPositiveYVelocity_1 (this p1)))
(cl-defmethod jm_limitMaxPositiveYVelocity_1 ((this VelocityProperties) l_maxVelocity)
  (let ()
    (cl-block jreturn
        (if (> (jm_getUnscaled_0 (JR.lexicalField this 'f_velocityYBasicDecimal)) (JR.i64 l_maxVelocity))
            (progn
            (jm_setint_1 (JR.lexicalField this 'f_velocityYBasicDecimal) l_maxVelocity))))))

    
(unless (fboundp 'jm_limitMaxNegativeYVelocity_1) (cl-defgeneric jm_limitMaxNegativeYVelocity_1 (this p1)))
(cl-defmethod jm_limitMaxNegativeYVelocity_1 ((this VelocityProperties) l_maxVelocity)
  (let ()
    (cl-block jreturn
        (if (< (jm_getUnscaled_0 (JR.lexicalField this 'f_velocityYBasicDecimal)) (JR.i64 (JR.i32 (- l_maxVelocity))))
            (progn
            (jm_setint_1 (JR.lexicalField this 'f_velocityYBasicDecimal) (JR.i32 (- l_maxVelocity))))))))

    
(unless (fboundp 'jm_limitMaxYVelocity_1) (cl-defgeneric jm_limitMaxYVelocity_1 (this p1)))
(cl-defmethod jm_limitMaxYVelocity_1 ((this VelocityProperties) l_maxVelocity)
  (let ()
    (cl-block jreturn
        (jm_limitMaxPositiveYVelocity_1 this l_maxVelocity)
        (jm_limitMaxNegativeYVelocity_1 this l_maxVelocity))))

    
(unless (fboundp 'jm_limitMaxXVelocity_1) (cl-defgeneric jm_limitMaxXVelocity_1 (this p1)))
(cl-defmethod jm_limitMaxXVelocity_1 ((this VelocityProperties) l_maxVelocity)
  (let ()
    (cl-block jreturn
        (if (> (jm_getUnscaled_0 (JR.lexicalField this 'f_velocityXBasicDecimal)) (JR.i64 l_maxVelocity))
            (progn
            (jm_setint_1 (JR.lexicalField this 'f_velocityXBasicDecimal) l_maxVelocity)))
        (if (< (jm_getUnscaled_0 (JR.lexicalField this 'f_velocityXBasicDecimal)) (JR.i64 (JR.i32 (- l_maxVelocity))))
            (progn
            (jm_setint_1 (JR.lexicalField this 'f_velocityXBasicDecimal) (JR.i32 (- l_maxVelocity))))))))

    
(unless (fboundp 'jm_isOverXYMaxVelocity_1) (cl-defgeneric jm_isOverXYMaxVelocity_1 (this p1)))
(cl-defmethod jm_isOverXYMaxVelocity_1 ((this VelocityProperties) l_maxVelocity)
  (let ()
    (cl-block jreturn
        (if (> (jm_getUnscaled_0 (JR.lexicalField this 'f_velocityXBasicDecimal)) (JR.i64 l_maxVelocity))
            (progn
            (cl-return-from jreturn t)))
        (if (< (jm_getUnscaled_0 (JR.lexicalField this 'f_velocityXBasicDecimal)) (JR.i64 (JR.i32 (- l_maxVelocity))))
            (progn
            (cl-return-from jreturn t)))
        (if (> (jm_getUnscaled_0 (JR.lexicalField this 'f_velocityYBasicDecimal)) (JR.i64 l_maxVelocity))
            (progn
            (cl-return-from jreturn t)))
        (if (< (jm_getUnscaled_0 (JR.lexicalField this 'f_velocityYBasicDecimal)) (JR.i64 (JR.i32 (- l_maxVelocity))))
            (progn
            (cl-return-from jreturn t)))
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_setVelocityi_3) (cl-defgeneric jm_setVelocityi_3 (this p1 p2 p3)))
(cl-defmethod jm_setVelocityi_3 ((this VelocityProperties) l_magnitude l_angle l_otherAngle)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote BasicVelocityProperties) (function jm_setVelocityi_3) this l_magnitude l_angle l_otherAngle)
        (jm_limitXYToForwardAndReverseMaxVelocity_0 this))))

    
(unless (fboundp 'jm_addVelocityi_3) (cl-defgeneric jm_addVelocityi_3 (this p1 p2 p3)))
(cl-defmethod jm_addVelocityi_3 ((this VelocityProperties) l_magnitude l_angle l_otherAngle)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote BasicVelocityProperties) (function jm_addVelocityi_3) this l_magnitude l_angle l_otherAngle)
        (jm_limitXYToForwardAndReverseMaxVelocity_0 this))))
(JR.inheritStatics "VelocityProperties" "BasicVelocityProperties")
(JR.inheritStatics "VelocityProperties" "VelocityInterface")


(JR.classPackage "VelocityProperties" "org.allbinary.game.physics.velocity")

