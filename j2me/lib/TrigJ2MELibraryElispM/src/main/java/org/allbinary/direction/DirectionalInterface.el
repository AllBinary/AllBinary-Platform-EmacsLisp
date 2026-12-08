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
;;;; package org.allbinary.direction

(defclass DirectionalInterface (JObject)
  ())

(defun DirectionalInterface.jnew_0 ()
  (let ((this (make-instance 'DirectionalInterface)))
    (DirectionalInterface.jinit_0 this)
    this))

(defun DirectionalInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_setFrameByDirection_1) (cl-defgeneric jm_setFrameByDirection_1 (this p1)))
(cl-defmethod jm_setFrameByDirection_1 ((this DirectionalInterface) l_direction)
  (JR.throw (JR.newException "AbstractMethodError" "setFrameByDirection")))

    
(unless (fboundp 'jm_setFrameToAngle_1) (cl-defgeneric jm_setFrameToAngle_1 (this p1)))
(cl-defmethod jm_setFrameToAngle_1 ((this DirectionalInterface) l_angle)
  (JR.throw (JR.newException "AbstractMethodError" "setFrameToAngle")))

    
(unless (fboundp 'jm_adjustFrameToAngle_1) (cl-defgeneric jm_adjustFrameToAngle_1 (this p1)))
(cl-defmethod jm_adjustFrameToAngle_1 ((this DirectionalInterface) l_newAngle)
  (JR.throw (JR.newException "AbstractMethodError" "adjustFrameToAngle")))

    
(unless (fboundp 'jm_adjustFrame_1) (cl-defgeneric jm_adjustFrame_1 (this p1)))
(cl-defmethod jm_adjustFrame_1 ((this DirectionalInterface) l_angle)
  (JR.throw (JR.newException "AbstractMethodError" "adjustFrame")))


(JR.classPackage "DirectionalInterface" "org.allbinary.direction")

