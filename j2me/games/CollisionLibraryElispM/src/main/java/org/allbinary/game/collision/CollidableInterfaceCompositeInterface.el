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
;;;; package org.allbinary.game.collision

(defclass CollidableInterfaceCompositeInterface (JObject)
  ())

(defun CollidableInterfaceCompositeInterface.jnew_0 ()
  (let ((this (make-instance 'CollidableInterfaceCompositeInterface)))
    (CollidableInterfaceCompositeInterface.jinit_0 this)
    this))

(defun CollidableInterfaceCompositeInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getCollidableInferface_0) (cl-defgeneric jm_getCollidableInferface_0 (this)))
(cl-defmethod jm_getCollidableInferface_0 ((this CollidableInterfaceCompositeInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getCollidableInferface")))


(JR.classPackage "CollidableInterfaceCompositeInterface" "org.allbinary.game.collision")

