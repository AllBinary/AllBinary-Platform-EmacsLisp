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

(defclass VelocityInterface (JObject)
  ())

(JR.registerInterfaces (quote VelocityInterface) (quote (BasicVelocityInterface )))

(defun VelocityInterface.jnew_0 ()
  (let ((this (make-instance 'VelocityInterface)))
    (VelocityInterface.jinit_0 this)
    this))

(defun VelocityInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getMaxForwardVelocity_0) (cl-defgeneric jm_getMaxForwardVelocity_0 (this)))
(cl-defmethod jm_getMaxForwardVelocity_0 ((this VelocityInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getMaxForwardVelocity")))

    
(unless (fboundp 'jm_getMaxReverseVelocity_0) (cl-defgeneric jm_getMaxReverseVelocity_0 (this)))
(cl-defmethod jm_getMaxReverseVelocity_0 ((this VelocityInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getMaxReverseVelocity")))

    
(unless (fboundp 'jm_limitMaxXYForwardVelocity_0) (cl-defgeneric jm_limitMaxXYForwardVelocity_0 (this)))
(cl-defmethod jm_limitMaxXYForwardVelocity_0 ((this VelocityInterface))
  (JR.throw (JR.newException "AbstractMethodError" "limitMaxXYForwardVelocity")))

    
(unless (fboundp 'jm_limitMaxXYReverseVelocity_0) (cl-defgeneric jm_limitMaxXYReverseVelocity_0 (this)))
(cl-defmethod jm_limitMaxXYReverseVelocity_0 ((this VelocityInterface))
  (JR.throw (JR.newException "AbstractMethodError" "limitMaxXYReverseVelocity")))

    
(unless (fboundp 'jm_limitXYToForwardAndReverseMaxVelocity_0) (cl-defgeneric jm_limitXYToForwardAndReverseMaxVelocity_0 (this)))
(cl-defmethod jm_limitXYToForwardAndReverseMaxVelocity_0 ((this VelocityInterface))
  (JR.throw (JR.newException "AbstractMethodError" "limitXYToForwardAndReverseMaxVelocity")))

    
(unless (fboundp 'jm_limitMaxXYVelocity_1) (cl-defgeneric jm_limitMaxXYVelocity_1 (this p1)))
(cl-defmethod jm_limitMaxXYVelocity_1 ((this VelocityInterface) l_maxVelocity)
  (JR.throw (JR.newException "AbstractMethodError" "limitMaxXYVelocity")))

    
(unless (fboundp 'jm_setMaxForwardVelocity_1) (cl-defgeneric jm_setMaxForwardVelocity_1 (this p1)))
(cl-defmethod jm_setMaxForwardVelocity_1 ((this VelocityInterface) l_maxForwardVelocity)
  (JR.throw (JR.newException "AbstractMethodError" "setMaxForwardVelocity")))

    
(unless (fboundp 'jm_setMaxReverseVelocity_1) (cl-defgeneric jm_setMaxReverseVelocity_1 (this p1)))
(cl-defmethod jm_setMaxReverseVelocity_1 ((this VelocityInterface) l_maxReverseVelocity)
  (JR.throw (JR.newException "AbstractMethodError" "setMaxReverseVelocity")))
(JR.inheritStatics "VelocityInterface" "BasicVelocityInterface")


(JR.classPackage "VelocityInterface" "org.allbinary.game.physics.velocity")

