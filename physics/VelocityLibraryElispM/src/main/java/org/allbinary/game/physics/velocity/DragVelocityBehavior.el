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

(defclass DragVelocityBehavior (VelocityBehaviorBase)
  ())

(defvar DragVelocityBehavior.jcell_instance :jnone)
(defun DragVelocityBehavior.jstatic_instance ()
  (when (eq DragVelocityBehavior.jcell_instance :jnone) (setq DragVelocityBehavior.jcell_instance nil) (setq DragVelocityBehavior.jcell_instance (DragVelocityBehavior.jnew_0)))
  DragVelocityBehavior.jcell_instance)
(defun DragVelocityBehavior.jset_instance (value) (setq DragVelocityBehavior.jcell_instance value))
(gv-define-simple-setter DragVelocityBehavior.jstatic_instance DragVelocityBehavior.jset_instance)

(defun DragVelocityBehavior.jnew_0 ()
  (let ((this (make-instance 'DragVelocityBehavior)))
    (DragVelocityBehavior.jinit_0 this)
    this))

(defun DragVelocityBehavior.jinit_0 (this)
  (JR.superInit "VelocityBehaviorBase" 0 this)
  this)

    
(unless (fboundp 'jm_reduce_3) (cl-defgeneric jm_reduce_3 (this p1 p2 p3)))
(cl-defmethod jm_reduce_3 ((this DragVelocityBehavior) l_velocityProperties l_nominator l_denominator)
  (if (or (and l_velocityProperties (with-no-warnings (cl-next-method-p)) (cl-find-class 'BasicVelocityProperties) (not (JR.instanceOf l_velocityProperties 'BasicVelocityProperties)))) (cl-call-next-method)
  (let (l_basicDecimal)
    (cl-block jreturn
        (if (/= (jm_getUnscaled_0 (jm_getVelocityXBasicDecimalP_0 l_velocityProperties)) 0)
            (progn
            (setf l_basicDecimal (jm_getVelocityXBasicDecimalP_0 l_velocityProperties))
            (jm_multiplyint_1 l_basicDecimal l_nominator)
            (jm_divideint_1 l_basicDecimal l_denominator)))
        (if (/= (jm_getUnscaled_0 (jm_getVelocityYBasicDecimalP_0 l_velocityProperties)) 0)
            (progn
            (setf l_basicDecimal (jm_getVelocityYBasicDecimalP_0 l_velocityProperties))
            (jm_multiplyint_1 l_basicDecimal l_nominator)
            (jm_divideint_1 l_basicDecimal l_denominator)))))))

    
(unless (fboundp 'jm_reduceX_3) (cl-defgeneric jm_reduceX_3 (this p1 p2 p3)))
(cl-defmethod jm_reduceX_3 ((this DragVelocityBehavior) l_velocityProperties l_nominator l_denominator)
  (if (or (and l_velocityProperties (with-no-warnings (cl-next-method-p)) (cl-find-class 'BasicVelocityProperties) (not (JR.instanceOf l_velocityProperties 'BasicVelocityProperties)))) (cl-call-next-method)
  (let (l_basicDecimal)
    (cl-block jreturn
        (setf l_basicDecimal (jm_getVelocityXBasicDecimalP_0 l_velocityProperties))
        (if (/= (jm_getUnscaled_0 l_basicDecimal) 0)
            (progn
            (jm_multiplyint_1 l_basicDecimal l_nominator)
            (jm_divideint_1 l_basicDecimal l_denominator)))))))

    
(unless (fboundp 'jm_reduceY_3) (cl-defgeneric jm_reduceY_3 (this p1 p2 p3)))
(cl-defmethod jm_reduceY_3 ((this DragVelocityBehavior) l_velocityProperties l_nominator l_denominator)
  (if (or (and l_velocityProperties (with-no-warnings (cl-next-method-p)) (cl-find-class 'BasicVelocityProperties) (not (JR.instanceOf l_velocityProperties 'BasicVelocityProperties)))) (cl-call-next-method)
  (let (l_basicDecimal)
    (cl-block jreturn
        (if (/= (jm_getUnscaled_0 (jm_getVelocityYBasicDecimalP_0 l_velocityProperties)) 0)
            (progn
            (setf l_basicDecimal (jm_getVelocityYBasicDecimalP_0 l_velocityProperties))
            (jm_multiplyint_1 l_basicDecimal l_nominator)
            (jm_divideint_1 l_basicDecimal l_denominator)))))))
(JR.inheritStatics "DragVelocityBehavior" "VelocityBehaviorBase")


(JR.classPackage "DragVelocityBehavior" "org.allbinary.game.physics.velocity")

