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

(defclass DirectionCompositeInterface (JObject)
  ())

(defun DirectionCompositeInterface.jnew_0 ()
  (let ((this (make-instance 'DirectionCompositeInterface)))
    (DirectionCompositeInterface.jinit_0 this)
    this))

(defun DirectionCompositeInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getDirection_0) (cl-defgeneric jm_getDirection_0 (this)))
(cl-defmethod jm_getDirection_0 ((this DirectionCompositeInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getDirection")))


(JR.classPackage "DirectionCompositeInterface" "org.allbinary.direction")

